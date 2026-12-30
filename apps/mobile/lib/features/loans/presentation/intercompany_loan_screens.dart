import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../../app/providers.dart';
import '../../../app/theme.dart';
import '../../../core/format/dates.dart';
import '../../../core/format/rupiah.dart';
import '../../../core/media/photo_compressor.dart';
import '../../../core/network/api_exception.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../../shared/widgets/action_feedback.dart';
import '../../../shared/widgets/async_body.dart';
import '../../../shared/widgets/doc_no_chip.dart';
import '../../../shared/widgets/form_grid.dart';
import '../../../shared/widgets/online_only_button.dart';
import '../../../shared/widgets/pk_ui.dart';
import '../../../shared/widgets/pk_ui_proyek.dart';
import '../../../shared/widgets/reason_dialog.dart';
import '../../approvals/application/inbox_providers.dart';
import '../../auth/application/auth_controller.dart';
import '../../auth/domain/user_profile.dart';
import '../../expense/application/expense_providers.dart';
import '../../expense/presentation/receipt_capture.dart';
import '../../expense/presentation/widgets/master_picker.dart';
import '../../finance/application/finance_providers.dart';
import '../../finance/domain/transfer_queue.dart';
import '../../finance/presentation/transfer_form_screen.dart';
import '../../masters/domain/master_item.dart';
import '../domain/intercompany_loan.dart';
import 'intercompany_loan_providers.dart';

/// ADR 0029 "Pinjaman antar-PT" on the APK (online only): the Owner's instruction form (opened from the fund panel of
/// a short request), the loan detail (notifications `icloan.*` deep-link here) and Finance's disbursement form (reusing
/// the transfer form: source account (any active one), date + time of the bank proof, bank reference, proof photo, overdraft
/// confirmation). Phase 3 (user 2026-10-19): the repayment by Finance of the borrower (same form + amount) and the voids
/// of a disbursement / repayment; only "Batalkan perintah" stays on the web.

String _today() => toYmd(DateTime.now());

/// Route of the loan detail.
String icLoanPath(int id) => '/intercompany-loans/$id';

/// Status chip: icon + label (never colour alone).
class IcLoanStatusChip extends StatelessWidget {
  const IcLoanStatusChip({super.key, required this.loan});
  final IcLoan loan;

  @override
  Widget build(BuildContext context) {
    final (IconData icon, PkTone tone) = switch (loan.status) {
      IcLoanStatus.instructed => (Icons.hourglass_top, PkTone.warn),
      IcLoanStatus.disbursed || IcLoanStatus.partiallyRepaid => (Icons.check_circle_outline, PkTone.ok),
      IcLoanStatus.repaid => (Icons.check_circle, PkTone.ok),
      IcLoanStatus.cancelled => (Icons.block, PkTone.bad),
    };
    return PkPill(key: Key('icloan-status-${loan.id}'), icon: icon, tone: tone, label: loan.label);
  }
}

// ---------------------------------------------------------------------------------------------------- instruction

/// `/intercompany-loans/new?borrower=&amount=&requests=`: the Owner or Finance (ADR 0034: role in both
/// PTs) orders PT X (lender) to lend to the short PT
/// (borrower). Lender list from `GET /intercompany-loans/lenders` (each PT's "Dana tersedia"; PTs short of the amount are
/// disabled), amount default = the gap, due date default = `defaultDueDate` (+30 days), reason required, the requests
/// waiting at their final step as optional links (pre-ticked: the request the form was opened from).
/// Opened from the "Pinjaman antar-PT" list (no `borrower`, user 2026-11-13: APK parity with the web's "+ Perintahkan
/// pinjaman") the user first picks the borrower among the PTs where he may instruct; changing it clears the
/// lender and the linked requests, as the web form does.
class IcLoanInstructScreen extends ConsumerStatefulWidget {
  const IcLoanInstructScreen({super.key, this.borrowerId, this.amount, this.requestIds = const []});

  /// The short PT of the request the form was opened from; null = picked in the form.
  final int? borrowerId;

  /// The gap of the request the form was opened from (fund panel); null = computed from the ticked requests.
  final int? amount;
  final List<int> requestIds;

  @override
  ConsumerState<IcLoanInstructScreen> createState() => _IcLoanInstructScreenState();
}

class _IcLoanInstructScreenState extends ConsumerState<IcLoanInstructScreen> {
  late final _amount = TextEditingController(text: widget.amount == null ? '' : groupRupiah(widget.amount));
  final _reason = TextEditingController();
  late final Set<int> _requestIds = {...widget.requestIds};
  late int? _borrowerId = widget.borrowerId ?? ref.read(accountProfileProvider)?.loanInstructCompanies.firstOrNull?.id;
  int? _lenderId;
  String? _dueDate;
  bool _seeded = false;
  bool _busy = false;
  Map<String, String> _errors = const {};
  String? _error;

  /// One idempotency key per distinct body (a retry of the same body replays; another body needs a new key).
  final _keys = <String, String>{};

  ({int borrower, int? amount}) get _query => (borrower: _borrowerId!, amount: widget.amount);

  @override
  void dispose() {
    _amount.dispose();
    _reason.dispose();
    super.dispose();
  }

  /// First data: due date default and — opened without an amount — the gap of the pre-ticked requests.
  void _seed(IcLenderOptions o) {
    if (_seeded) return;
    _seeded = true;
    _dueDate = o.defaultDueDate.isEmpty ? null : o.defaultDueDate;
    if (widget.amount == null && _requestIds.isNotEmpty) {
      final gap = _gapOf(o, _requestIds);
      if (gap > 0) _amount.text = groupRupiah(gap);
    }
  }

  /// Σ needed of [ids] − the borrower's availability (≥ 0) — the web's "Hitung" for a selection.
  static int _gapOf(IcLenderOptions o, Set<int> ids) {
    final need = o.borrower.waiting.where((w) => ids.contains(w.id)).fold<int>(0, (s, w) => s + w.needed);
    final gap = need - o.borrower.available;
    return gap < 0 ? 0 : gap;
  }

  void _calcAll(IcLenderOptions o) => setState(() {
    _requestIds
      ..clear()
      ..addAll(o.borrower.waiting.map((w) => w.id));
    _amount.text = groupRupiah(o.borrower.gapAll);
  });

