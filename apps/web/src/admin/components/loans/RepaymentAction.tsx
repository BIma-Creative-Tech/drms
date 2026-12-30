'use client'
import { useRouter } from 'next/navigation'
import React, { useId, useRef, useState } from 'react'

import { formatRupiah } from '@/lib/money'

import { DateInput } from '../DateInput'
import { useDocSummary } from '../feedback/DocContext'
import { confirmAction, confirmLabel, confirmTitle, failureTitle, showResult, successTitle } from '../feedback/feedback'
import { RupiahInput, useRupiah } from '../RupiahInput'
import { fieldErrors, newIdemKey, sendJson } from '../kas/client'

/**
 * ADR 0022 §7: "Catat pengembalian" — button + native modal <dialog> (focus trap, Esc closes) with nominal (Rupiah,
 * ≤ sisa pinjaman), tanggal (default today, between the loan date and today) and an optional note. POST
 * /api/v1/project-loans/:id/repayments with one Idempotency-Key per opened dialog / content version. No Direktur
 * approval (Q-L7); the server re-checks role (borrower PM / Finance / Admin), status and amount. Styles: KAS_STYLE.
 * DRMS 24/10 #12 (`request`): a cash-backed loan — "Ajukan pengembalian": nominal ≤ the part not yet requested,
 * RENCANA tanggal (≥ loan date, may be in the future); ADR 0034: straight to Antrian Transfer Finance, no approval.
 * DRMS 24/10: "Yakin ingin catat / ajukan pengembalian …?" (nominal, tanggal, sisa) on top of the dialog, result popup
 * after.
 */
