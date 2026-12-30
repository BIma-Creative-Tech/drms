import { type MigrateDownArgs, type MigrateUpArgs, sql } from '@payloadcms/db-postgres'

/**
 * ADR 0034 (user 2026-12-30) "Pinjaman antar proyek dan pengembaliannya tanpa persetujuan" — DB guards, hand-written, run
 * as <prefix>_owner after 20261230_100000_d3012_loan_direct_enums. Defence in depth behind domain/loans/{rules,service,
 * owner-instruct}.ts and domain/intercompany/{loan-rules,loans}.ts. ADDITIVE: every path of the previous image (and the
 * decision of a row still waiting) stays allowed; no row is changed.
 *
 * 1. `pk_project_loans_guard`: a loan may be filed by an Admin of the PT; draft → approved at submit (numbered, level 0,
 *    decided by its creator), where the cash accounts / cash_backed / same_pm are frozen; an instructed loan (linked to
 *    an expense request) of the final decider, Finance or Admin goes through `pk_project_loan_instruction_check`.
 * 2. `pk_project_loan_instruction_check`: Finance / Admin of the PT may instruct as well (`submitter_role` finance / admin).
 * 3. `pk_project_loan_repayments_guard`: a repayment of a cash-backed loan may be inserted `approved` (= a transfer order:
 *    level 0, planned date, decided by its submitter, who is the borrower project's PM, Finance or Admin of the PT).
 * 4. `pk_icl_guard`: an inter-PT loan is instructed by the Owner or Finance, holding one of the roles in each of both PTs.
 * 5. `pk_icl_transfer_guard`: the instruction's creator may execute its disbursement (still only Finance of the lender).
 *
 * The functions are patched from their CURRENT definition (`pg_get_functiondef`, exact text replacement, refused when the
 * text is not found — like 20261024_500000), so earlier amendments (renumber prelude, site filter) are kept.
 * Down: puts the texts back; refused once a loan was filed by an Admin (restore the pre-deploy dump instead).
 */
const NAME = '20261230_100100_d3012_loan_direct_guard'