  Future<void> _pickDue() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.tryParse(_dueDate ?? '') ?? today.add(const Duration(days: 30)),
      firstDate: today,
      lastDate: today.add(const Duration(days: 365 * 5)),
    );
    if (picked != null) setState(() => _dueDate = toYmd(picked));
  }

  Future<void> _submit(IcLenderOptions o) async {
    final t = AppLocalizations.of(context);
    final amount = parseRupiah(_amount.text);
    final lender = o.lenders.where((l) => l.company.id == _lenderId).firstOrNull;
    final errors = validateIcLoanInstruction(
      lenderId: _lenderId,
      amount: amount,
      dueDate: _dueDate,
      reason: _reason.text,
      today: _today(),
      lender: lender,
      borrowerHasReceivingAccount: o.borrower.hasReceivingAccount,
    );
    setState(() {
      _errors = errors;
      _error = null;
    });
    if (errors.isNotEmpty || lender == null || amount == null) return;
    final borrowerCode = o.borrower.company?.shortCode ?? '#$_borrowerId';
    final ok = await confirmAction(
      context,
      action: t.icLoanSubmit,
      summary: ['${lender.company.shortCode} → $borrowerCode', formatRupiah(amount), formatDateOnly(_dueDate)],
      note: t.icLoanConfirmBody(lender.company.shortCode, formatRupiah(amount), borrowerCode),
      confirmKey: const Key('icloan-confirm'),
    );
    if (!ok || !mounted) return;
    final body = icLoanCreateBody(
      borrowerCompanyId: _borrowerId!,
      lenderCompanyId: lender.company.id,
      amount: amount,
      dueDate: _dueDate!,
      reason: _reason.text,
      requestIds: [
        for (final w in o.borrower.waiting)
          if (_requestIds.contains(w.id)) w.id,
        // a pre-linked request that is no longer listed as waiting (e.g. the Owner's own Draft) stays linked
        for (final id in widget.requestIds)
          if (!o.borrower.waiting.any((w) => w.id == id) && _requestIds.contains(id)) id,
      ],
    );
    setState(() => _busy = true);
    try {
      final key = _keys.putIfAbsent(jsonEncode(body), () => const Uuid().v7());
      final loan = await ref.read(intercompanyLoansApiProvider).instruct(body, idempotencyKey: key);
      for (final id in _requestIds) {
        ref.invalidate(requestDetailProvider(id));
      }
      ref.invalidate(inboxProvider);
      if (!mounted) return;
      await showActionResult(context, message: t.icLoanInstructed(loan.docNo), action: t.icLoanSubmit);
      if (!mounted) return;
      final router = GoRouter.maybeOf(context);
      if (router != null) {
        unawaited(router.pushReplacement(icLoanPath(loan.id)));
      } else {
        await Navigator.of(context).maybePop(true);
      }
    } on ProblemException catch (e) {
      if (!mounted) return;
      setState(() {
        _error = icLoanAwareError(e, errorText);
        _errors = {
          ..._errors,
          for (final f in e.errors)
            if (_fieldOf(f.path) case final k?) k: f.message,
        };
      });
      // the lender's availability may have changed meanwhile (409 LOAN_LENDER_INSUFFICIENT)
      if (e.code == loanLenderInsufficientCode) ref.invalidate(icLenderOptionsProvider(_query));
      final message = icLoanAwareError(e, errorText);
      await showActionFailure(context, message, action: t.icLoanSubmit);
    } on Object catch (e) {
      if (!mounted) return;
      setState(() => _error = errorText(e));
      await showActionError(context, e, action: t.icLoanSubmit);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  static String? _fieldOf(String path) => switch (path.split('.').first) {
    'lenderCompanyId' => 'lender',
    'borrowerCompanyId' => 'borrower',
    'amount' => 'amount',
    'dueDate' => 'dueDate',
    'reason' => 'reason',
    'requestIds' => 'requests',
    _ => null,
  };

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    if (_borrowerId == null) {
      return Scaffold(
        appBar: AppBar(title: Text(t.icLoanInstructTitle)),
        body: PkEmptyState(key: const Key('icloan-not-owner'), icon: Icons.lock_outline, message: t.icLoanNotOwner),
      );
    }
    final provider = icLenderOptionsProvider(_query);
    return Scaffold(
      appBar: AppBar(title: Text(t.icLoanInstructTitle)),
      body: AsyncBody<IcLenderOptions>(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        data: (o) {
          _seed(o);
          return AbsorbPointer(absorbing: _busy, child: _form(context, o));
        },
      ),
    );
  }

  /// Borrower select (opened from the list): the PTs where the caller is Owner or Finance.
  Widget _borrowerPicker(BuildContext context) {
    final t = AppLocalizations.of(context);
    final options = ref.watch(accountProfileProvider)?.loanInstructCompanies ?? const <CompanyMembership>[];
    return DropdownButtonFormField<int>(
      key: const Key('icloan-borrower-pick'),
      initialValue: options.any((c) => c.id == _borrowerId) ? _borrowerId : null,
      isExpanded: true,
      decoration: InputDecoration(labelText: t.icLoanBorrower),
      items: [
        for (final c in options)
          DropdownMenuItem(
            value: c.id,
            child: Text('${c.code} — ${c.name}', overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: (v) {
        if (v == null || v == _borrowerId) return;
        setState(() {
          _borrowerId = v;
          _lenderId = null;
          _requestIds.clear();
          _errors = const {};
          _error = null;
        });
      },
    );
  }

  Widget _form(BuildContext context, IcLenderOptions o) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final amount = parseRupiah(_amount.text);
    final b = o.borrower;
    final borrowerCode = b.company?.shortCode ?? '#$_borrowerId';
    final selectedGap = _requestIds.isEmpty ? null : _gapOf(o, _requestIds);
    final money = theme.textTheme.bodyMedium?.copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
    return ListView(
      key: const Key('icloan-form'),
      padding: const EdgeInsets.all(16),
      children: [
        Text(t.icLoanInstructNote, style: pkMetaStyle(context)),
        const SizedBox(height: 12),
        if (widget.borrowerId == null) ...[_borrowerPicker(context), const SizedBox(height: 12)],
        // PT peminjam: its availability (same §1 definition) and the receiving account check
        PkCard(
          key: const Key('icloan-borrower'),
          radius: PkRadius.lg,
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              const PkIconChip(icon: Icons.call_received, tone: PkTone.primary, size: 40),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${t.icLoanBorrower}: ${b.company?.label ?? borrowerCode}', style: pkTitleStyle(context)),
                    const SizedBox(height: 2),
                    Text(t.icLoanAvailable(formatRupiah(b.available)), style: money),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (!b.hasReceivingAccount || _errors['borrower'] != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              _errors['borrower'] ?? t.icLoanBorrowerNoAccount,
              key: const Key('icloan-borrower-no-account'),
              style: TextStyle(color: theme.colorScheme.error),
            ),
          ),
        PkListTitle(t.icLoanLender),
        if (o.lenders.isEmpty)
          Text(t.icLoanNoLenders, key: const Key('icloan-no-lenders'))
        else
          for (final l in o.lenders) _lenderTile(context, l, amount),
        if (_errors['lender'] != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              _errors['lender']!,
              key: const Key('icloan-lender-error'),
              style: TextStyle(color: theme.colorScheme.error),
            ),
          ),
        const SizedBox(height: 16),
        PkCard(
          radius: PkRadius.lg,
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
          child: FormGrid(
            rowGap: 16,
            children: [
              FormGridCell(
                label: t.icLoanAmount,
                builder: (label) => TextField(
                  key: const Key('icloan-amount'),
                  controller: _amount,
                  keyboardType: TextInputType.number,
                  inputFormatters: const [RupiahInputFormatter()],
                  decoration: InputDecoration(
                    labelText: label,
                    prefixText: 'Rp ',
                    errorText: _errors['amount'],
                    helperText: _amountHint(t, amount, widget.amount ?? selectedGap),
                    helperMaxLines: 3,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              FormGridCell(
                label: t.icLoanDueDate,
                builder: (label) => InkWell(
                  key: const Key('icloan-due-date'),
                  onTap: _busy ? null : _pickDue,
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: label,
                      helperText: t.icLoanDueHelp,
                      errorText: _errors['dueDate'],
                      suffixIcon: const Icon(Icons.calendar_today),
                    ),
                    child: Text(formatDateOnly(_dueDate), key: const Key('icloan-due-value')),
                  ),
                ),
              ),
              FormGridCell(
                label: t.icLoanReason,
                full: true,
                builder: (label) => TextField(
                  key: const Key('icloan-reason'),
                  controller: _reason,
                  minLines: 2,
                  maxLines: 5,
                  maxLength: 1000,
                  decoration: InputDecoration(labelText: label, errorText: _errors['reason']),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(child: PkListTitle(t.icLoanRequests)),
            if (b.waiting.length > 1 && b.gapAll > 0)
              TextButton(
                key: const Key('icloan-calc-all'),
                onPressed: () => _calcAll(o),
                child: Text(t.icLoanCalcAll(formatRupiah(b.gapAll))),
              ),
          ],
        ),
        if (b.waiting.isEmpty)
          Text(t.icLoanRequestsNone, style: pkMetaStyle(context))
        else
          for (final w in b.waiting)
            CheckboxListTile(
              key: Key('icloan-request-${w.id}'),
              contentPadding: EdgeInsets.zero,
              dense: true,
              value: _requestIds.contains(w.id),
              onChanged: (v) => setState(() => v == true ? _requestIds.add(w.id) : _requestIds.remove(w.id)),
              title: Text('${w.label} · ${w.title}', overflow: TextOverflow.ellipsis),
              subtitle: Text(
                '${t.fundNeeded} ${formatRupiah(w.needed)}${w.gap > 0 ? ' · ${t.fundGap(formatRupiah(w.gap))}' : ''}',
              ),
            ),
        if (_errors['requests'] != null) Text(_errors['requests']!, style: TextStyle(color: theme.colorScheme.error)),
        if (_error != null)
          PkCard(
            key: const Key('icloan-error'),
            color: context.pk.badBg,
            margin: const EdgeInsets.only(top: 16),
            padding: const EdgeInsets.all(12),
            child: Text(_error!, style: TextStyle(color: context.pk.badOn)),
          ),
        const SizedBox(height: 20),
        OnlineOnlyButton(
          key: const Key('icloan-submit'),
          label: _busy ? t.processing : t.icLoanSubmit,
          icon: Icons.send,
          onPressed: _busy || !b.hasReceivingAccount ? null : () => _submit(o),
        ),
        const SizedBox(height: 32),
      ],
    );
  }

  /// "Default = kekurangan dana Rp X"; above / below the gap: a warning only (ADR 0029 §3.2 — several lenders, or a
  /// buffer, are allowed).
  String? _amountHint(AppLocalizations t, int? amount, int? gap) {
    if (gap == null || gap <= 0) return null;
    if (amount == null || amount == gap) return t.icLoanAmountGap(formatRupiah(gap));
    return amount > gap ? t.icLoanAmountAbove : t.icLoanAmountBelow(formatRupiah(gap - amount));
  }

  Widget _lenderTile(BuildContext context, IcLenderOption l, int? amount) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final enough = l.sufficientFor(amount);
    final selected = _lenderId == l.company.id;
    return Card(
      key: Key('icloan-lender-${l.company.id}'),
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 0,
      color: context.pk.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(PkRadius.md),
        side: BorderSide(color: selected ? theme.colorScheme.primary : context.pk.border, width: selected ? 2 : 1),
      ),
      child: ListTile(
        enabled: enough,
        selected: selected,
        leading: Icon(selected ? Icons.radio_button_checked : Icons.radio_button_unchecked),
        title: Text(l.company.label),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.icLoanAvailable(formatRupiah(l.available)), key: Key('icloan-lender-${l.company.id}-available')),
            if (!enough)
              Text(
                t.icLoanLenderShort,
                key: Key('icloan-lender-${l.company.id}-short'),
                style: TextStyle(color: context.pk.badText),
              ),
            if (l.warning != null || !l.hasReceivingAccount)
              Text(
                l.warning ?? t.icLoanLenderNoAccount,
                key: Key('icloan-lender-${l.company.id}-warning'),
                style: TextStyle(color: context.pk.warnText),
              ),
          ],
        ),
        onTap: enough ? () => setState(() => _lenderId = l.company.id) : null,
      ),
    );
  }
}

