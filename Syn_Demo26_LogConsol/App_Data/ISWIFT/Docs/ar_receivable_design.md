# Accounts Receivable Module

## Existing ISWIFT Mapping

| Business entity | ISWIFT source |
| --- | --- |
| Customer | `dmkh` |
| Invoice and AR origin | `cttt20` where `loai_tt = 0` |
| Receipt allocation and payment history | `cttt20` where `loai_tt = 1` |
| Receipt voucher | `m58` |
| Receipt detail | `d58` |
| Payment method | `dmpttt` |

The module intentionally does not create parallel AR tables. Invoice posting already
creates rows in `cttt20`, and receipt posting already creates settlement rows linked
by `id_tt`.

## Business Rules

`remaining_amount = max(original_amount - paid_amount, 0)`

For reporting, `paid_amount` is capped at `original_amount`. Payment history keeps
the actual allocation amount so legacy over-allocation data remains auditable.

Status precedence:

1. `PAID`: remaining amount is zero.
2. `OVERDUE`: remaining amount is positive and due date is before the report date.
3. `PARTIAL`: paid amount is positive and remaining amount is positive.
4. `UNPAID`: no receipt has been allocated.

## Controllers

| Controller | Purpose |
| --- | --- |
| `m58_6` | Create receipt vouchers and allocate payment to one or more invoices |
| `ar_receivable` | AR list with paid, remaining and overdue status |
| `ar_receipt_history` | Receipt allocation history by invoice |
| `ar_dashboard` | AR totals and top 10 customers with outstanding balances |
| `ar_customer_reconciliation` | Customer reconciliation statement with opening balance, movements and closing balance |

## Deployment

1. Run `App_Data/ISWIFT/SQL/ar_receivable_module.sql`.
2. Run `App_Data/ISWIFT/SQL/m58_6_menu_update.sql`.
3. Publish the paired `.xml` and generated `.isf` files together. Generate `.isf`
   files with the ISWIFT design utility after editing source XML.

Menu entries are enabled for both `Web,App`:

| Menu ID | Controller |
| --- | --- |
| `75.15.18` | `m58_6` |
| `98.15.55` | `ar_receivable` |
| `98.15.60` | `ar_receipt_history` |
| `98.15.65` | `ar_dashboard` |
| `75.20.00` | Accounting menu group: AR reconciliation |
| `75.20.05` | `ar_customer_reconciliation` |
