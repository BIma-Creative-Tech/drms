import { randomUUID } from 'node:crypto'

import { sqlAs } from './helpers'

/**
 * Rows as the server wrote them before ADR 0034 (2026-12-30: no approval): the API no longer creates them, but a loan /
 * repayment still waiting at the release is decided on the former path (Direktur level 1 → Owner level 2).
 */
export async function legacySubmit(loanId: number, g1Exception: 'direktur_self' | null = null): Promise<string> {
  const docNo = `PJ/LAMA/${randomUUID().slice(0, 8)}`
  const r = await sqlAs(
    'app',
    `UPDATE project_loans SET status = 'pending_approval', doc_no = $2, submitted_at = now(), approval_cycle = 1, approval_level = 1, outstanding = amount, g1_exception = $3
      WHERE id = $1 AND status = 'draft' RETURNING id`,
    [loanId, docNo, g1Exception],
  )
  if (r.rows.length !== 1) throw new Error(`loan ${loanId} is not a Draft`)
  return docNo
}

/** A repayment request of a transferred cash-backed loan waiting for the Direktur; returns its id. */
export async function legacyRepayment(loanId: number, userId: number, amount: number, date: string): Promise<number> {
  const r = await sqlAs(
    'app',
    `INSERT INTO project_loan_repayments (loan_id, repay_date, planned_date, amount, status, approval_level, submitted_at, recorded_by_id, company_id)
     SELECT l.id, $2, $2, $3, 'pending_approval', 1, now(), $4, l.company_id FROM project_loans l WHERE l.id = $1 RETURNING id::int AS id`,
    [loanId, date, amount, userId],
  )
  return r.rows[0].id as number
}