// ---------------------------------------------------------------------------------------------------- detail

/// `/intercompany-loans/:id`: figures, notes, linked requests, movements (read-only; repayments and voids are recorded on
/// the web) and — for Finance of the lender while it waits — "Catat pencairan".
class IcLoanDetailScreen extends ConsumerWidget {
  const IcLoanDetailScreen({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final value = ref.watch(icLoanDetailProvider(id));
    final loaded = value.value;
    // an older server sends no `destination` on the detail: the queue item's (its readers only)
    final queued = loaded != null && !loaded.destinationKnown && loaded.readsDestination
        ? ref.watch(icLoanQueueProvider).value?.items.where((i) => i.id == id).firstOrNull
        : null;
    return Scaffold(
      appBar: AppBar(title: Text(value.value?.docNo ?? t.icLoanTitle, overflow: TextOverflow.ellipsis)),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(icLoanDetailProvider(id).future),
        child: AsyncBody<IcLoan>(
          value: value,
          onRetry: () => ref.invalidate(icLoanDetailProvider(id)),
          data: (l) => _IcLoanBody(loan: l, queued: queued),
        ),
      ),
      bottomNavigationBar: switch (value) {
        AsyncData(:final value) when value.allowedActions.contains(IcLoanAction.repay) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: OnlineOnlyButton(
              key: const Key('icloan-action-repay'),
              label: t.loanRepay,
              icon: Icons.payments_outlined,
              onPressed: () async {
                await GoRouter.maybeOf(context)?.push('${icLoanPath(id)}/repay');
                ref.invalidate(icLoanDetailProvider(id));
              },
            ),
          ),
        ),
        AsyncData(:final value) when value.allowedActions.contains(IcLoanAction.disburse) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: OnlineOnlyButton(
              key: const Key('icloan-action-disburse'),
              label: t.icLoanDisburse,
              icon: Icons.account_balance,
              onPressed: () async {
                await GoRouter.maybeOf(context)?.push('${icLoanPath(id)}/disburse');
                ref.invalidate(icLoanDetailProvider(id));
              },
            ),
          ),
        ),
        _ => null,
      },
    );
  }
}

