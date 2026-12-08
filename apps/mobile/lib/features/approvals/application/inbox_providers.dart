import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../auth/application/auth_controller.dart';
import '../../expense/domain/expense_request.dart';
import '../data/approvals_api.dart';

final inboxProvider = FutureProvider.autoDispose<InboxPage>((ref) => ref.watch(approvalsApiProvider).inbox());

/// MC3: LPJ waiting for verification (Finance / Direktur), `GET /lpj-queue`.
final lpjQueueProvider = FutureProvider.autoDispose<List<ExpenseSummary>>(
  (ref) => ref.watch(approvalsApiProvider).lpjQueue(),
);

/// D0712: Reimburse "Disetujui" / "Revisi Nota" — Finance's receipt verification before the transfer queue. Finance
/// only: the list endpoint answers any reader (a PM would get the approved reimburses of the team).
final receiptReviewQueueProvider = FutureProvider.autoDispose<List<ExpenseSummary>>((ref) async {
  if (ref.watch(currentProfileProvider)?.hasFinanceMenu != true) return const <ExpenseSummary>[];
  return ref.watch(approvalsApiProvider).receiptReviewQueue();
});
