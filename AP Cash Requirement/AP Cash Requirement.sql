/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: AP Cash Requirement
-- Description: Detail cash requirement report showing all unpaid or partially paid amounts, where the invoice is neither on hold nor cancelled, including invoice currency amount, exchange rate, and currency code
-- Amount is the remaining amount less the discount available on the payment date: the Payment Date parameter or, when that is empty, the current date plus the additional payment days of the template. For supplier sites with Always Take Discount, the first discount is deducted regardless of the date. With a template set to Pay Only When Due, no discount is deducted for supplier sites that have Always Take Discount set to No.
-- When India Localization is installed, the following GST columns are also included: CGST Amount, SGST Amount, IGST Amount, Custom Amount, Unclassified Tax Amount, Taxable Value, HSN SAC Code, CGST Rate, SGST Rate, IGST Rate, GST Supplier Registration No, GST Registration No, GST PAN No, GST TAN No.
-- Excel Example Output: https://www.enginatics.com/example/ap-cash-requirement/
-- Library Link: https://www.enginatics.com/reports/ap-cash-requirement/
-- Run Report: https://demo.enginatics.com/

select
x.*
from
(
select
apsa.due_date,
hp.party_name trading_partner,
aia.invoice_num,
aia.invoice_date,
nvl(apsa.amount_remaining,0)-
case when apt.pay_only_when_due_flag='Y' and assa.always_take_disc_flag='N' or apsa.gross_amount=0 then 0 else
case
when assa.always_take_disc_flag='Y' or apt.payment_date<=apsa.discount_date then nvl(apsa.discount_amount_available,0)
when apt.payment_date<=apsa.second_discount_date then nvl(apsa.second_disc_amt_available,0)
when apt.payment_date<=apsa.third_discount_date then nvl(apsa.third_disc_amt_available,0)
else 0
end*(apsa.amount_remaining/apsa.gross_amount)
end amount,
aia.payment_currency_code payment_currency,
aia.pay_group_lookup_code pay_group,
xxen_util.ap_invoice_status(aia.invoice_id,aia.invoice_amount,aia.payment_status_flag,aia.invoice_type_lookup_code,aia.validation_request_id) invoice_status,
xxen_util.meaning(case when aia.wfapproval_status in('MANUALLY APPROVED','NOT REQUIRED','WFAPPROVED') then 'Y' else 'N' end,'YES_NO',0) approved,
xxen_util.meaning(ap_invoices_utility_pkg.get_payment_status(aia.invoice_id),'INVOICE PAYMENT STATUS',200) payment_status,
aia.description,
nullif(aia.holds_count,0) holds_count,
trunc(apsa.due_date-sysdate) days_to_due,
apsa.future_pay_due_date,
apsa.gross_amount,
apsa.hold_flag,
xxen_util.meaning(apsa.payment_method_lookup_code,'PAYMENT METHOD',200) payment_method,
apsa.payment_priority,
apsa.discount_date,
apsa.second_discount_date,
apsa.third_discount_date,
apsa.discount_amount_available,
apsa.second_disc_amt_available,
apsa.third_disc_amt_available,
apsa.discount_amount_remaining,
apsa.inv_curr_gross_amount,
aia.exchange_rate,
aia.payment_cross_rate,
round((
nvl(apsa.amount_remaining,0)-
case when apt.pay_only_when_due_flag='Y' and assa.always_take_disc_flag='N' or apsa.gross_amount=0 then 0 else
case
when assa.always_take_disc_flag='Y' or apt.payment_date<=apsa.discount_date then nvl(apsa.discount_amount_available,0)
when apt.payment_date<=apsa.second_discount_date then nvl(apsa.second_disc_amt_available,0)
when apt.payment_date<=apsa.third_discount_date then nvl(apsa.third_disc_amt_available,0)
else 0
end*(apsa.amount_remaining/apsa.gross_amount)
end
)*nvl(aia.exchange_rate,1)/nvl(aia.payment_cross_rate,1)/nvl(fc.minimum_accountable_unit,power(10,-fc.precision)))*nvl(fc.minimum_accountable_unit,power(10,-fc.precision)) functional_currency_amount,
aspa.base_currency_code functional_currency_code,
fc.minimum_accountable_unit base_min_unit,
fc.precision functional_precision,
sum(case when aia.invoice_currency_code=aspa.base_currency_code or fc.derive_type in ('EURO','EMU') or aia.exchange_rate is not null then 0 else 1 end) over (partition by aia.invoice_currency_code) num_invoices_no_rate,
aia.invoice_currency_code,
gl.name ledger,
hou.name operating_unit,
aia.invoice_id
&il_tax_columns_inner_amt
&il_tax_columns_inner_rate
&il_tax_columns_inner_tp
from
gl_ledgers gl,
hr_operating_units hou,
ap_system_parameters_all aspa,
ap_payment_schedules_all apsa,
(
select
(select count(*) from ap_holds_all aha where aia.invoice_id=aha.invoice_id and aha.release_lookup_code is null) holds_count,
aia.*
from
ap_invoices_all aia
) aia,
fnd_currencies fc,
hz_parties hp,
ap_suppliers aps,
ap_supplier_sites_all assa,
(
select
nvl(:payment_date,trunc(sysdate)+nvl(decode(apt.payment_date_option,'EXTRADAYS',apt.addl_payment_days),0)) payment_date,
nvl(:pay_through_date,sysdate+apt.addl_pay_thru_days) pay_through_date,
sysdate-apt.addl_pay_from_days pay_from_date,
decode(apt.pay_only_when_due_flag,'Y',to_date('01/01/80','MM/DD/RR'),nvl(:pay_through_date,sysdate+apt.addl_pay_thru_days)) disc_pay_thru_date,
apt.*
from
(select :template_id template_id from dual) x,
ap_payment_templates apt
where
x.template_id=apt.template_id(+)
) apt
&il_from
where
1=1 and
apsa.payment_status_flag in ('N','P') and
aia.payment_status_flag in ('N','P') and
aia.cancelled_date is null and
nvl(apsa.hold_flag,'N')='N' and
nvl(assa.hold_all_payments_flag,'N')='N' and
gl.ledger_id=hou.set_of_books_id and
hou.set_of_books_id=aspa.set_of_books_id and
hou.organization_id=aspa.org_id and
hou.organization_id=apsa.org_id and
apsa.invoice_id=aia.invoice_id and
aia.invoice_currency_code=fc.currency_code and
aia.party_id=hp.party_id and
aia.vendor_id=aps.vendor_id(+) and
aia.vendor_id=assa.vendor_id(+) and
aia.vendor_site_id=assa.vendor_site_id(+)
&il_where
) x
order by
x.operating_unit,
x.invoice_currency_code,
x.due_date,
x.trading_partner,
x.invoice_num