class _IcLoanBody extends ConsumerWidget {
  const _IcLoanBody({required this.loan, this.queued});
  final IcLoan loan;

  /// The queue item of this loan — only looked up for an older server's detail without `destination`.
  final IcLoan? queued;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final zone = ref.watch(currentProfileProvider)?.timezone;
    final l = loan;
    Widget row(String k, String v, {Key? key, TextStyle? style}) => PkKeyRow(k, v, valueKey: key, style: style);
    Widget note(String text, {Key? key, PkTone tone = PkTone.info}) => PkNote(text, key: key, tone: tone);
    final money = pkAmountStyle(context, base: theme.textTheme.bodyMedium);
    final destination = icLoanDestinationOf(l, queued: queued);
    final side = switch (l.side) {
      'lender' => t.icLoanSideLender,
      'borrower' => t.icLoanSideBorrower,
      _ => null,
    };
    final notes = <Widget>[
      if (l.ownRequestNote != null) note(l.ownRequestNote!, key: const Key('icloan-own-request')),
      if (l.droppedRequestNote != null)
        note(l.droppedRequestNote!, key: const Key('icloan-dropped-request'), tone: PkTone.warn),
      if (l.disburseBlockedByG1) note(t.icLoanG1Blocked, key: const Key('icloan-g1'), tone: PkTone.warn),
      if (destination.destination == null && destination.known && l.readsDestination)
        note(t.icLoanDestinationNone, key: const Key('icloan-destination-none'), tone: PkTone.bad),
      if (!l.lenderHasReceivingAccount && l.status.active)
        note(t.icLoanNoLenderAccount(l.lenderCode), key: const Key('icloan-lender-no-account'), tone: PkTone.warn),
      if (l.cancelReason != null)
        note(t.icLoanCancelledBecause(l.cancelReason!), key: const Key('icloan-cancelled'), tone: PkTone.bad),
    ];
    return ListView(
      key: const Key('icloan-detail'),
      padding: const EdgeInsets.all(16),
      children: [
        // headline card: number + status, lender → borrower, the amount
        PkCard(
          radius: PkRadius.lg,
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  DocNoChip(docNo: l.docNo),
                  IcLoanStatusChip(loan: l),
                  if (l.overdue)
                    PkPill(
                      key: Key('icloan-overdue-${l.id}'),
                      icon: Icons.warning_amber_rounded,
                      tone: PkTone.bad,
                      label: t.loanOverdueDays(l.daysOverdue),
                    ),
                  if (side != null) PkPill(label: side, tone: PkTone.primary),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const PkIconChip(icon: Icons.business, tone: PkTone.primary, size: 40),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          t.icLoanFlow(l.lenderCode, l.borrowerCode),
                          key: const Key('icloan-flow'),
                          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          formatRupiah(l.amount),
                          key: const Key('icloan-amount-value'),
                          style: pkAmountStyle(context, base: theme.textTheme.headlineSmall, fontSize: 24),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (l.status.active) ...[
                const SizedBox(height: 12),
                PkProgressBar(value: l.amount <= 0 ? 0 : l.repaidTotal / l.amount, color: context.pk.okText),
              ],
            ],
          ),
        ),
        PkCard(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              row(t.icLoanLender, l.lender?.label ?? '-', key: const Key('icloan-lender-value')),
              row(t.icLoanBorrower, l.borrower?.label ?? '-', key: const Key('icloan-borrower-value')),
              if (destination.destination != null)
                row(t.bankDestination, destination.destination!.text, key: const Key('icloan-destination-value')),
              if (l.status.active) ...[
                row(t.icLoanRepaid, formatRupiah(l.repaidTotal), key: const Key('icloan-repaid-value'), style: money),
                row(
                  t.icLoanOutstanding,
                  formatRupiah(l.outstanding),
                  key: const Key('icloan-outstanding-value'),
                  style: money?.copyWith(color: l.overdue ? context.pk.badText : null),
                ),
              ],
              row(t.icLoanInstructionDate, formatDateOnly(l.instructionDate)),
              row(
                t.icLoanDueDate,
                '${formatDateOnly(l.dueDate)} · ${t.icLoanNoInterest}',
                key: const Key('icloan-due-value'),
              ),
              if (l.createdByName != null) row(t.icLoanCreatedBy, l.createdByName!),
            ],
          ),
        ),
        PkSectionCard(
          title: t.icLoanReason,
          icon: Icons.notes,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l.reason, key: const Key('icloan-reason-value')),
              ...notes,
            ],
          ),
        ),
        if (l.requests.isNotEmpty)
          PkSectionCard(
            title: t.icLoanRequests,
            icon: Icons.receipt_long_outlined,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final r in l.requests)
                  ListTile(
                    key: Key('icloan-request-${r.id}'),
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    leading: const PkIconChip(icon: Icons.receipt_long_outlined, size: 32),
                    title: Text([r.label, ?r.title].join(' · '), overflow: TextOverflow.ellipsis),
                    subtitle: r.statusLabel == null && r.grandTotal == null
                        ? null
                        : Text([?r.statusLabel, if (r.grandTotal != null) formatRupiah(r.grandTotal!)].join(' · ')),
                    // only the borrower's people get the title: they may open the request
                    trailing: r.title == null ? null : const Icon(Icons.chevron_right),
                    onTap: r.title == null ? null : () => GoRouter.maybeOf(context)?.push('/requests/${r.id}'),
                  ),
              ],
            ),
          ),
        PkSectionCard(
          title: t.icLoanMovements,
          icon: Icons.swap_vert,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (l.movements.isEmpty)
                Text(t.icLoanMovementsEmpty, key: const Key('icloan-movements-empty'), style: pkMetaStyle(context))
              else
                for (final m in l.movements)
                  _MovementTile(
                    m: m,
                    zone: zone,
                    onVoid: !m.posted
                        ? null
                        : m.isDisbursement && l.allowedActions.contains(IcLoanAction.voidDisbursement)
                        ? () => _voidMovement(context, ref, l, m)
                        : !m.isDisbursement && l.allowedActions.contains(IcLoanAction.voidRepayment)
                        ? () => _voidMovement(context, ref, l, m)
                        : null,
                  ),
            ],
          ),
        ),
        if (l.allowedActions.contains(IcLoanAction.cancel))
          note(t.icLoanCancelWebHint, key: const Key('icloan-web-hint')),
        const SizedBox(height: 80),
      ],
    );
  }
}

