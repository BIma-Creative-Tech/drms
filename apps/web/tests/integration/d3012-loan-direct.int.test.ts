import { randomUUID } from 'node:crypto'

import { afterAll, beforeAll, beforeEach, describe, expect, it } from 'vitest'

import { addDays } from '@/domain/expense/types'
import { resetRateLimits } from '@/lib/rate-limit'

import { auditRows, getTestPayload, installLocalJwks, sqlAs, sqlError } from './helpers'
import { api, makeFlowUser, makeWorld, sysCreate, type FlowUser } from './flow-world'

/**
 * ADR 0034 (user 2026-12-30) "Pinjaman antar proyek dan pengembaliannya tanpa persetujuan", through the real API + DB
 * guards, in a fresh fictional PT R with the fund check ON (accounts A Rp 1 jt, B Rp 10 jt; projects R-A, R-B):
 *  1. Admin (pk-admin) files, not Admin Staff / Direktur; a loan beyond the lender's dana bebas is refused at submit;
 *  2. a submitted loan reserves the lender's dana bebas and is cancelled with a reason before the transfer;
 *  3. the transfer re-checks the lender; Finance executes his own order;
 *  4. Finance cancels a transferred loan: KK / KM reversed, only while the borrower account still holds the money and
 *     without a repayment order; Admin files a repayment;
 *  5. DB guard: a raw draft → approved by somebody else / with a level is refused.
 */
const L = '/api/v1/project-loans'
const JT = 1_000_000
const key = () => ({ 'Idempotency-Key': randomUUID() })

let R = 0
let accA = 0
let accB = 0
let pA = 0
let pB = 0
let today = ''
let admin: FlowUser
let adminStaff: FlowUser
let pmUser: FlowUser
let finance: FlowUser
let direktur: FlowUser
let owner: FlowUser

async function ok(r: Promise<{ status: number; body: any }>, status = 200) { // eslint-disable-line @typescript-eslint/no-explicit-any
  const x = await r
  expect(x.status, JSON.stringify(x.body)).toBe(status)
  return x.body
}
const act = (u: FlowUser, id: number, action: string, body: Record<string, unknown> = {}) => api('POST', `${L}/${id}/${action}`, u, body, key())
const file = (u: FlowUser, amount: number, over: Record<string, unknown> = {}) =>
  api('POST', L, u, { borrowerProjectId: pA, lenderProjectId: pB, amount, reason: 'Termin klien belum cair', dueDate: addDays(today, 30), submit: true, ...over }, key())
const free = async (acc: number) => Number((await sqlAs('app', 'SELECT (pk_pb_balance($1) - pk_pb_commitments($1))::bigint AS a', [acc])).rows[0].a)
const notified = async (id: number, event: string) =>
  (await sqlAs('app', "SELECT user_id::int AS u FROM notifications WHERE event = $1 AND doc_type = 'project_loan' AND doc_id = $2 ORDER BY user_id", [event, String(id)])).rows.map((r) => r.u as number)

beforeAll(async () => {
  await installLocalJwks()
  await makeWorld('PJT')
  const pl = await getTestPayload()
  today = (await sqlAs('app', "SELECT to_char(now() AT TIME ZONE 'Asia/Makassar', 'YYYY-MM-DD') AS d")).rows[0].d
  R = await sysCreate('companies', { name: 'PT Contoh Pinjaman Langsung', shortCode: `PJT${Date.now() % 1000}`, timezone: 'Asia/Makassar' })
  const bank = (await pl.find({ collection: 'banks', where: { code: { equals: 'MANDIRI' } }, limit: 1, depth: 0, overrideAccess: true /* SYSTEM-READ: fixture */ })).docs[0]!.id as number
  const account = (name: string, opening: number, no: string) => sysCreate('cash-accounts', { company: R, name, kind: 'bank', bank, accountNo: `${no}${Date.now() % 1e9}`, accountHolder: 'PT Contoh Pinjaman Langsung', openingBalance: opening, openingBalanceDate: '2020-01-01' })
  accA = await account('Kas Langsung A', 1 * JT, '91')
  accB = await account('Kas Langsung B', 10 * JT, '92')
  admin = await makeFlowUser(['pk-admin'], 'pjt-admin', null, { company: R })
  adminStaff = await makeFlowUser(['pk-admin-staff'], 'pjt-admin-staff', null, { company: R })
  finance = await makeFlowUser(['pk-finance'], 'pjt-finance', null, { company: R })
  direktur = await makeFlowUser(['pk-owner'], 'pjt-direktur', null, { company: R })
  owner = await makeFlowUser(['pk-principal'], 'pjt-owner', null, { company: R })
  pmUser = await makeFlowUser(['pk-pm'], 'pjt-pm', null, { company: R })
  const pm = pmUser.id
  pA = await sysCreate('projects', { company: R, code: 'PJT-A', name: 'PJT Proyek A', pm, budget: 0, status: 'berjalan', cashAccount: accA })
  pB = await sysCreate('projects', { company: R, code: 'PJT-B', name: 'PJT Proyek B', pm, budget: 0, status: 'berjalan', cashAccount: accB })
  await sqlAs('owner', 'UPDATE companies SET fund_check_enabled = true WHERE id = $1', [R])
}, 600_000)

