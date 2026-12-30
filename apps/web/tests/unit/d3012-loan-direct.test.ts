import { readFileSync } from 'node:fs'
import { join } from 'node:path'

import { describe, expect, it } from 'vitest'

import { withCompanyContext, type Role } from '@/access/roles'
import { LoanSummary } from '@/api/v1/schemas-loans'
import { meCapabilities } from '@/api/v1/endpoints/me'
import { icInstructCompanies, mayInstructIcLoan } from '@/domain/intercompany/instruct-access'
import { IC_LOAN_NOTIFY_DEFAULTS, renderLoanText as renderIc } from '@/domain/intercompany/loan-rules'
import { instructedLoanReason, LOAN_SUBMITTER_LABELS, LOAN_SUBMITTER_ROLES, loanAllowedActions, loanOriginLabel, type LoanActorContext } from '@/domain/loans/rules'
import { LOAN_NOTIFICATION_DEFAULTS, renderLoanText } from '@/domain/loans/service'
import { migrations } from '@/migrations'
import { withPrelude } from '@/migrations/20261013_610000_d1310_renumber'
import { LOANS_GUARD_NEW } from '@/migrations/20261026_100200_d2610_owner_loan_guard'
import { LOAN_DIRECT_PATCHES, patchLoanDirect } from '@/migrations/20261230_100100_d3012_loan_direct_guard'

const src = (p: string) => readFileSync(join(process.cwd(), p), 'utf8')

/** ADR 0034 (user 2026-12-30): inter-project loans and repayments without approval; Finance may instruct inter-PT loans. */
const ctx = (over: Partial<LoanActorContext> = {}): LoanActorContext => ({ status: 'draft', isCreator: false, isBorrowerPm: false, isDirektur: false, isFinance: false, isAdmin: false, mayDecide: false, hasRepayment: false, ...over })

describe('who does what on a loan', () => {
  it('Admin files like Finance; repays; never transfers', () => {
    expect(loanAllowedActions(ctx({ isCreator: true, isAdmin: true }))).toEqual(['edit', 'submit', 'cancel'])
    expect(loanAllowedActions(ctx({ isAdmin: true }))).toEqual([]) // another one's Draft
    expect(loanAllowedActions(ctx({ status: 'approved', isAdmin: true, cashBacked: true, disbursed: false }))).toEqual(['cancel'])
    expect(loanAllowedActions(ctx({ status: 'approved', isAdmin: true, cashBacked: true, disbursed: true }))).toEqual(['repay'])
  })

  it('before the transfer: creator, Finance, Admin, Direktur / Owner cancel; a PM who did not file it does not', () => {
    const waiting = { status: 'approved' as const, cashBacked: true, disbursed: false }
    for (const who of [{ isCreator: true }, { isFinance: true }, { isAdmin: true }, { isDirektur: true }]) expect(loanAllowedActions(ctx({ ...waiting, ...who }))).toContain('cancel')
    expect(loanAllowedActions(ctx({ ...waiting, isBorrowerPm: true }))).toEqual([])
    expect(loanAllowedActions(ctx({ ...waiting, isCreator: true, isFinance: true }))).toEqual(['cancel', 'disburse']) // own transfer allowed
  })

  it('once transferred: only Finance, without a posted or open repayment, never an automatic loan', () => {
    const done = { status: 'approved' as const, cashBacked: true, disbursed: true }
    expect(loanAllowedActions(ctx({ ...done, isFinance: true }))).toContain('cancel')
    for (const who of [{ isCreator: true, isBorrowerPm: true }, { isAdmin: true }, { isDirektur: true }]) expect(loanAllowedActions(ctx({ ...done, ...who }))).not.toContain('cancel')
    expect(loanAllowedActions(ctx({ ...done, isFinance: true, hasOpenRepayment: true }))).not.toContain('cancel')
    expect(loanAllowedActions(ctx({ ...done, isFinance: true, hasRepayment: true }))).not.toContain('cancel')
    expect(loanAllowedActions(ctx({ ...done, isFinance: true, origin: 'transfer' }))).not.toContain('cancel')
    expect(loanAllowedActions(ctx({ ...done, status: 'partially_repaid', isFinance: true, hasRepayment: true }))).toEqual(['repay'])
  })

  it('labels: Admin, instructed by Finance / Admin', () => {
    expect(LOAN_SUBMITTER_ROLES).toEqual(['pm', 'finance', 'owner', 'admin'])
    expect(LOAN_SUBMITTER_LABELS.admin).toBe('Admin')
    expect(loanOriginLabel('manual', 'admin')).toBe('Diajukan Admin')
    expect(loanOriginLabel('manual', 'finance', true)).toBe('Instruksi Finance')
    expect(loanOriginLabel('manual', 'owner', true)).toBe('Instruksi Owner')
    expect(instructedLoanReason('Termin', 'PB/1', 'admin')).toBe('Termin (instruksi Admin untuk pengajuan PB/1)')
    expect(LoanSummary.shape.submitterRole.safeParse('admin').success).toBe(true)
  })

  it('no text promises an approval any more', () => {
    for (const [event, t] of Object.entries(LOAN_NOTIFICATION_DEFAULTS)) {
      if (['project_loan.pending', 'project_loan.pending_owner', 'project_loan.approved', 'project_loan.rejected', 'project_loan.repayment_pending', 'project_loan.repayment_pending_owner', 'project_loan.repayment_approved', 'project_loan.repayment_rejected'].includes(event)) continue // rows submitted before
      expect(`${t.title} ${t.body}`, event).not.toMatch(/disetujui Owner|Menunggu persetujuan/)
    }
    expect(renderLoanText(LOAN_NOTIFICATION_DEFAULTS['project_loan.cancelled'].body, { docNo: 'PJ/1', reason: 'salah nilai' })).toContain('Alasan: salah nilai')
    expect(renderIc(IC_LOAN_NOTIFY_DEFAULTS['icloan.instructed'].body, { actor: 'Finance', lender: 'A' })).toMatch(/^Finance memerintahkan PT A/)
  })
})

