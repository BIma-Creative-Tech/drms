import { exactRolesOf, membershipsOf, type Role } from '@/access/roles'

/**
 * ADR 0034 (user 2026-12-30): an inter-PT loan (PJA) is instructed — and its open instruction cancelled — by the Owner
 * (`pk-principal`) or by Finance, STORED roles, holding one of them in BOTH PTs (lender and borrower).
 */
export const IC_INSTRUCT_ROLES: readonly Role[] = ['pk-principal', 'pk-finance']

type WithUser = { user?: unknown }

/** PTs (all memberships) where the caller may be one side of an instruction. */
export function icInstructCompanies(req: WithUser): number[] {
  return membershipsOf(req.user, { all: true })
    .filter((m) => (m.exactRoles ?? m.roles).some((r) => IC_INSTRUCT_ROLES.includes(r)))
    .map((m) => m.company)
}

/** May the caller instruct a loan FOR (borrower) or FROM (lender) this PT: the role here and in at least one other PT. */
export function mayInstructIcLoan(req: WithUser, companyId: number): boolean {
  const pts = icInstructCompanies(req)
  return pts.length > 1 && pts.includes(companyId)
}

/** `/me` capability: the Owner as before; Finance when he holds the role in more than one PT. */
export function icInstructCapability(req: WithUser, companyId?: number): boolean {
  if (companyId !== undefined) return mayInstructIcLoan(req, companyId) || membershipsOf(req.user, { all: true }).some((m) => m.company === companyId && (m.exactRoles ?? m.roles).includes('pk-principal'))
  return exactRolesOf(req.user).includes('pk-principal') || icInstructCompanies(req).length > 1
}
