import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../../core/network/api_client.dart';
import '../../expense/data/expense_mappers.dart';
import '../../expense/domain/expense_request.dart';
import '../../expense/domain/project_loan_instruction.dart';
import '../../expense/domain/request_status.dart';

enum Decision { acknowledge, approve, reject }

class InboxPage {
  const InboxPage(this.items, this.budgetWarnPct);
  final List<InboxItem> items;
  final double budgetWarnPct;
}

/// Direktur/Finance inbox + decisions (US-26, US-42, US-43, ADR 0013). Online-only.
class ApprovalsApi {
  ApprovalsApi(this.client);
  final ApiClient client;

  Future<InboxPage> inbox() => client.run((d) => d.get<dynamic>('/approvals/inbox'), (data) {
    final m = data as Map<String, dynamic>;
    return InboxPage([
      for (final i in (m['items'] as List<dynamic>? ?? const [])) inboxItemFromJson(i as Map<String, dynamic>),
    ], (m['budgetWarnPct'] as num?)?.toDouble() ?? 85);
  });

  /// MC3 `GET /lpj-queue` (US-21): Pengajuan Baru "LPJ Diajukan" / "LPJ Terverifikasi" of the PTs where the
  /// caller is Finance / Direktur (PT switcher selection), each with its PT.
  Future<List<ExpenseSummary>> lpjQueue() => client.run(
    (d) => d.get<dynamic>('/lpj-queue'),
    (data) => [
      for (final i in ((data as Map<String, dynamic>)['items'] as List<dynamic>? ?? const []))
        summaryFromJson(i as Map<String, dynamic>),
    ],
  );

  /// D0712 (user 2026-12-07, parity with the web "Antrian Transfer" receipt review, ReimburseReceiptReview.tsx):
  /// Reimburse "Disetujui" (Finance validates each receipt, then "Verifikasi nota") and "Revisi Nota" (waiting for the
  /// requester) within the caller's read scope and PT selection — the existing list endpoint, no server change.
  Future<List<ExpenseSummary>> receiptReviewQueue() => client.run(
    (d) => d.get<dynamic>(
      '/expense-requests',
      queryParameters: {'scope': 'all', 'type': 'reimburse', 'status': 'approved,receipt_revision', 'limit': 100},
    ),
    (data) => sortReceiptReviewQueue([
      for (final i in ((data as Map<String, dynamic>)['items'] as List<dynamic>? ?? const []))
        summaryFromJson(i as Map<String, dynamic>),
    ]),
  );

  /// Signature drawn on screen → `media-signatures` id (PNG ≤ 800×300, ≤ 50 KB, requirements §9).
  Future<int> uploadSignature(Uint8List png) => client.run(
    (d) => d.post<dynamic>(
      '/media/signatures',
      data: FormData.fromMap({
        'file': MultipartFile.fromBytes(png, filename: 'signature.png', contentType: DioMediaType.parse('image/png')),
      }),
      options: ApiClient.allCompanies(),
    ),
    (data) => ((data as Map<String, dynamic>)['id'] as num).toInt(),
  );

  /// ADR 0025: the PT's definitive Direktur signature (PNG) through the authorized file endpoint — readable by the
  /// office roles of that PT only; never cached on disk.
  Future<Uint8List> signatureImage(int id) => client.run(
    (d) => d.get<dynamic>(
      '/media/signatures/$id/file',
      options: ApiClient.allCompanies(Options(responseType: ResponseType.bytes)),
    ),
    (data) => Uint8List.fromList(data as List<int>),
  );

  /// `signatureMediaId` null → the server uses the profile signature (SignBody default).
  Future<ExpenseDetail> decide(
    int requestId,
    Decision decision, {
    required String idempotencyKey,
    int? signatureMediaId,
    String? reason,
  }) {
    final path = switch (decision) {
      Decision.acknowledge => 'acknowledge',
      Decision.approve => 'approve',
      Decision.reject => 'reject',
    };
    final body = <String, dynamic>{
      'signatureMediaId': ?signatureMediaId,
      if (decision == Decision.reject) 'reason': reason,
    };
    return client.run(
      (d) => d.post<dynamic>(
        '/expense-requests/$requestId/$path',
        data: body,
        // One document (MC3): the role IN its PT counts, not the PT switcher.
        options: ApiClient.allCompanies(Options(headers: {'Idempotency-Key': idempotencyKey})),
      ),
      (data) => detailFromJson(data as Map<String, dynamic>),
    );
  }

  /// DRMS 26/10 #1 "Instruksi pinjam antar proyek": the request project's cash account, the lender candidates of the PT
  /// with their dana bebas, the waiting loan (Kas roles of the request's PT).
  Future<ProjectLoanInstruction> projectLoanLenders(int requestId) => client.run(
    (d) => d.get<dynamic>('/expense-requests/$requestId/project-loan-lenders', options: ApiClient.allCompanies()),
    (data) => ProjectLoanInstruction.fromJson(data as Map<String, dynamic>),
  );

  /// The final decider instructs the loan (born approved → Antrian Transfer); the request detail comes back.
  Future<ExpenseDetail> instructProjectLoan(
    int requestId, {
    required int lenderProjectId,
    required int amount,
    required String reason,
    String? dueDate,
    required String idempotencyKey,
  }) => client.run(
    (d) => d.post<dynamic>(
      '/expense-requests/$requestId/project-loan',
      data: {'lenderProjectId': lenderProjectId, 'amount': amount, 'reason': reason, 'dueDate': ?dueDate},
      options: ApiClient.allCompanies(Options(headers: {'Idempotency-Key': idempotencyKey})),
    ),
    (data) => detailFromJson(data as Map<String, dynamic>),
  );
}

/// D0712: "Disetujui" (Finance's turn) before "Revisi Nota" (the requester's), each by needed date (none last), then
/// oldest first — the web review list order (`sort: 'neededDate'`).
List<ExpenseSummary> sortReceiptReviewQueue(List<ExpenseSummary> items) {
  int rank(ExpenseSummary r) => r.status == RequestStatus.approved ? 0 : 1;
  return [...items]..sort((a, b) {
    final s = rank(a).compareTo(rank(b));
    if (s != 0) return s;
    final an = a.neededDate, bn = b.neededDate;
    if (an != bn) {
      if (an == null) return 1;
      if (bn == null) return -1;
      return an.compareTo(bn);
    }
    return a.id.compareTo(b.id);
  });
}