export function RepaymentAction({ loanId, outstanding, loanDate, today, request = false }: { loanId: number; outstanding: number; loanDate: string; today: string; request?: boolean }) {
  const router = useRouter()
  const ref = useRef<HTMLDialogElement>(null)
  const key = useRef<string | undefined>(undefined)
  const uid = useId()
  const amount = useRupiah(null)
  const [date, setDate] = useState(today)
  const [note, setNote] = useState('')
  const [errs, setErrs] = useState<Record<string, string>>({})
  const [error, setError] = useState<string | null>(null)
  const [busy, setBusy] = useState(false)
  const doc = useDocSummary()
  const touch = () => {
    key.current = newIdemKey()
  }
  const open = () => {
    setError(null)
    setErrs({})
    touch()
    ref.current?.showModal()
  }
  const close = () => {
    if (!busy) ref.current?.close()
  }
  const submit = async () => {
    const e: Record<string, string> = {}
    amount.touch()
    const v = amount.parsed.value ?? 0
    if (amount.parsed.error) e.amount = amount.parsed.error
    else if (!(v > 0)) e.amount = 'Nominal pengembalian wajib diisi (> 0).'
    else if (v > outstanding) e.amount = request ? `Nominal melebihi sisa pinjaman yang belum diajukan (${formatRupiah(outstanding)}).` : `Nominal melebihi sisa pinjaman (${formatRupiah(outstanding)}).`
    if (!date) e.repayDate = request ? 'Rencana tanggal pengembalian wajib diisi.' : 'Tanggal pengembalian wajib diisi.'
    else if (date < loanDate) e.repayDate = request ? 'Rencana tanggal pengembalian tidak boleh sebelum tanggal pinjaman.' : 'Tanggal pengembalian tidak boleh sebelum tanggal pinjaman.'
    else if (!request && date > today) e.repayDate = 'Tanggal pengembalian tidak boleh di masa depan.'
    setErrs(e)
    setError(null)
    if (Object.keys(e).length > 0) return
    const action = request ? 'Ajukan pengembalian' : 'Catat pengembalian'
    const yes = await confirmAction({
      title: confirmTitle(action, doc.object),
      summary: [
        ...(doc.summary ?? []),
        ['Nominal pengembalian', formatRupiah(v)],
        [request ? 'Rencana tanggal' : 'Tanggal', date],
        [request ? 'Sisa yang belum diajukan setelah ini' : 'Sisa setelah ini', formatRupiah(outstanding - v)],
        ['Catatan', note.trim() || null],
      ],
      description: request ? 'Tanpa persetujuan: langsung masuk Antrian Transfer Finance.' : undefined,
      confirmLabel: confirmLabel(action),
    })
    if (!yes) return
    setBusy(true)
    try {
      const r = await sendJson('POST', `/api/v1/project-loans/${loanId}/repayments`, { amount: v, repayDate: date, note: note.trim() || null }, key.current)
      if (!r.ok) {
        setError(r.error)
        setErrs(fieldErrors(r.data))
        showResult({ ok: false, title: failureTitle(action), message: r.error })
        return
      }
      ref.current?.close()
      showResult({
        ok: true,
        title: successTitle(action, doc.object),
        message: request ? `Pengembalian ${formatRupiah(v)} diajukan dan diteruskan ke Finance (Antrian Transfer).` : `Pengembalian ${formatRupiah(v)} tercatat; Direktur, Owner dan PM pemberi diberi tahu.`,
      })
      router.refresh()
    } catch {
      const msg = 'Gagal menghubungi server. Coba lagi — permintaan yang sama tidak akan tercatat dua kali.'
      setError(msg)
      showResult({ ok: false, title: failureTitle(action), message: msg })
    } finally {
      setBusy(false)
    }
  }
  return (
    <>
      <button type="button" className="pk-kbtn primary" onClick={open} data-pk-action="loan-repay">
        {request ? 'Ajukan pengembalian' : 'Catat pengembalian'}
      </button>
      <dialog ref={ref} className="pk-dlg" aria-labelledby={`${uid}-t`} onCancel={(e) => busy && e.preventDefault()}>
        <div role="form" aria-labelledby={`${uid}-t`}>
          <h2 id={`${uid}-t`}>{request ? 'Ajukan pengembalian' : 'Catat pengembalian'}</h2>
          <div className="desc">
            {request
              ? `Maksimal ${formatRupiah(outstanding)} (sisa pinjaman yang belum diajukan). Tanpa persetujuan; langsung ditransfer Finance lewat Antrian Transfer (kas keluar dari pusat biaya peminjam, kas masuk ke pemberi).`
              : `Sisa pinjaman ${formatRupiah(outstanding)}. Tanpa persetujuan; Direktur, Owner dan PM pemberi diberi tahu. Salah catat dibatalkan (void) dengan alasan.`}
          </div>
          <div className="pk-fld">
            <label htmlFor={`${uid}-a`}>
              Nominal
              <span className="req" aria-hidden>
                *
              </span>
            </label>
            <RupiahInput
              id={`${uid}-a`}
              field={{
                ...amount,
                onChange: (x: string) => {
                  amount.onChange(x)
                  touch()
                },
              }}
              invalid={!!errs.amount}
              describedBy={`${uid}-ae`}
              testId="repay-amount"
            />
            {amount.error || errs.amount ? (
              <p id={`${uid}-ae`} className="err">
                {amount.error ?? errs.amount}
              </p>
            ) : null}
          </div>
          <div className="pk-fld">
            <label htmlFor={`${uid}-d`}>
              {request ? 'Rencana tanggal pengembalian' : 'Tanggal pengembalian'}
              <span className="req" aria-hidden>
                *
              </span>
            </label>
            <DateInput
              id={`${uid}-d`}
              value={date}
              min={loanDate}
              max={request ? undefined : today}
              onChange={(e) => {
                setDate(e.target.value)
                touch()
              }}
              aria-invalid={errs.repayDate ? true : undefined}
              data-pk-field="repayDate"
            />
            {errs.repayDate ? <p className="err">{errs.repayDate}</p> : null}
          </div>
          <div className="pk-fld">
            <label htmlFor={`${uid}-n`}>Catatan</label>
            <textarea
              id={`${uid}-n`}
              value={note}
              maxLength={500}
              onChange={(e) => {
                setNote(e.target.value)
                touch()
              }}
              data-pk-field="repayNote"
            />
          </div>
          {error ? (
            <p className="err" role="alert">
              {error}
            </p>
          ) : null}
          <div className="foot">
            <button type="button" className="pk-kbtn" onClick={close} disabled={busy}>
              Batal
            </button>
            <button type="button" className="pk-kbtn primary" onClick={() => void submit()} disabled={busy} data-pk-confirm="loan-repay">
              {busy ? 'Menyimpan…' : request ? 'Ajukan pengembalian' : 'Simpan pengembalian'}
            </button>
          </div>
        </div>
      </dialog>
    </>
  )
}

export default RepaymentAction