describe('inter-PT instruction (Owner or Finance, both PTs)', () => {
  const user = (memberships: Array<{ company: number; roles: Role[] }>) => ({ user: withCompanyContext({ id: 7, collection: 'users' }, memberships.map((m) => ({ ...m, employee: null })), null, false) })
  it('stored pk-principal / pk-finance per PT; needs two PTs', () => {
    const fin2 = user([{ company: 1, roles: ['pk-finance'] }, { company: 2, roles: ['pk-finance'] }, { company: 3, roles: ['pk-owner', 'pk-admin'] }])
    expect(icInstructCompanies(fin2)).toEqual([1, 2])
    expect([1, 2, 3].map((c) => mayInstructIcLoan(fin2, c))).toEqual([true, true, false])
    const fin1 = user([{ company: 1, roles: ['pk-finance'] }, { company: 2, roles: ['pk-admin'] }])
    expect(mayInstructIcLoan(fin1, 1)).toBe(false)
  })
  it('/me capability: Finance of two PTs yes, of one PT no; the Owner as before', () => {
    const cap = (r: ReturnType<typeof user>, roles: Role[], company?: number) => meCapabilities(r as never, roles, { company }).instructIntercompanyLoan
    const fin2 = user([{ company: 1, roles: ['pk-finance'] }, { company: 2, roles: ['pk-finance'] }])
    expect([cap(fin2, ['pk-finance'], 1), cap(fin2, ['pk-finance'])]).toEqual([true, true])
    const fin1 = user([{ company: 1, roles: ['pk-finance'] }])
    expect([cap(fin1, ['pk-finance'], 1), cap(fin1, ['pk-finance'])]).toEqual([false, false])
    expect(cap(user([{ company: 1, roles: ['pk-principal'] }]), ['pk-principal'], 1)).toBe(true)
  })
})

describe('migrations 20261230_10xx00_d3012_*', () => {
  it('registered last, enum before guard, names sorted; the snapshot adds only the enum value', () => {
    const names = migrations.map((m) => m.name)
    const i = names.indexOf('20261230_100000_d3012_loan_direct_enums')
    expect(names.slice(i, i + 2)).toEqual(['20261230_100000_d3012_loan_direct_enums', '20261230_100100_d3012_loan_direct_guard'])
    expect([...names].sort()).toEqual(names)
    type Snap = { id: string; enums: Record<string, { values: string[] }>; tables: unknown }
    const snap = JSON.parse(src('src/migrations/20261230_100000_d3012_loan_direct_enums.json')) as Snap
    const prev = JSON.parse(src('src/migrations/20261026_100100_d2610_owner_loan_schema.json')) as Snap
    expect(snap.id).not.toBe(prev.id)
    expect(snap.tables).toEqual(prev.tables)
    const key = 'public.enum_project_loans_submitter_role'
    expect(snap.enums[key]!.values).toEqual([...LOAN_SUBMITTER_ROLES])
    expect({ ...snap.enums, [key]: null }).toEqual({ ...prev.enums, [key]: null })
  })

  /** The bodies the live functions were created from (pg_get_functiondef returns the body text verbatim). */
  const between = (file: string, fn: string) => {
    const s = src(`src/migrations/${file}.ts`)
    const all = [...s.matchAll(new RegExp(`CREATE OR REPLACE FUNCTION ${fn}\\([\\s\\S]*?\\$fn\\$;`, 'g'))].map((m) => m[0])
    return all.at(-1)!
  }
  const bodies: Record<string, string> = {
    pk_project_loans_guard: withPrelude(LOANS_GUARD_NEW),
    pk_project_loan_instruction_check: between('20261026_100200_d2610_owner_loan_guard', 'pk_project_loan_instruction_check'),
    pk_project_loan_repayments_guard: between('20261024_400300_d2410_loan_guard', 'pk_project_loan_repayments_guard'),
    pk_icl_guard: between('20261015_100200_d1310_fundcheck_guard', 'pk_icl_guard'),
    pk_icl_transfer_guard: between('20261015_100200_d1310_fundcheck_guard', 'pk_icl_transfer_guard'),
  }

  it.each([...new Set(LOAN_DIRECT_PATCHES.map(([f]) => f))])('%s: every fragment found once; up is idempotent; down restores the text', (fn) => {
    const before = bodies[fn]!
    const after = patchLoanDirect(fn, before, 'up')
    expect(after).not.toBe(before)
    expect(patchLoanDirect(fn, after, 'up')).toBe(after)
    expect(patchLoanDirect(fn, after, 'down')).toBe(before)
    expect(patchLoanDirect(fn, before, 'down')).toBe(before)
    expect(() => patchLoanDirect(fn, 'something else', 'up')).toThrow(/not found exactly once/)
  })

  it('the DB keeps the rules that stay: Finance executes, content frozen, the former approval path', () => {
    const g = patchLoanDirect('pk_project_loans_guard', bodies.pk_project_loans_guard!, 'up')
    expect(g).toContain(`WHEN 'draft' THEN ARRAY['pending_approval', 'approved', 'cancelled']`)
    expect(g).toContain('approved only after the Owner (level 2) approval')
    expect(g).toContain('the loan transfer is executed by Finance of the PT')
    const t = patchLoanDirect('pk_icl_transfer_guard', bodies.pk_icl_transfer_guard!, 'up')
    expect(t).not.toContain('(G1')
    expect(t).toContain('the disbursement is executed by Finance of the lender PT')
  })
})