beforeEach(() => resetRateLimits())

afterAll(async () => {
  const pl = await getTestPayload()
  if (R) {
    await sqlAs('owner', 'UPDATE companies SET fund_check_enabled = false WHERE id = $1', [R])
    await pl.update({ collection: 'companies', id: R, data: { active: false, changeReason: 'uji pinjaman langsung selesai' } as never, overrideAccess: true /* SYSTEM-WRITE: restore the single-company default */ })
  }
  await pl.destroy()
})

describe('ADR 0034: inter-project loan and repayment without approval', () => {
  let loan = 0

  it('1. Admin files (Admin Staff / Direktur / Owner do not); beyond the lender\'s dana bebas → 409, audited', async () => {
    for (const u of [adminStaff, direktur, owner]) expect((await file(u, 1 * JT)).status, u.email).toBe(403)
    const over = await file(admin, 11 * JT)
    expect(over.status, JSON.stringify(over.body)).toBe(409)
    expect(over.body.code).toBe('FUND_INSUFFICIENT')
    expect(JSON.stringify(over.body)).toContain('tersedia Rp')
    const byPm = await file(pmUser, 11 * JT)
    expect(byPm.body.code).toBe('FUND_INSUFFICIENT')
    expect(JSON.stringify(byPm.body)).not.toContain('tersedia') // the PM does not learn the balance
    const unmapped = await sysCreate('projects', { company: R, code: 'PJT-N', name: 'PJT Tanpa Akun', pm: pmUser.id, budget: 0, status: 'berjalan', cashAccount: null })
    const noAccount = await file(finance, 1 * JT, { borrowerProjectId: unmapped })
    expect(noAccount.status, JSON.stringify(noAccount.body)).toBe(409)
    expect(JSON.stringify(noAccount.body)).toContain('belum punya pusat biaya')
    await ok(file(finance, 1 * JT, { borrowerProjectId: unmapped, kind: 'barang' }), 201) // goods: a claim, no cash
    expect((await sqlAs('app', "SELECT count(*)::int AS n FROM project_loans WHERE company_id = $1 AND status <> 'draft' AND kind = 'dana'", [R])).rows[0].n).toBe(0)
  })

  it('2. submitted = transfer order: Finance told, Direktur + Owner informed, dana bebas reserved; cancelled with a reason before the transfer', async () => {
    const b = await ok(file(admin, 6 * JT), 201)
    expect(b).toMatchObject({ status: 'approved', statusLabel: 'Menunggu transfer Finance', submitterRole: 'admin', originLabel: 'Diajukan Admin', awaitingDisbursement: true, allowedActions: ['cancel'] })
    expect(await notified(b.id, 'project_loan.disburse_pending')).toEqual([finance.id])
    expect(await notified(b.id, 'project_loan.filed')).toEqual(expect.arrayContaining([direktur.id, owner.id]))
    expect(await free(accB)).toBe(4 * JT)
    expect((await file(finance, 5 * JT)).status).toBe(409) // what is left is not enough for a second one
    expect((await act(admin, b.id, 'execute')).status).toBe(403) // only Finance transfers
    expect((await act(finance, b.id, 'cancel', {})).status).toBe(400)
    const c = await ok(act(finance, b.id, 'cancel', { reason: 'Dana dipakai proyek B' }))
    expect(c).toMatchObject({ status: 'cancelled', cancelReason: 'Dana dipakai proyek B' })
    expect(await notified(b.id, 'project_loan.cancelled')).toContain(admin.id)
    expect(await free(accB)).toBe(10 * JT)
  })

  it('3. Finance files and transfers his own order; the lender is re-checked at the transfer', async () => {
    loan = (await ok(file(finance, 6 * JT), 201)).id
    await sqlAs('owner', 'ALTER TABLE cash_accounts DISABLE TRIGGER cash_accounts_opening_lock')
    try {
      await sqlAs('owner', 'UPDATE cash_accounts SET opening_balance = opening_balance - $2 WHERE id = $1', [accB, 5 * JT])
      const x = await act(finance, loan, 'execute')
      expect(x.status, JSON.stringify(x.body)).toBe(409)
      expect(x.body.code).toBe('FUND_INSUFFICIENT')
      await sqlAs('owner', 'UPDATE cash_accounts SET opening_balance = opening_balance + $2 WHERE id = $1', [accB, 5 * JT])
    } finally {
      await sqlAs('owner', 'ALTER TABLE cash_accounts ENABLE TRIGGER cash_accounts_opening_lock')
    }
    const d = await ok(act(finance, loan, 'execute'))
    expect(d).toMatchObject({ status: 'approved', awaitingDisbursement: false, disbursedBy: { id: finance.id } })
    expect((await auditRows('project_loan', loan)).find((r) => r.action === 'disburse')?.new_value).toMatchObject({ v: { selfExecuted: true } })
    expect([await free(accA), await free(accB)]).toEqual([7 * JT, 4 * JT])
  })

  it('4. a transferred loan: Admin files the repayment; Finance cancels (KK / KM reversed) once no order is open and the money is still there', async () => {
    const r = await ok(act(admin, loan, 'repayments', { amount: 2 * JT }), 201)
    const rid = r.repayments[0].id as number
    expect(r.repayments[0]).toMatchObject({ status: 'approved', statusLabel: 'Menunggu transfer Finance', allowedActions: ['cancel'] })
    expect((await act(finance, loan, 'cancel', { reason: 'salah proyek' })).status).toBe(409) // an open repayment order
    await ok(act(admin, loan, `repayments/${rid}/cancel`, { reason: 'Salah nominal' }))
    for (const u of [admin, direktur, owner]) expect((await act(u, loan, 'cancel', { reason: 'salah proyek' })).status, u.email).toBe(403)
    // the borrower spent it: a loan of A to B leaves less than the 6 jt on A
    const other = (await ok(file(finance, 3 * JT, { borrowerProjectId: pB, lenderProjectId: pA }), 201)).id as number
    const spent = await act(finance, loan, 'cancel', { reason: 'salah proyek' })
    expect(spent.status, JSON.stringify(spent.body)).toBe(409)
    expect(spent.body.code).toBe('FUND_INSUFFICIENT')
    await ok(act(finance, other, 'cancel', { reason: 'uji selesai' }))
    const c = await ok(act(finance, loan, 'cancel', { reason: 'salah proyek' }))
    expect(c).toMatchObject({ status: 'cancelled', cancelReason: 'salah proyek', outstanding: 0 })
    expect([await free(accA), await free(accB)]).toEqual([1 * JT, 10 * JT])
    const legs = (await sqlAs('app', "SELECT status::text AS s FROM cash_entries WHERE project_loan_id = $1 AND source_type::text = 'project_loan'", [loan])).rows.map((x) => x.s)
    expect(legs).toEqual(['void', 'void'])
    expect((await act(finance, loan, 'execute')).status).toBe(409)
  })

  it('5. DB: a loan approved at submit is numbered, level 0 and decided by its creator', async () => {
    const d = await ok(file(finance, 1 * JT, { submit: false }), 201)
    const set = (by: number, docNo: string | null) => sqlError('app', "UPDATE project_loans SET status = 'approved', doc_no = $2, submitted_at = now(), decided_at = now(), decided_by_id = $3 WHERE id = $1", [d.id, docNo, by])
    expect((await set(owner.id, 'PJ/UJI/RAW/3012'))?.message).toContain('decided by its creator')
    expect((await set(finance.id, null))?.message).toContain('decided by its creator')
  })
})