/// Web "Void pencairan" / "Void" of a repayment (reason; a disbursement void that would take the borrower's "Dana
/// tersedia" below 0 asks for the confirmation of the 409 `LOAN_VOID_BORROWER_SHORTFALL_CONFIRM_REQUIRED`).
Future<void> _voidMovement(BuildContext context, WidgetRef ref, IcLoan l, IcLoanMovement m) async {
  final t = AppLocalizations.of(context);
  final label = m.isDisbursement ? t.icLoanVoidDisbursement : t.loanRepaymentVoidConfirm;
  final reason = await showReasonDialog(
    context,
    title: m.isDisbursement
        ? t.icLoanVoidDisbursementTitle(l.docNo)
        : t.icLoanVoidRepaymentTitle(m.label.toLowerCase()),
    description: m.isDisbursement
        ? t.icLoanVoidDisbursementBody(l.lenderCode, l.borrowerCode)
        : t.icLoanVoidRepaymentBody(l.borrowerCode, l.lenderCode),
    confirm: label,
    keyPrefix: 'icloan-void',
  );
  if (reason == null || !context.mounted) return;
  final api = ref.read(intercompanyLoansApiProvider);
  final key = const Uuid().v7();
  Future<void> send({bool confirm = false}) => m.isDisbursement
      ? api.voidDisbursement(
          l.id,
          reason: reason,
          confirmBorrowerShortfall: confirm,
          idempotencyKey: confirm ? '$key-c' : key,
        )
      : api.voidRepayment(l.id, m.id, reason: reason, idempotencyKey: key);
  try {
    try {
      await send();
    } on ProblemException catch (e) {
      if (e.code != loanVoidBorrowerShortfallCode || !context.mounted) rethrow;
      final ok = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          title: Text(t.icLoanVoidDisbursementTitle(l.docNo)),
          content: Text(t.icLoanVoidShortfallConfirm(l.borrowerCode)),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c, false), child: Text(t.cancel)),
            FilledButton(
              key: const Key('icloan-void-shortfall-confirm'),
              onPressed: () => Navigator.pop(c, true),
              child: Text(t.overrideConfirm),
            ),
          ],
        ),
      );
      if (ok != true) return;
      await send(confirm: true);
    }
    final done = m.isDisbursement ? t.icLoanVoidedDisbursement : t.loanRepaymentVoided;
    if (context.mounted) await showActionResult(context, message: done, action: label);
  } on ApiException catch (e) {
    final message = icLoanAwareError(e, errorText);
    if (context.mounted) await showActionFailure(context, message, action: label);
  } finally {
    ref.invalidate(icLoanDetailProvider(l.id));
    ref.invalidate(icLoanQueueProvider);
    ref.invalidate(cashAccountsProvider);
  }
}

class _MovementTile extends StatelessWidget {
  const _MovementTile({required this.m, this.zone, this.onVoid});
  final IcLoanMovement m;
  final String? zone;

  /// "Void pencairan" / "Void" when the server allows it.
  final VoidCallback? onVoid;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final strike = m.posted ? null : const TextStyle(decoration: TextDecoration.lineThrough);
    final when = m.transferAt != null ? formatServerDateTime(m.transferAt, zone: zone) : formatDateOnly(m.transferDate);
    final entries = [if (m.kkNo != null) 'KK ${m.kkNo}', if (m.kmNo != null) 'KM ${m.kmNo}'].join(' · ');
    return Container(
      key: Key('icloan-movement-${m.id}'),
      margin: const EdgeInsets.only(top: 4, bottom: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: m.posted ? null : theme.colorScheme.surfaceContainerHighest,
        border: Border.all(color: context.pk.border),
        borderRadius: BorderRadius.circular(PkRadius.sm + 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(m.label, style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
              ),
              Text(
                formatRupiah(m.amount),
                style: pkAmountStyle(context, base: theme.textTheme.bodyMedium)?.merge(strike),
              ),
            ],
          ),
          Text([when, ?m.executedByName].join(' · '), style: theme.textTheme.bodySmall?.merge(strike)),
          if (entries.isNotEmpty)
            Text(entries, key: Key('icloan-movement-${m.id}-entries'), style: theme.textTheme.bodySmall?.merge(strike)),
          if (m.fromAccountName != null || m.toAccountNoMasked != null)
            Text(
              [
                ?m.fromAccountName,
                if (m.toAccountNoMasked != null) '→ ${m.toAccountName ?? ''} ${m.toAccountNoMasked}'.trim(),
              ].join(' '),
              style: theme.textTheme.bodySmall?.merge(strike),
            ),
          if (m.bankRef != null)
            Text('${t.bankRefLabel}: ${m.bankRef}', style: theme.textTheme.bodySmall?.merge(strike)),
          if (!m.posted)
            Text(
              m.voidReason == null ? t.icLoanMovementVoid : t.icLoanMovementVoidReason(m.voidReason!),
              key: Key('icloan-movement-void-${m.id}'),
              style: theme.textTheme.bodySmall?.copyWith(color: context.pk.badText),
            ),
          if (onVoid != null)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                key: Key('icloan-movement-${m.id}-void'),
                onPressed: onVoid,
                icon: const Icon(Icons.block, size: 18),
                label: Text(m.isDisbursement ? t.icLoanVoidDisbursement : t.cashVoid),
              ),
            ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------------------------------- disbursement

/// `/intercompany-loans/:id/disburse`: the loan (detail) while the server offers `disburse` to the caller, with the
/// borrower's receiving account from the detail — from the disbursement queue only for an older server's detail
/// without `destination` (once the queue has loaded).
class IcLoanDisburseRoute extends ConsumerWidget {
  const IcLoanDisburseRoute({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final detail = ref.watch(icLoanDetailProvider(id));
    final queued = detail.value?.destinationKnown == false
        ? ref.watch(icLoanQueueProvider).value?.items.where((i) => i.id == id).firstOrNull
        : null;
    return AsyncBody<IcLoan>(
      value: detail,
      onRetry: () => ref.invalidate(icLoanDetailProvider(id)),
      data: (loan) {
        if (!loan.allowedActions.contains(IcLoanAction.disburse)) {
          return Scaffold(
            appBar: AppBar(title: Text(t.icLoanDisburseTitle)),
            body: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                loan.disburseBlockedByG1 ? t.icLoanG1Blocked : t.icLoanNotInQueue,
                key: const Key('icloan-not-disbursable'),
              ),
            ),
          );
        }
        final destination = icLoanDestinationOf(loan, queued: queued);
        return IcLoanDisburseScreen(
          loan: loan,
          destination: destination.destination,
          destinationKnown: destination.known,
        );
      },
    );
  }
}

