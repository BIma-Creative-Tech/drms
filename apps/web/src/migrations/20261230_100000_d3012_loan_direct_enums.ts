import { type MigrateDownArgs, type MigrateUpArgs, sql } from '@payloadcms/db-postgres'

/**
 * ADR 0034 (user 2026-12-30) "Pinjaman antar proyek tanpa persetujuan" — ENUM ONLY, ADDITIVE (pattern of
 * 20261026_100000_d2610_owner_loan_enums): `enum_project_loans_submitter_role` += 'admin' — a loan filed (or instructed)
 * by an Admin (`pk-admin`) of the PT. Its own migration (= its own transaction): Postgres refuses to USE a new enum value
 * in the transaction that added it. Snapshot in the .json.
 */
export async function up({ db }: MigrateUpArgs): Promise<void> {
  await db.execute(sql`
  ALTER TYPE "public"."enum_project_loans_submitter_role" ADD VALUE IF NOT EXISTS 'admin' AFTER 'owner';`)
}

export async function down({}: MigrateDownArgs): Promise<void> {
  // Postgres cannot drop an enum value — no-op like 20261026_100000_d2610_owner_loan_enums (harmless when unused).
}
