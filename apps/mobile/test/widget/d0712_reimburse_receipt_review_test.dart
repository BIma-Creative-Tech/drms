import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:proyekkas/app/providers.dart';
import 'package:proyekkas/core/network/api_client.dart';
import 'package:proyekkas/core/network/api_exception.dart';
import 'package:proyekkas/features/approvals/application/inbox_providers.dart';
import 'package:proyekkas/features/approvals/data/approvals_api.dart';
import 'package:proyekkas/features/auth/application/auth_controller.dart';
import 'package:proyekkas/features/auth/domain/user_profile.dart';
import 'package:proyekkas/features/expense/application/expense_providers.dart';
import 'package:proyekkas/features/expense/data/expense_api.dart';
import 'package:proyekkas/features/expense/data/expense_mappers.dart';
import 'package:proyekkas/features/expense/domain/expense_request.dart';
import 'package:proyekkas/features/expense/presentation/request_detail_screen.dart';
import 'package:proyekkas/features/expense/presentation/widgets/receipt_thumb.dart';
import 'package:proyekkas/features/finance/application/finance_providers.dart';
import 'package:proyekkas/features/finance/presentation/finance_screen.dart';

import '../support/fake_dio_adapter.dart';
import '../support/fixtures.dart';
import '../support/harness.dart';
import '../support/widget_harness.dart';

/// D0712 (user 2026-12-07, PB/LAS/2611/0049): a Reimburse "Disetujui" waits for Finance's receipt verification before
/// the transfer queue; the APK lists it (Finance › "Verifikasi Nota") and verifies it on the request detail.

/// An approved Reimburse for Finance: one pending receipt (501) and one open warning flag (1).
Map<String, dynamic> approvedReimburseJson({
  List<String> allowed = const ['receipt_verify', 'receipt_reject', 'verify_receipts', 'review_flag', 'cancel'],
  String receiptStatus = 'pending',
  String flagStatus = 'open',
}) {
  final base = detailJson(status: 'approved', allowed: allowed, currentLevel: null);
  return {
    ...base,
    'statusLabel': 'Disetujui',
    'approvedAmount': 600000,
    'receipts': [
      {...(base['receipts'] as List).first as Map<String, dynamic>, 'status': receiptStatus},
    ],
    'flags': [
      {...(base['flags'] as List).first as Map<String, dynamic>, 'status': flagStatus},
    ],
  };
}

Map<String, dynamic> _item(int id, String status, {String? needed}) => {
  'id': id,
  'docNo': 'PB/LAS/2611/00$id',
  'type': 'reimburse',
  'typeLabel': 'Reimburse',
  'status': status,
  'title': 'Reimburse $id',
  'grandTotal': 1600000,
  'approvedAmount': 1600000,
  'neededDate': needed,
  'companyId': 2,
};

ApiClient _client(FakeDioAdapter adapter) {
  final dio = Dio(BaseOptions(baseUrl: 'https://example.test/api/v1'))..httpClientAdapter = adapter;
  return ApiClient(baseUrl: 'https://example.test/api/v1', tokens: StaticTokens(), headers: testDevice(), dio: dio);
}

Future<FakeDioAdapter> _pumpDetail(WidgetTester tester, Map<String, dynamic> json, {Set<Role>? roles}) async {
  final adapter = FakeDioAdapter((c) => (200, approvedReimburseJson(receiptStatus: 'valid', flagStatus: 'reviewed')));
  await pumpScreen(
    tester,
    const RequestDetailScreen(id: 42),
    auth: AuthSignedIn(profile: profile(roles ?? {Role.finance}), sub: 'user-sub-1'),
    overrides: [
      requestDetailProvider(42).overrideWith((ref) async => detailFromJson(json)),
      receiptThumbProvider(901).overrideWith((ref) => Future.error(const NetworkException())),
      expenseApiProvider.overrideWithValue(ExpenseApi(_client(adapter))),
    ],
  );
  return adapter;
}

