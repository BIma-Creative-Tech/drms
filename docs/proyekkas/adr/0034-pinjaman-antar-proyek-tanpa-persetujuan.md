# ADR 0034 — Pinjaman antar proyek dan pengembaliannya tanpa persetujuan

- **Status:** accepted (user decisions 2026-12-30). Not released yet: merge, staging and production need the usual approval.
- **Date:** 2026-12-30
- **Branch:** `feat/d3012-loan-direct-finance`
- **Amends:** [ADR 0022](0022-inter-project-loan.md) §3–§4, §7 and its amendment 2026-10-24 (Direktur → Owner levels),
  [ADR 0029](0029-fund-check-and-inter-pt-loans.md) §3.4 (Owner-only instruction, G1 on the disbursement),
  [ADR 0031](0031-pusat-biaya-akun-kas.md) amendments 2026-10-24 and 2026-10-26.

## Context

The Owner is often too busy to decide inter-project loans. In production the 57 loans filed by Finance waited a median
0.5 h for the Direktur, 7.0 h for the Owner (at most 75.7 h) and 0.3 h for Finance's transfer. Money between two
projects of the same PT does not leave the PT; the expense that finally spends it still has its own approval.

## Decision

1. **No approval** for an inter-project loan (PJ) and for its repayment. A submitted loan is `approved` at once (numbered,
   level 0, decided by its creator, audited `directSubmission`). Money between two accounts becomes a transfer order in
   Antrian Transfer, assigned to every Finance user of the PT; goods stay a claim. A loan of money is refused (409) while
   either project has no Pusat Biaya: without two accounts there is nothing for Finance to transfer. A repayment of a cash-backed loan is
   likewise a transfer order at once.
2. **Who files:** the borrower project's PM, Finance and **Admin** (`pk-admin`; not `pk-admin-staff`) of the PT.
3. **Finance executes or cancels with a reason.** Before the transfer the creator, Finance, Admin, Direktur and Owner may
   cancel. After the transfer only Finance may: the KK / KM are reversed in the same transaction, refused while a repayment
   is posted or open, or when the borrower account no longer holds the money (then it is settled by a repayment).
4. **The filer may execute his own transfer** (audited `selfExecuted`), for inter-PT loans too.
5. **Hard fund check:** in a PT with "Cek dana" on, the lender account's dana bebas must cover the loan at submit and
   again at the transfer (409 `FUND_INSUFFICIENT`; the balance is named only to roles that read Kas, not to a filing PM). A PT with the switch off is not checked, except for instructed loans.
6. **"Instruksi pinjam antar proyek"** stays, without a separate approval; the final decider, Finance and Admin may use it.
   **The expense request itself still needs the Owner's approval** — nothing changes in the expense flow.
7. **Inter-PT loans (PJA)** may be instructed (and an open instruction cancelled) by the Owner or by Finance, holding one
   of these stored roles in **both** PTs. Finance of the lender PT disburses, the instruction's creator included.
8. **Visibility instead of approval:** Direktur and Owner get an in-app notification for each loan filed; overdue
   reminders also go to Finance and Admin; every step is in the audit log.

## Consequences

- A **repayment** is not checked against the borrower account's dana bebas at submit (as before); the transfer still
  refuses to overdraw the balance without confirmation. Open question to the user, 2026-12-30.
- One Finance user can file, transfer and instruct alone. This is accepted by the user; the controls left are the fund
  check, the audit trail, the notifications and the reports.
- **In flight:** no data migration. A loan or repayment submitted before keeps its Direktur / Owner steps and can still
  be decided; Finance or Admin may also cancel it so that it is filed again. The approve / reject endpoints stay for these.
- **Released APKs** keep working: they show what the server returns (`allowedActions`, `statusLabel`); the button text
  "Ajukan ke Direktur" and empty Direktur / Owner steps disappear with the next APK. `repaymentNeedsApproval` keeps its
  name and now means "filed, then transferred"; `disburseBlockedByG1` is always false.
- **DB:** `20261230_100000_d3012_loan_direct_enums` (`enum_project_loans_submitter_role` += admin) and
  `20261230_100100_d3012_loan_direct_guard`, which patches five guard functions from their current definition. It is
  additive: every path of the previous image stays valid. Down is refused once an Admin filed a loan.