/// `/intercompany-loans/:id/repay`: "Catat pengembalian" while the server offers `repay` to the caller (Finance of the
/// borrower).
class IcLoanRepayRoute extends ConsumerWidget {
  const IcLoanRepayRoute({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    return AsyncBody<IcLoan>(
      value: ref.watch(icLoanDetailProvider(id)),
      onRetry: () => ref.invalidate(icLoanDetailProvider(id)),
      data: (loan) => loan.allowedActions.contains(IcLoanAction.repay)
          ? IcLoanDisburseScreen(loan: loan, repay: true, destinationKnown: false)
          : Scaffold(
              appBar: AppBar(title: Text(t.icLoanRepayTitle)),
              body: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(t.icLoanNotRepayable, key: const Key('icloan-not-repayable')),
              ),
            ),
    );
  }
}

/// "Catat pencairan" (Finance of the LENDER) or, with [repay], "Catat pengembalian" (Finance of the BORROWER, amount
/// ≤ sisa, destination = the lender's receiving account): the transfer form without a cost center — source account of the lender
/// (any active account, the fund pool), date + time of the bank proof (lender zone), bank reference, proof photo; a
/// confirmable 409 (overdraft, QA-04) asks "Tetap simpan". The amount is the loan amount (server-set).
class IcLoanDisburseScreen extends ConsumerStatefulWidget {
  const IcLoanDisburseScreen({
    super.key,
    required this.loan,
    this.destination,
    this.destinationKnown = true,
    this.repay = false,
  });
  final IcLoan loan;
  final IcLoanDestination? destination;

  /// Phase 3: the repayment (paying PT = the borrower) instead of the disbursement.
  final bool repay;

  /// The detail carried `destination` (or, from an older server, the queue was loaded): a null [destination] then means
  /// "none designated" (the disbursement will be refused).
  final bool destinationKnown;

  @override
  ConsumerState<IcLoanDisburseScreen> createState() => _IcLoanDisburseScreenState();
}

class _IcLoanDisburseScreenState extends ConsumerState<IcLoanDisburseScreen> {
  final _bankRef = TextEditingController();
  int? _cashAccountId;
  DateTime? _at;
  Uint8List? _proof;
  int? _proofMediaId;
  bool _busy = false;
  bool _tried = false;
  String? _error;
  final _keys = <String, String>{};

  /// The paying PT: the lender disburses, the borrower repays.
  int? get _payerId => widget.repay ? widget.loan.borrower?.id : widget.loan.lender?.id;

  /// Repayment amount (default = the outstanding balance).
  late final _amount = TextEditingController(text: groupRupiah(widget.loan.outstanding));

  Duration get _zoneOffset => offsetForZone(ref.read(accountProfileProvider)?.forCompany(_payerId).timezone);

  @override
  void dispose() {
    _bankRef.dispose();
    _amount.dispose();
    super.dispose();
  }

  Map<String, String> _issues() {
    final amount = parseRupiah(_amount.text);
    return {
      if (widget.repay && (amount == null || amount <= 0)) 'amount': 'Nominal pengembalian wajib diisi (> 0).',
      if (widget.repay && amount != null && amount > widget.loan.outstanding)
        'amount': 'Nominal melebihi sisa pinjaman.',
      // ADR 0029: no Pusat Biaya here (a loan between PTs is never a cost) — no automatic loan reason either
      ...validateTransferForm(
        cashAccountId: _cashAccountId,
        transferAt: _at,
        zoneOffset: _zoneOffset,
        bankRef: _bankRef.text,
        hasProof: _proof != null,
        nowUtc: DateTime.now().toUtc(),
      ),
    };
  }