/** [function, previous text, new text] — exact fragments of the current bodies. */
export const LOAN_DIRECT_PATCHES: ReadonlyArray<readonly [string, string, string]> = [
  // ---- 1. pk_project_loans_guard
  [
    'pk_project_loans_guard',
    `IF NEW.submitter_role::text = 'owner' THEN`,
    `IF NEW.submitter_role::text = 'owner' OR NEW.expense_request_id IS NOT NULL THEN`,
  ],
  [
    'pk_project_loans_guard',
    `OR (NEW.submitter_role::text = 'finance' AND NOT pk_icl_has_role(NEW.created_by_id, NEW.company_id, 'pk-finance'))`,
    `OR (NEW.submitter_role::text = 'finance' AND NOT pk_icl_has_role(NEW.created_by_id, NEW.company_id, 'pk-finance'))
           OR (NEW.submitter_role::text = 'admin' AND NOT pk_icl_has_role(NEW.created_by_id, NEW.company_id, 'pk-admin'))`,
  ],
  ['pk_project_loans_guard', `PM or by Finance of the PT (submitter_role %)`, `PM, by Finance or by Admin of the PT (submitter_role %)`],
  ['pk_project_loans_guard', `WHEN 'draft' THEN ARRAY['pending_approval', 'cancelled']`, `WHEN 'draft' THEN ARRAY['pending_approval', 'approved', 'cancelled']`],
  [
    'pk_project_loans_guard',
    `      -- ADR 0031: the Pusat Biaya accounts and cash_backed of a manual loan are frozen at the (final) approval
`,
    `      -- ADR 0034: no approval — a loan is approved at submit by its own creator (numbered, level 0)
      IF OLD.status = 'draft' AND NEW.status = 'approved'
         AND (NEW.origin::text <> 'manual' OR NEW.doc_no IS NULL OR coalesce(NEW.approval_level, 0) <> 0 OR NEW.submitted_at IS NULL OR NEW.decided_at IS NULL
              OR NEW.decided_by_id IS DISTINCT FROM NEW.created_by_id OR NEW.disbursed_at IS NOT NULL OR NEW.g1_exception IS NOT NULL) THEN
        RAISE EXCEPTION 'project_loans %: a loan approved at submit is numbered, level 0 and decided by its creator', NEW.id USING ERRCODE = '42501';
      END IF;
      -- ADR 0031: the Pusat Biaya accounts and cash_backed of a manual loan are frozen at the submit / (final) approval
`,
  ],
  [
    'pk_project_loans_guard',
    `AND NOT (OLD.status = 'pending_approval' AND NEW.status = 'approved') THEN`,
    `AND NOT (OLD.status IN ('draft', 'pending_approval') AND NEW.status = 'approved') THEN`,
  ],
  [
    'pk_project_loans_guard',
    `AND NOT (OLD.status = 'draft' AND NEW.status = 'pending_approval') THEN`,
    `AND NOT (OLD.status = 'draft' AND NEW.status IN ('pending_approval', 'approved')) THEN`,
  ],
  // ---- 2. pk_project_loan_instruction_check
  [
    'pk_project_loan_instruction_check',
    `      last := coalesce((SELECT max(`,
    `      IF coalesce(l.submitter_role::text, '') NOT IN ('owner', 'finance', 'admin') THEN
        RAISE EXCEPTION 'project_loans: an instructed loan comes from the final decider, Finance or Admin' USING ERRCODE = '42501';
      END IF;
      last := coalesce((SELECT max(`,
  ],
  [
    'pk_project_loan_instruction_check',
    `OR pk_icl_has_role(uid, l.company_id, 'pk-owner'), false) THEN`,
    `OR pk_icl_has_role(uid, l.company_id, 'pk-owner')
        OR (l.submitter_role::text = 'finance' AND pk_icl_has_role(uid, l.company_id, 'pk-finance'))
        OR (l.submitter_role::text = 'admin' AND pk_icl_has_role(uid, l.company_id, 'pk-admin')), false) THEN`,
  ],
  ['pk_project_loan_instruction_check', `only the final decider of request % instructs its loan`, `only the final decider of request %, Finance or Admin instructs its loan`],
  // ---- 3. pk_project_loan_repayments_guard
  [
    'pk_project_loan_repayments_guard',
    `          IF st <> 'pending_approval' OR coalesce(NEW.approval_level, 0) <> 1`,
    `          IF st = 'approved' THEN
            -- ADR 0034: no approval — the repayment is a transfer order at once, filed by the borrower PM, Finance or Admin
            IF coalesce(NEW.approval_level, 0) <> 0 OR NEW.planned_date IS NULL OR l.disbursed_at IS NULL OR NEW.executed_at IS NOT NULL
               OR NEW.decided_at IS NULL OR NEW.decided_by_id IS DISTINCT FROM NEW.recorded_by_id
               OR NOT (pk_icl_has_role(NEW.recorded_by_id, l.company_id, 'pk-finance') OR pk_icl_has_role(NEW.recorded_by_id, l.company_id, 'pk-admin')
                       OR (pk_icl_has_role(NEW.recorded_by_id, l.company_id, 'pk-pm')
                           AND EXISTS (SELECT 1 FROM project_loans y JOIN projects p ON p.id = y.borrower_project_id WHERE y.id = NEW.loan_id AND p.pm_id = NEW.recorded_by_id))) THEN
              RAISE EXCEPTION 'project_loan_repayments: a repayment order is filed by the borrower PM, Finance or Admin after the loan transfer (level 0, planned date)' USING ERRCODE = '42501';
            END IF;
          ELSIF st <> 'pending_approval' OR coalesce(NEW.approval_level, 0) <> 1`,
  ],
  // ---- 4. pk_icl_guard
  [
    'pk_icl_guard',
    `IF NOT (pk_icl_has_role(NEW.created_by_id, NEW.lender_company_id, 'pk-principal') AND pk_icl_has_role(NEW.created_by_id, NEW.borrower_company_id, 'pk-principal')) THEN`,
    `IF NOT ((pk_icl_has_role(NEW.created_by_id, NEW.lender_company_id, 'pk-principal') OR pk_icl_has_role(NEW.created_by_id, NEW.lender_company_id, 'pk-finance'))
            AND (pk_icl_has_role(NEW.created_by_id, NEW.borrower_company_id, 'pk-principal') OR pk_icl_has_role(NEW.created_by_id, NEW.borrower_company_id, 'pk-finance'))) THEN`,
  ],
  ['pk_icl_guard', `only the Owner (pk-principal in both PTs) instructs a loan (ADR 0029 §3.4)`, `only the Owner or Finance (in both PTs) instructs a loan (ADR 0029 §3.4, ADR 0034)`],
  // ---- 5. pk_icl_transfer_guard
  [
    'pk_icl_transfer_guard',
    `        IF NEW.executed_by_id = l.created_by_id THEN
          RAISE EXCEPTION 'intercompany_loan_transfers: the instruction creator cannot execute the disbursement (G1, loan %)', l.id USING ERRCODE = '42501';
        END IF;
`,
    `        -- ADR 0034: the instruction creator may execute the disbursement (as Finance of the lender PT)
`,
  ],
]