void main() {
  group('request detail: "Verifikasi nota" (Finance, Reimburse Disetujui)', () {
    testWidgets('bar shows what still blocks it; asks first, then posts verify-receipts', (tester) async {
      final adapter = await _pumpDetail(tester, approvedReimburseJson());
      expect(find.byKey(const Key('receipts-finance-bar')), findsOneWidget);
      expect(find.text('1 nota belum valid.'), findsOneWidget);
      expect(find.text('1 flag peringatan belum ditandai diperiksa.'), findsOneWidget);
      expect(find.byKey(const Key('receipt-verify-501')), findsOneWidget, reason: 'per receipt Valid stays');

      await tester.tap(find.byKey(const Key('action-verify-receipts')));
      await tester.pumpAndSettle();
      expect(find.text('Yakin ingin verifikasi nota?'), findsOneWidget);
      expect(adapter.calls, isEmpty, reason: 'nothing is sent before the confirmation');
      await confirmPopup(tester);
      final call = adapter.calls.single;
      expect('${call.method} ${call.uri.path}', 'POST /api/v1/expense-requests/42/verify-receipts');
      expect(call.headers['Idempotency-Key'], isNotNull);
      expect(find.text('Nota terverifikasi, pengajuan masuk Antrian Transfer.'), findsOneWidget);
      await dismissResult(tester);
    });

    testWidgets('all receipts valid, flags reviewed: no blocking notes', (tester) async {
      await _pumpDetail(tester, approvedReimburseJson(receiptStatus: 'valid', flagStatus: 'reviewed'));
      expect(find.byKey(const Key('action-verify-receipts')), findsOneWidget);
      expect(find.byKey(const Key('receipts-not-valid')), findsNothing);
      expect(find.byKey(const Key('receipts-open-warnings')), findsNothing);
    });

    testWidgets('server does not allow verify_receipts (not Finance of the PT): no bar', (tester) async {
      await _pumpDetail(tester, approvedReimburseJson(allowed: const []), roles: {Role.pm});
      expect(find.byKey(const Key('receipts-finance-bar')), findsNothing);
      expect(find.byKey(const Key('action-verify-receipts')), findsNothing);
    });
  });

  group('receipt review list', () {
    test(
      'API: existing list endpoint (reimburse, approved + receipt_revision); Disetujui first, by needed date',
      () async {
        final adapter = FakeDioAdapter(
          (c) => (
            200,
            {
              'items': [
                _item(3, 'receipt_revision', needed: '2026-12-01'),
                _item(2, 'approved'),
                _item(1, 'approved', needed: '2026-12-10'),
                _item(4, 'approved', needed: '2026-12-05'),
              ],
              'nextCursor': null,
            },
          ),
        );
        final items = await ApprovalsApi(_client(adapter)).receiptReviewQueue();
        final q = adapter.calls.single.uri.queryParameters;
        expect(adapter.calls.single.uri.path, '/api/v1/expense-requests');
        expect(q['scope'], 'all');
        expect(q['type'], 'reimburse');
        expect(q['status'], 'approved,receipt_revision');
        expect(items.map((r) => r.id), [4, 1, 2, 3]);
      },
    );

    testWidgets('Finance tab "Verifikasi Nota (n)": Disetujui items, then Revisi Nota under its header', (
      tester,
    ) async {
      final items = [
        summaryFromJson(_item(49, 'approved', needed: '2026-12-05')),
        summaryFromJson(_item(50, 'receipt_revision')),
      ];
      await pumpScreen(
        tester,
        const FinanceScreen(initialTab: 1),
        auth: AuthSignedIn(profile: profile({Role.finance}), sub: 'user-sub-1'),
        stubReceiptQueue: false,
        overrides: [
          transferQueueProvider.overrideWith((ref) async => const []),
          lpjQueueProvider.overrideWith((ref) async => const <ExpenseSummary>[]),
          receiptReviewQueueProvider.overrideWith((ref) async => items),
        ],
      );
      expect(find.text('Verifikasi Nota (1)'), findsOneWidget, reason: 'count = Finance can act now');
      expect(find.byKey(const Key('receipt-review-49')), findsOneWidget);
      expect(find.byKey(const Key('receipt-review-revision-header')), findsOneWidget);
      expect(find.byKey(const Key('receipt-review-50')), findsOneWidget);
    });

    testWidgets('provider: no Finance role → no request, empty list', (tester) async {
      final adapter = FakeDioAdapter((c) => (200, {'items': [], 'nextCursor': null}));
      late List<ExpenseSummary> got;
      await pumpScreen(
        tester,
        Consumer(
          builder: (_, ref, _) {
            got = ref.watch(receiptReviewQueueProvider).value ?? const [];
            return const SizedBox();
          },
        ),
        auth: AuthSignedIn(profile: profile({Role.pm}), sub: 'user-sub-1'),
        stubReceiptQueue: false,
        overrides: [approvalsApiProvider.overrideWithValue(ApprovalsApi(_client(adapter)))],
      );
      expect(got, isEmpty);
      expect(adapter.calls, isEmpty);
    });
  });
}
