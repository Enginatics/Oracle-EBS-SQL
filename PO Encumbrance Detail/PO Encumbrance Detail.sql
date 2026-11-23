/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: PO Encumbrance Detail
-- Description: Open encumbrance of requisitions, purchase orders, releases and encumbered blanket agreements by budget account, as in Oracle's Encumbrance Detail Report (POXPOEDR).
-- One row per encumbered distribution. Active Encumbrance is the amount still encumbered, in ledger currency, and is never below zero:
-- requisition: the encumbered amount, less the delivered value for an inventory-sourced line
-- purchase order: the encumbered amount, less what receipts (accrue on receipt) or validated invoices (accrue at period end) reversed within the encumbrance date range
-- blanket agreement: the amount to encumber, less the unencumbered amount
-- A planned purchase order's quantity is reduced by the quantities released against it. The account range compares each segment separately, as Oracle's flexfield range does.
-- Excel Example Output: https://www.enginatics.com/example/po-encumbrance-detail/
-- Library Link: https://www.enginatics.com/reports/po-encumbrance-detail/
-- Run Report: https://demo.enginatics.com/

select /*+ leading(x) use_nl(gcc) */
x.operating_unit,
xxen_util.concatenated_segments(x.budget_account_id) budget_account,
xxen_util.segments_description(x.budget_account_id) budget_account_description,
x.document_type,
x.type,
x.document_number,
x.source,
x.supplier,
x.reserved_date,
x.line,
x.shipment,
x.distribution,
x.item_description,
x.quantity,
x.quantity_cancelled,
x.quantity_billed,
x.quantity_delivered,
x.unit,
x.unit_price,
x.currency,
x.rate,
x.ledger_currency,
case when x.branch='R' then round(x.encumbered_amount,x.precision) else x.encumbered_amount end encumbered_amount,
x.active_encumbrance,
case when x.branch='R' then null when x.active_encumbrance<>0 and x.currency<>x.ledger_currency then round(x.active_encumbrance/x.rate,nvl(x.currency_precision,x.precision)) else x.active_encumbrance end active_encumbrance_doc_curr,
xxen_util.yes(x.accrue_on_receipt_flag) accrue_on_receipt,
xxen_util.concatenated_segments(x.accrual_account_id) accrual_account,
xxen_util.meaning(x.destination_type_code,'DESTINATION TYPE',201) destination_type,
xxen_util.yes(x.cancel_flag) cancelled,
x.nonrecoverable_tax
from
(
select
y.*,
greatest(0,
case y.branch
when 'R' then decode(y.source_type_code,'INVENTORY',round(y.encumbered_amount-round(y.quantity_delivered*y.unit_price,y.precision),y.precision),round(y.encumbered_amount,y.precision))
when 'P' then round(nvl(y.encumbered_amount,0)-nvl(y.reversed_amount,0),y.precision)
when 'B' then round(y.amount_to_encumber,y.precision)-nvl(y.unencumbered_amount,0)
end) active_encumbrance,
case y.branch
when 'R' then decode(y.source_type_code,'INVENTORY',round(y.encumbered_amount-round(y.quantity_delivered*y.unit_price,y.precision),y.precision),round(y.encumbered_amount,y.precision))
when 'B' then round(y.amount_to_encumber,y.precision)-nvl(y.unencumbered_amount,0)
end active_encumbrance_filter
from
(
select
hou.name operating_unit,
gl.currency_code ledger_currency,
fc.precision,
(select fc2.precision from fnd_currencies fc2 where z.currency=fc2.currency_code) currency_precision,
z.*
from
(
select
'R' branch,
'REQUISITION' document_type_code,
prda.org_id,
prda.budget_account_id,
xxen_util.meaning('REQUISITION','DOCUMENT TYPE',201) document_type,
null type,
prha.segment1 document_number,
prha.segment1 order_number,
xxen_util.meaning(prla.source_type_code,'REQUISITION SOURCE TYPE',201) source,
prla.source_type_code,
aps.vendor_name supplier,
prda.gl_encumbered_date reserved_date,
prla.line_num line,
to_number(null) shipment,
prda.distribution_num distribution,
prla.item_description,
prda.req_line_quantity quantity,
to_number(null) quantity_cancelled,
to_number(null) quantity_billed,
prla.quantity_delivered,
prla.unit_meas_lookup_code unit,
prla.unit_price,
prla.currency_code currency,
nvl(prla.rate,1) rate,
greatest(0,prda.encumbered_amount) encumbered_amount,
to_number(null) reversed_amount,
to_number(null) amount_to_encumber,
to_number(null) unencumbered_amount,
null accrue_on_receipt_flag,
to_number(null) accrual_account_id,
prla.destination_type_code,
null cancel_flag,
prda.nonrecoverable_tax
from
po_req_distributions_all prda,
po_requisition_lines_all prla,
po_requisition_headers_all prha,
ap_suppliers aps
where
2=2 and
prda.org_id in (select xroa.id from xxen_report_org_access xroa where xroa.access_type='OU') and
prda.encumbered_flag='Y' and
nvl(prda.prevent_encumbrance_flag,'N')='N' and
prda.gl_encumbered_date is not null and
prda.requisition_line_id=prla.requisition_line_id and
nvl(prla.cancel_flag,'N')='N' and
prla.requisition_header_id=prha.requisition_header_id and
prla.vendor_id=aps.vendor_id(+)
union all
select
'P' branch,
'PO' document_type_code,
pda.org_id,
pda.budget_account_id,
xxen_util.meaning('PO','DOCUMENT TYPE',201) document_type,
xxen_util.meaning(pha.type_lookup_code,'PO TYPE',201) type,
pha.segment1||decode(pra.release_num,null,null,' - '||pra.release_num) document_number,
pha.segment1 order_number,
xxen_util.meaning('VENDOR','PO HEADER',201) source,
null source_type_code,
aps.vendor_name supplier,
pda.gl_encumbered_date reserved_date,
pla.line_num line,
plla.shipment_num shipment,
pda.distribution_num distribution,
pla.item_description,
nvl(pda.quantity_ordered,0)-
case when plla.shipment_type='PLANNED' then
nvl((
select
sum(pda2.quantity_ordered-pda2.quantity_cancelled)
from
po_distributions_all pda2,
po_line_locations_all plla2
where
pda.po_distribution_id=pda2.source_distribution_id and
pda.po_header_id=pda2.po_header_id and
pda.po_line_id=pda2.po_line_id and
pda2.po_release_id is not null and
pda2.line_location_id=plla2.line_location_id and
plla2.shipment_type='SCHEDULED' and
(pda2.encumbered_flag='Y' or nvl(pda2.encumbered_flag,'N')='N' and plla2.cancel_flag='Y' or plla2.closed_code='FINALLY CLOSED') and
pda2.gl_encumbered_date>=nvl(:encumbrance_date_from,pda2.gl_encumbered_date) and
pda2.gl_encumbered_date<=nvl(:encumbrance_date_to,pda2.gl_encumbered_date)
),0)
else 0 end quantity,
nvl(pda.quantity_cancelled,0) quantity_cancelled,
nvl(pda.quantity_billed,0) quantity_billed,
nvl(pda.quantity_delivered,0) quantity_delivered,
pla.unit_meas_lookup_code unit,
plla.price_override unit_price,
pha.currency_code currency,
nvl(pda.rate,1) rate,
pda.encumbered_amount,
case when plla.shipment_type<>'PLANNED' then
case when pda.accrue_on_receipt_flag='Y' then
rcv_accrualutilities_grp.get_encumreversalamt(pda.po_distribution_id,fnd_date.date_to_canonical(:encumbrance_date_from),fnd_date.date_to_canonical(:encumbrance_date_to))
else
psa_ap_bc_pvt.get_po_reversed_encumb_amount(pda.po_distribution_id,:encumbrance_date_from,:encumbrance_date_to)
end
end reversed_amount,
to_number(null) amount_to_encumber,
to_number(null) unencumbered_amount,
pda.accrue_on_receipt_flag,
pda.accrual_account_id,
pda.destination_type_code,
plla.cancel_flag,
nvl(pda.nonrecoverable_tax,0) nonrecoverable_tax
from
po_distributions_all pda,
po_line_locations_all plla,
po_lines_all pla,
po_headers_all pha,
po_releases_all pra,
ap_suppliers aps
where
3=3 and
pda.org_id in (select xroa.id from xxen_report_org_access xroa where xroa.access_type='OU') and
(pda.encumbered_flag='Y' or nvl(pda.encumbered_flag,'N')='N' and plla.cancel_flag='Y') and
nvl(pda.prevent_encumbrance_flag,'N')='N' and
pda.gl_encumbered_date is not null and
pda.line_location_id=plla.line_location_id and
nvl(plla.closed_code,'OPEN')<>'FINALLY CLOSED' and
pda.po_line_id=pla.po_line_id and
nvl(pla.closed_code,'OPEN')<>'FINALLY CLOSED' and
pda.po_header_id=pha.po_header_id and
pda.po_release_id=pra.po_release_id(+) and
pha.vendor_id=aps.vendor_id(+)
union all
select
'B' branch,
'PO' document_type_code,
pda.org_id,
pda.budget_account_id,
xxen_util.meaning('PO','DOCUMENT TYPE',201) document_type,
xxen_util.meaning(pha.type_lookup_code,'PO TYPE',201) type,
pha.segment1 document_number,
pha.segment1 order_number,
xxen_util.meaning('VENDOR','PO HEADER',201) source,
null source_type_code,
aps.vendor_name supplier,
pda.gl_encumbered_date reserved_date,
to_number(null) line,
to_number(null) shipment,
pda.distribution_num distribution,
null item_description,
to_number(null) quantity,
to_number(null) quantity_cancelled,
to_number(null) quantity_billed,
to_number(null) quantity_delivered,
null unit,
to_number(null) unit_price,
pha.currency_code currency,
nvl(pda.rate,1) rate,
nvl(pda.encumbered_amount,0) encumbered_amount,
to_number(null) reversed_amount,
nvl(pda.amount_to_encumber,0)*nvl(pda.rate,1) amount_to_encumber,
pda.unencumbered_amount,
null accrue_on_receipt_flag,
to_number(null) accrual_account_id,
null destination_type_code,
null cancel_flag,
to_number(null) nonrecoverable_tax
from
po_distributions_all pda,
po_headers_all pha,
ap_suppliers aps
where
4=4 and
pda.org_id in (select xroa.id from xxen_report_org_access xroa where xroa.access_type='OU') and
pda.distribution_type='AGREEMENT' and
pda.encumbered_flag='Y' and
nvl(pda.prevent_encumbrance_flag,'N')='N' and
pda.gl_encumbered_date is not null and
pda.po_header_id=pha.po_header_id and
pha.encumbrance_required_flag='Y' and
nvl(pha.cancel_flag,'N')='N' and
nvl(pha.closed_code,'OPEN')<>'FINALLY CLOSED' and
pha.vendor_id=aps.vendor_id(+)
) z,
hr_operating_units hou,
gl_ledgers gl,
fnd_currencies fc
where
z.org_id=hou.organization_id and
hou.set_of_books_id=gl.ledger_id and
gl.currency_code=fc.currency_code
) y
) x,
gl_code_combinations gcc
where
1=1 and
&account_from_where
&account_to_where
(x.branch='P' or x.active_encumbrance_filter<>0) and
x.budget_account_id=gcc.code_combination_id
order by
x.operating_unit,
budget_account,
x.branch desc,
x.currency,
x.order_number,
x.line,
x.shipment,
x.distribution
