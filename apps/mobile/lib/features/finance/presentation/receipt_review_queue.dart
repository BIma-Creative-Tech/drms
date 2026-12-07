import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/format/rupiah.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../../shared/widgets/async_body.dart';
import '../../../shared/widgets/list_search.dart';
import '../../../shared/widgets/pk_ui.dart';
import '../../../shared/widgets/pk_ui_keuangan.dart';
import '../../approvals/application/inbox_providers.dart';
import '../../companies/presentation/company_chip.dart';
import '../../expense/domain/expense_request.dart';
import '../../expense/domain/request_status.dart';
import '../../expense/presentation/widgets/request_ui.dart';

// D0712 (user 2026-12-07, PB/LAS/2611/0049): a Reimburse "Disetujui" waits for Finance's receipt verification before
// it enters the transfer queue. The web lists it at the top of "Antrian Transfer" (ReimburseReceiptReview.tsx); the
// APK had no list of it, so it showed up only after the web verification. Finance opens the request, validates each
// receipt (Valid / Tolak) and taps "Verifikasi nota" there.

/// Items Finance can act on now ("Disetujui"); "Revisi Nota" waits for the requester.
int receiptReviewActionable(List<ExpenseSummary> items) =>
    items.where((r) => r.status == RequestStatus.approved).length;

/// Finance › "Verifikasi Nota" tab: search, the "Disetujui" items, then the "Revisi Nota" ones under their own header.
class ReceiptReviewQueueView extends ConsumerStatefulWidget {
  const ReceiptReviewQueueView({super.key});

  @override
  ConsumerState<ReceiptReviewQueueView> createState() => _ReceiptReviewQueueViewState();
}

class _ReceiptReviewQueueViewState extends ConsumerState<ReceiptReviewQueueView> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: ListSearchField(
            key: const Key('receipt-review-search'),
            hint: t.requestsSearchHint,
            onChanged: (v) => setState(() => _q = v),
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => ref.refresh(receiptReviewQueueProvider.future),
            child: AsyncBody(
              value: ref.watch(receiptReviewQueueProvider),
              onRetry: () => ref.invalidate(receiptReviewQueueProvider),
              data: (all) {
                final q = _q.toLowerCase();
                final items = all
                    .where((r) => q.isEmpty || '${r.docNo ?? ''} ${r.title}'.toLowerCase().contains(q))
                    .toList();
                if (items.isEmpty) {
                  return ListView(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    children: [
                      PkEmptyState(
                        icon: Icons.receipt_long_outlined,
                        message: all.isEmpty ? t.receiptQueueEmpty : t.projectsNoMatch,
                      ),
                    ],
                  );
                }
                final review = items.where((r) => r.status == RequestStatus.approved).toList();
                final revision = items.where((r) => r.status != RequestStatus.approved).toList();
                return ListView(
                  key: const Key('receipt-review-list'),
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  children: [
                    PkNoticeCard(dense: true, icon: Icons.fact_check_outlined, title: Text(t.receiptQueueHint)),
                    for (final r in review) ReceiptReviewTile(r: r),
                    if (revision.isNotEmpty) _Header(text: t.receiptQueueRevision),
                    for (final r in revision) ReceiptReviewTile(r: r),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 12, 4, 8),
    child: Text(
      text,
      key: const Key('receipt-review-revision-header'),
      style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
    ),
  );
}

/// One reimburse waiting for the receipt verification (opens the request detail).
class ReceiptReviewTile extends StatelessWidget {
  const ReceiptReviewTile({super.key, required this.r});
  final ExpenseSummary r;

  @override
  Widget build(BuildContext context) => PkListCard(
    key: Key('receipt-review-${r.id}'),
    leading: PkIconChip(icon: Icons.receipt_long_outlined, tone: requestStatusTone(r.status), size: 40),
    title: Row(
      children: [
        CompanyChipLead(companyId: r.companyId),
        Expanded(child: Text(r.title, overflow: TextOverflow.ellipsis)),
      ],
    ),
    subtitle: Text('${r.docNo ?? '-'} · ${r.statusLabel}'),
    amount: formatRupiah(r.approvedAmount ?? r.grandTotal),
    onTap: () => context.push('/requests/${r.id}'),
  );
}

/// Persetujuan inbox (Finance): the reimburses whose receipts Finance verifies now, like [LpjQueueSection].
class ReceiptReviewSection extends ConsumerWidget {
  const ReceiptReviewSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final items = (ref.watch(receiptReviewQueueProvider).value ?? const <ExpenseSummary>[])
        .where((r) => r.status == RequestStatus.approved)
        .toList();
    if (items.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        key: const Key('receipt-review-section'),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(
              '${t.receiptQueueSectionTitle} · ${t.receiptQueueCount(items.length)}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          for (final r in items) ReceiptReviewTile(r: r),
        ],
      ),
    );
  }
}