  Future<void> _addProof({required bool fromCamera}) async {
    final t = AppLocalizations.of(context);
    final raw = await ref.read(proofPickerProvider)(context, fromCamera: fromCamera);
    if (raw == null || !mounted) return;
    setState(() => _busy = true);
    try {
      final photo = await ref
          .read(photoCompressorProvider)
          .compress(raw, receiptTargetFor(ref.read(currentProfileProvider)));
      setState(() {
        _proof = photo.bytes;
        _proofMediaId = null;
      });
    } on PhotoTooLargeException catch (e) {
      if (mounted) showSnack(context, e.message);
    } on Object {
      if (mounted) showSnack(context, t.cameraUnavailable);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _submit({bool confirmOverdraft = false}) async {
    final t = AppLocalizations.of(context);
    setState(() {
      _tried = true;
      _error = null;
    });
    if (_issues().isNotEmpty) return;
    final loan = widget.loan;
    final label = widget.repay ? t.loanRepaySave : t.icLoanDisburse;
    if (!confirmOverdraft) {
      final amount = widget.repay ? parseRupiah(_amount.text) : loan.amount;
      final summary = [
        loan.docNo,
        '${loan.lenderCode} → ${loan.borrowerCode}',
        amount == null ? null : formatRupiah(amount),
        _bankRef.text.trim(),
      ];
      if (!await confirmAction(context, action: label, summary: summary) || !mounted) return;
    }
    setState(() => _busy = true);
    try {
      _proofMediaId ??= await ref
          .read(financeApiProvider)
          .uploadProof(_proof!, filename: '${widget.repay ? 'bukti-pengembalian' : 'bukti-pencairan'}-${loan.id}.jpg');
      final body = widget.repay
          ? icLoanRepayBody(
              amount: parseRupiah(_amount.text)!,
              cashAccountId: _cashAccountId!,
              transferAt: transferAtString(_at!, _zoneOffset),
              bankRef: _bankRef.text,
              proofMediaId: _proofMediaId!,
              confirmOverdraft: confirmOverdraft,
            )
          : icLoanDisburseBody(
              cashAccountId: _cashAccountId!,
              transferAt: transferAtString(_at!, _zoneOffset),
              bankRef: _bankRef.text,
              proofMediaId: _proofMediaId!,
              confirmOverdraft: confirmOverdraft,
            );
      final key = _keys.putIfAbsent(jsonEncode(body), () => const Uuid().v7());
      final api = ref.read(intercompanyLoansApiProvider);
      final out = widget.repay
          ? await api.repay(loan.id, body, idempotencyKey: key)
          : await api.disburse(loan.id, body, idempotencyKey: key);
      ref.invalidate(icLoanQueueProvider);
      ref.invalidate(icLoanDetailProvider(loan.id));
      if (_payerId != null) ref.invalidate(cashAccountsProvider(_payerId));
      if (!mounted) return;
      final kk = out.disbursement?.kkNo;
      final km = out.disbursement?.kmNo;
      final done = widget.repay
          ? t.icLoanRepayDone(out.docNo, formatRupiah(parseRupiah(_amount.text) ?? 0))
          : kk != null && km != null
          ? t.icLoanDisbursed(out.docNo, kk, km)
          : t.icLoanDisbursedShort(out.docNo);
      await showActionResult(context, message: done, action: label);
      if (!mounted) return;
      final router = GoRouter.maybeOf(context);
      if (router != null && router.canPop()) {
        router.pop(true);
      } else {
        await Navigator.of(context).maybePop(true);
      }
    } on ProblemException catch (e) {
      final prompt = transferOverridePrompt(t, e);
      if (!mounted) return;
      if (prompt == null || prompt.flag != 'confirmOverdraft') {
        final message = icLoanAwareError(e, errorText);
        setState(() => _error = message);
        if (e.code == loanLenderInsufficientCode) ref.invalidate(icLoanQueueProvider);
        await showActionFailure(context, message, action: label);
        return;
      }
      setState(() => _busy = false);
      final ok = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          title: Text(prompt.title),
          content: Text(prompt.lines.join('\n\n')),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c, false), child: Text(t.cancel)),
            FilledButton(
              key: const Key('icloan-override-confirm'),
              onPressed: () => Navigator.pop(c, true),
              child: Text(t.overrideConfirm),
            ),
          ],
        ),
      );
      if (!mounted) return;
      if (ok != true) {
        setState(() => _error = t.overrideCancelled);
        return;
      }
      await _submit(confirmOverdraft: true);
    } on Object catch (e) {
      if (mounted) setState(() => _error = errorText(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final loan = widget.loan;
    final issues = _tried ? _issues() : const <String, String>{};
    final accounts = ref.watch(cashAccountsProvider(_payerId));
    // ADR 0029 §3.5: active accounts (the PT's fund pool; DRMS 24/10: no site exclusion any more) pay an inter-PT loan
    final pool = (accounts.value ?? const <CashAccountOption>[]).where((a) => a.active).toList();
    if (_cashAccountId == null && pool.isNotEmpty) _cashAccountId = pool.first.id;
    final zone = zoneAbbrev(ref.watch(accountProfileProvider)?.forCompany(_payerId).timezone);
    final destination = widget.destination;
    return Scaffold(
      appBar: AppBar(title: Text(widget.repay ? t.icLoanRepayTitle : t.icLoanDisburseTitle)),
      body: AbsorbPointer(
        absorbing: _busy,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            PkCard(
              key: const Key('icloan-disburse-amount-card'),
              radius: PkRadius.lg,
              color: context.pk.infoBg,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.repay
                        ? t.icLoanRepayAmount(formatRupiah(loan.outstanding), loan.borrowerCode, loan.lenderCode)
                        : t.icLoanDisburseAmount(formatRupiah(loan.amount), loan.lenderCode, loan.borrowerCode),
                    key: const Key('icloan-disburse-amount'),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  Text(widget.repay ? t.icLoanRepayHelp : t.icLoanDisburseHelp, style: theme.textTheme.bodySmall),
                  const Divider(height: 20),
                  Text(
                    '${loan.docNo} · ${t.loanDueOn(formatDateOnly(loan.dueDate))}',
                    style: theme.textTheme.bodyMedium,
                  ),
                  if (destination != null)
                    Text(
                      '${t.bankDestination}: ${destination.text}',
                      key: const Key('icloan-destination'),
                      style: theme.textTheme.bodySmall,
                    )
                  else if (widget.repay && !loan.lenderHasReceivingAccount)
                    Text(
                      t.icLoanNoLenderAccount(loan.lenderCode),
                      key: const Key('icloan-lender-no-account'),
                      style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error),
                    )
                  else if (widget.destinationKnown)
                    Text(
                      t.icLoanDestinationNone,
                      key: const Key('icloan-destination-none'),
                      style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            PkCard(
              radius: PkRadius.lg,
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
              child: FormGrid(
                children: [
                  if (widget.repay)
                    FormGridCell(
                      label: t.cashAmount,
                      builder: (label) => TextField(
                        key: const Key('icloan-repay-amount'),
                        controller: _amount,
                        keyboardType: TextInputType.number,
                        inputFormatters: const [RupiahInputFormatter()],
                        decoration: InputDecoration(
                          labelText: label,
                          prefixText: 'Rp ',
                          errorText: issues['amount'],
                          helperText: t.loanRepayOutstanding(formatRupiah(loan.outstanding)),
                        ),
                      ),
                    ),
                  FormGridCell(
                    label: t.cashAccountLabel,
                    child: switch (accounts) {
                      AsyncError(:final error) => Text(
                        errorText(error),
                        style: TextStyle(color: theme.colorScheme.error),
                      ),
                      AsyncData() when pool.isEmpty => Text(
                        t.icLoanNoAccounts,
                        key: const Key('icloan-no-accounts'),
                        style: TextStyle(color: theme.colorScheme.error),
                      ),
                      _ => MasterPickerField(
                        key: const Key('icloan-cash-account'),
                        label: t.cashAccountLabel,
                        items: [
                          for (final a in pool)
                            MasterItem(a.id, a.balance == null ? a.name : '${a.name} · ${formatRupiah(a.balance!)}'),
                        ],
                        value: _cashAccountId,
                        allowNone: false,
                        errorText: issues['cashAccountId'],
                        helperText: t.icLoanAccountHelp,
                        onChanged: (v) => setState(() => _cashAccountId = v),
                      ),
                    },
                  ),
                  FormGridCell(
                    label: t.transferAtLabel,
                    builder: (label) => InkWell(
                      key: const Key('transfer-at'),
                      onTap: () async {
                        final at = await pickTransferAt(context, zoneOffset: _zoneOffset, current: _at);
                        if (at != null && mounted) setState(() => _at = at);
                      },
                      child: InputDecorator(
                        decoration: InputDecoration(
                          labelText: label,
                          helperText: t.transferAtHelp,
                          errorText: issues['transferAt'],
                          suffixIcon: const Icon(Icons.event),
                        ),
                        child: Text(
                          _at == null ? t.transferAtHint : transferAtText(_at!, zone),
                          style: _at == null ? theme.textTheme.bodyLarge?.copyWith(color: theme.hintColor) : null,
                        ),
                      ),
                    ),
                  ),
                  FormGridCell(
                    label: t.bankRefLabel,
                    builder: (label) => TextField(
                      key: const Key('transfer-bank-ref'),
                      controller: _bankRef,
                      maxLength: 64,
                      decoration: InputDecoration(
                        labelText: label,
                        hintText: t.bankRefHint,
                        errorText: issues['bankRef'],
                      ),
                      onChanged: (_) => _tried ? setState(() {}) : null,
                    ),
                  ),
                  FormGridCell(
                    label: t.transferProofLabel,
                    full: true,
                    stackedLabel: true,
                    child: TransferProofPicker(
                      proof: _proof,
                      error: issues['proof'],
                      onAdd: (fromCamera) => _addProof(fromCamera: fromCamera),
                    ),
                  ),
                ],
              ),
            ),
            if (_error != null)
              PkCard(
                key: const Key('icloan-disburse-error'),
                color: context.pk.badBg,
                margin: const EdgeInsets.only(top: 16),
                padding: const EdgeInsets.all(12),
                child: Text(_error!, style: TextStyle(color: context.pk.badOn)),
              ),
            const SizedBox(height: 20),
            OnlineOnlyButton(
              key: const Key('icloan-disburse-submit'),
              label: _busy ? t.processing : (widget.repay ? t.loanRepaySave : t.icLoanDisburse),
              icon: Icons.account_balance,
              onPressed: _busy ? null : _submit,
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------------------------------- Finance queue

/// "Pencairan pinjaman antar-PT" above the transfer queue (Finance with `disburseIntercompanyLoan` in the selection):
/// instructed loans whose LENDER is a PT where the caller is Finance. Hidden when empty, when the server is older or
/// the queue cannot be loaded (the transfer queue below stays usable).
class IcLoanQueueSection extends ConsumerWidget {
  const IcLoanQueueSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allowed = ref.watch(currentProfileProvider)?.capabilities.disburseIntercompanyLoan ?? false;
    if (!allowed) return const SizedBox.shrink();
    final t = AppLocalizations.of(context);
    final value = ref.watch(icLoanQueueProvider);
    final items = value.value?.items ?? const <IcLoan>[];
    if (value.hasError || items.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        key: const Key('icloan-queue'),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PkListTitle(t.icLoanQueueTitle(items.length), padding: const EdgeInsets.only(bottom: 10)),
          for (final l in items) IcLoanQueueCard(loan: l),
        ],
      ),
    );
  }
}

/// One instructed loan: PJA number, lender → borrower, amount, due date, destination, G1 note, "Catat pencairan".
class IcLoanQueueCard extends ConsumerWidget {
  const IcLoanQueueCard({super.key, required this.loan});
  final IcLoan loan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final l = loan;
    // Finance IN the lender PT (the server re-checks; G1: never the instruction's creator)
    final finance = ref.watch(accountProfileProvider)?.forCompany(l.lender?.id).has(Role.finance) ?? false;
    final can = finance && l.canDisburse != false;
    return PkCard(
      key: Key('icloan-q-${l.id}'),
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      onTap: () => context.push(icLoanPath(l.id)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PkIconChip(icon: Icons.business, size: 38),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.docNo,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(t.icLoanFlow(l.lenderCode, l.borrowerCode), style: pkTitleStyle(context)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                formatRupiah(l.amount),
                key: Key('icloan-q-${l.id}-amount'),
                style: pkAmountStyle(context, base: theme.textTheme.titleMedium),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '${formatDateOnly(l.instructionDate)} · ${t.loanDueOn(formatDateOnly(l.dueDate))}',
            style: pkMetaStyle(context),
          ),
          if (l.reason.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(l.reason, maxLines: 2, overflow: TextOverflow.ellipsis),
            ),
          const SizedBox(height: 4),
          Text(
            l.destination == null ? t.icLoanDestinationNone : '${t.bankDestination}: ${l.destination!.text}',
            key: Key('icloan-q-${l.id}-destination'),
            style: theme.textTheme.bodySmall?.copyWith(color: l.destination == null ? theme.colorScheme.error : null),
          ),
          if (l.g1Note != null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                l.g1Note!,
                key: Key('icloan-q-${l.id}-g1'),
                style: theme.textTheme.bodySmall?.copyWith(color: context.pk.warnText, fontWeight: FontWeight.w600),
              ),
            ),
          if (can) ...[
            const SizedBox(height: 12),
            FilledButton.icon(
              key: Key('icloan-q-${l.id}-disburse'),
              onPressed: () => context.push('${icLoanPath(l.id)}/disburse'),
              icon: const Icon(Icons.account_balance),
              label: Text(t.icLoanDisburse),
            ),
          ],
        ],
      ),
    );
  }
}