const count = (s: string, part: string): number => s.split(part).length - 1

/**
 * Applies the patches of one direction to a definition (pure, unit-tested): the present text → the other one, exactly
 * once each; a patch already applied is skipped (idempotent); anything else → error (the body changed unexpectedly).
 */
export function patchLoanDirect(fn: string, def: string, direction: 'up' | 'down'): string {
  let out = def
  for (const [name, prev, next] of LOAN_DIRECT_PATCHES) {
    if (name !== fn) continue
    const [from, to] = direction === 'up' ? [prev, next] : [next, prev]
    // a text may contain the other one: `applied` looks at the longer of the two first
    const applied = to.includes(from) ? count(out, to) === 1 : count(out, from) === 0 && count(out, to) === 1
    if (applied) continue
    if (count(out, from) !== 1) throw new Error(`${NAME}: "${from.trim().slice(0, 80)}" not found exactly once in ${fn}`)
    out = out.replace(from, () => to)
  }
  return out
}

type Db = MigrateUpArgs['db']

async function patchFunctions(db: Db, direction: 'up' | 'down'): Promise<void> {
  for (const fn of [...new Set(LOAN_DIRECT_PATCHES.map(([f]) => f))]) {
    const r = (await db.execute(sql`
      SELECT pg_get_functiondef(p.oid) AS def FROM pg_proc p JOIN pg_namespace n ON n.oid = p.pronamespace
       WHERE n.nspname = 'public' AND p.proname = ${fn}`)) as unknown as { rows: Array<{ def: string }> }
    if (r.rows.length !== 1) throw new Error(`${NAME}: function ${fn} not found exactly once (${r.rows.length})`)
    const def = r.rows[0]!.def
    const next = patchLoanDirect(fn, def, direction)
    if (next !== def) await db.execute(sql.raw(next))
  }
}

export async function up({ db }: MigrateUpArgs): Promise<void> {
  await db.execute(sql`
    DO $pk$
    BEGIN
      IF current_user !~ '_owner$' THEN
        RAISE EXCEPTION 'migrations must run as the <prefix>_owner role (current_user=%)', current_user;
      END IF;
    END
    $pk$;`)
  await patchFunctions(db, 'up')
}

export async function down({ db }: MigrateDownArgs): Promise<void> {
  await db.execute(sql`
    DO $pk$
    BEGIN
      IF EXISTS (SELECT 1 FROM project_loans WHERE submitter_role::text = 'admin') THEN
        RAISE EXCEPTION '20261230_100100_d3012_loan_direct_guard down: loans filed by an Admin exist — restore the pre-deploy dump instead';
      END IF;
    END
    $pk$;`)
  await patchFunctions(db, 'down')
}
