/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: PO Purchase Requisitions with PO Details
-- Description: Purchase Requisitions Status with PO Details Report.
-- Lists purchase requisition headers, lines and distributions together with the purchase order they were converted into, including requisition and PO approval dates, the Converted To PO indicator and the PO total amount.
-- Set the Show Possible Split Shipments parameter to Yes to additionally list PO shipments that the buyer may have split off a requisition shipment after creating the PO, for example to deliver the remaining quantity on a later promised date. Oracle keeps no requisition reference on such a shipment, so the link is inferred: when a requisition shipment orders less than the requisition lines it was created from, every shipment without a requisition on the same PO line and release is listed against each of these requisition lines, at distribution level against the last distribution, and marked in the Possible Split Shipment column.
-- As the link is inferred, a shipment the buyer added for another reason is listed too, and a shipment on a PO line with several short requisition shipments is listed against each of them, so PO quantities summed across requisition lines can be overstated. Such rows follow the row of the requisition's own shipment and leave the requisition quantities and amounts blank, so these can be summed. PO Quantity Ordered Total, shown on the requisition's own shipment row, adds up all shipments listed against the requisition line, and the requisition's received and delivered quantities exclude the split shipments, as in Oracle.
-- Set the Show Invoice and Payment Details parameter to Yes to additionally return the supplier invoices and payments matched to each purchase order shipment: invoice numbers, invoice date, invoiced amount, invoice amount paid, payment status, payment numbers, payment date and payment method. These columns are omitted by default because they add an Accounts Payable lookup to every row.
-- Set the Show Approval Details parameter to Yes to additionally return, from the requisition's action history, the approval path, the pending approver of a requisition in process or pre-approved, the last approver, and the last action with the person who took it and its date. Incomplete requisitions are listed only when the Requisition Approval Status parameter selects them.
-- Purchasing document security (Setup > Purchasing > Document Types) applies to the listed requisitions, so users see the documents the Requisition Summary form shows them. Profile Blitz Report Disable PO Document Security switches it off. It needs a Blitz Report version of 13-Nov-2026 or later.
-- Excel Example Output: https://www.enginatics.com/example/po-purchase-requisitions-with-po-details/
-- Library Link: https://www.enginatics.com/reports/po-purchase-requisitions-with-po-details/
-- Run Report: https://demo.enginatics.com/

with req as (
select /*+ push_pred(x) */
haouv.name operating_unit,
xxen_util.meaning(prha.type_lookup_code,'REQUISITION TYPE',201) requisition_type,
prha.segment1 requisition_number,
trunc(prha.creation_date) creation_date,
xxen_util.user_name(prha.created_by) created_by_user,
ppx.full_name preparer_name,
prha.description description,
(
select
sum(round(decode(prla5.quantity,null,decode(prla5.cancel_flag,'Y',0,prla5.amount),(prla5.quantity-nvl(prla5.quantity_cancelled,0))*prla5.unit_price),fc.precision))
from
po_requisition_lines_all prla5,
fnd_currencies fc
where
prha.requisition_header_id=prla5.requisition_header_id and
nvl(prla5.modified_by_agent_flag,'N')='N' and
gl.currency_code=fc.currency_code
) req_total_amount,
nvl(xxen_util.meaning(nvl(prha.authorization_status,'INCOMPLETE'),'AUTHORIZATION STATUS',201),prha.authorization_status) req_auth_status,
trunc(prha.approved_date) req_approved_date,
&approval_cte_columns
prha.note_to_authorizer,
prha.agent_return_flag agent_return_flag,
xxen_util.meaning(prha.closed_code,'DOCUMENT STATE',201) req_closure_status,
prla.line_num line_number,
trunc(prla.creation_date) line_creation_date,
xxen_util.user_name(prla.last_updated_by) req_line_last_updated_by,
prla.last_update_date req_line_last_update_date,
xxen_util.meaning(prla.source_type_code,'REQUISITION SOURCE TYPE',201) line_source_type,
xxen_util.meaning(prla.purchase_basis,'PURCHASE BASIS',201) line_type,
xxen_util.meaning(prla.order_type_lookup_code,'ORDER TYPE',201) line_order_type,
msiv.concatenated_segments item,
prla.item_revision item_revision,
(select mck.concatenated_segments from mtl_categories_kfv mck where prla.category_id=mck.category_id) category,
nvl(prla.item_description ,msiv.description) line_description,
xxen_util.meaning(msiv.item_type,'ITEM_TYPE',3) user_item_type,
(select misv.inventory_item_status_code_tl from mtl_item_status_vl misv where msiv.inventory_item_status_code=misv.inventory_item_status_code) item_status,
xxen_util.meaning(msiv.inventory_item_flag,'YES_NO',0) inventory_item_flag,
xxen_util.meaning(msiv.stock_enabled_flag,'YES_NO',0) stock_enabled_flag,
xxen_util.meaning(msiv.inventory_asset_flag,'YES_NO',0) inventory_asset_flag,
xxen_util.concatenated_segments(msiv.expense_account) item_expense_account,
prla.unit_meas_lookup_code uom,
prla.quantity,
prla.quantity_cancelled,
prla.quantity_received,
prla.quantity_delivered,
prla.unit_price unit_price,
nvl(decode(prla.order_type_lookup_code,'RATE', prla.amount,'FIXED PRICE', prla.amount, prla.quantity * prla.unit_price),0) amount,
prla.need_by_date need_by_date,
ppx2.full_name requestor_name,
(select mp.organization_code from mtl_parameters mp where prla.destination_organization_id=mp.organization_id) destination_organization,
nvl(hrl.location_code,(substrb(rtrim(hzl.address1)||'-'||rtrim(hzl.city),1,60))) deliver_to_location,
(select mp.organization_code from mtl_parameters mp where prla.source_organization_id=mp.organization_id) source_organization,
prla.source_subinventory,    
prla.suggested_vendor_name suggested_supplier,
prla.suggested_vendor_location suggested_supplier_site,
prla.suggested_vendor_contact suggested_supplier_contact,
prla.suggested_vendor_product_code supplier_item,
prla.note_to_agent note_to_agent,
xxen_util.meaning(nvl(prla.on_rfq_flag,'N'),'YES/NO',201) on_rfq,
prla2.line_num parent_req_line_number,
xxen_util.yes(prla.cancel_flag) cancelled_flag,
trunc(nvl(prla.cancel_date ,pah.cancelled_date)) cancelled_date,
nvl(prla.cancel_reason,pah.cancelled_note) cancelled_reason,
pah.cancelled_by,
&req_dist_columns
&req_dff_cols
&item_dff_cols
prla.requisition_header_id,
prla.requisition_line_id,
prla.line_location_id,
nvl(y.line_location_id,prla.line_location_id) po_line_location_id,
y.possible_split_shipment,
prha.attribute_category req_hdr_dff_cat,
prha.rowid req_hdr_rowid,
prla.attribute_category req_line_dff_cat,
prla.rowid req_line_rowid,
msiv.attribute_category item_dff_category,
msiv.inventory_item_id,
nvl(prla.destination_organization_id,msiv.organization_id) organization_id,
msiv.rowid item_rowid
from 
po_requisition_headers_all prha,
po_requisition_lines_all prla,
po_requisition_lines_all prla2, 
(
--PO shipments without a requisition on the PO line and release of a requisition shipment ordering less than its requisition lines
select
plla.line_location_id req_line_location_id,
plla2.line_location_id,
decode(plla2.line_location_id,plla.line_location_id,null,'Y') possible_split_shipment
from
po_line_locations_all plla,
po_line_locations_all plla2
where
:show_possible_split_shipments='Y' and
plla.quantity<(
select /*+ push_subq */
sum(decode(prla3.unit_meas_lookup_code,plla.unit_meas_lookup_code,prla3.quantity,inv_convert.inv_um_convert(prla3.item_id,null,prla3.quantity,null,null,prla3.unit_meas_lookup_code,plla.unit_meas_lookup_code)))
from
po_requisition_lines_all prla3
where
plla.line_location_id=prla3.line_location_id
) and
plla.po_line_id=plla2.po_line_id and
nvl(plla.po_release_id,-1)=nvl(plla2.po_release_id,-1) and
(plla2.line_location_id=plla.line_location_id or not exists (select null from po_requisition_lines_all prla4 where plla2.line_location_id=prla4.line_location_id))
) y,
&req_dist_tables
financials_system_params_all fspa,
gl_ledgers gl,
hr_all_organization_units_vl haouv,
per_people_x ppx,
per_people_x ppx2,
hr_locations hrl,
hz_locations hzl,
mtl_system_items_vl msiv,
(
select
max(ppx.full_name) keep (dense_rank last order by pah.sequence_num) cancelled_by,
max(pah.action_date) keep (dense_rank last order by pah.sequence_num) cancelled_date,
max(pah.note) keep (dense_rank last order by pah.sequence_num) cancelled_note,
pah.object_id requisition_header_id
from
po_action_history pah,
per_people_x ppx
where
pah.employee_id=ppx.person_id(+) and
pah.object_type_code='REQUISITION' and
pah.action_code='CANCEL'
group by
pah.object_id
) pah
where
&po_document_security
1=1 and
prha.type_lookup_code='PURCHASE' and
nvl(prha.contractor_requisition_flag,'N')<>'Y' and
('&req_status_selected' is not null or prha.authorization_status<>'INCOMPLETE') and
prha.requisition_header_id=prla.requisition_header_id and 
&req_dist_joins
fspa.org_id=prha.org_id and
gl.ledger_id=fspa.set_of_books_id and
prha.org_id=haouv.organization_id and
prha.preparer_id=ppx.person_id(+) and
prla.to_person_id=ppx2.person_id(+) and
prla.deliver_to_location_id=hrl.location_id(+) and
prla.deliver_to_location_id=hzl.location_id(+) and
prla.parent_req_line_id=prla2.requisition_line_id(+) and
prla.line_location_id=y.req_line_location_id(+) and
prla.item_id=msiv.inventory_item_id(+) and
prla.destination_organization_id=msiv.organization_id(+) and
prha.requisition_header_id=pah.requisition_header_id(+)
),
po as (
select /*+ push_pred(x) */
haouv.name po_operating_unit,
asu.vendor_name po_vendor_name,
asu.segment1 po_vendor_number,
assa.vendor_site_code po_vendor_site,
(select ftv.territory_short_name from fnd_territories_vl ftv where ftv.territory_code=assa.country) po_vendor_country,
pha.segment1 po_number,
pra.release_num po_release_num,
(select ppx.full_name from per_people_x ppx where nvl(pra.agent_id,pha.agent_id)=ppx.person_id) buyer_name,
xxen_util.meaning(pha.authorization_status , 'DOCUMENT STATE', 201) po_auth_status,
xxen_util.meaning(pra.authorization_status , 'DOCUMENT STATE', 201) po_release_auth_status,
xxen_util.meaning(pha.closed_code,'DOCUMENT STATE',201) po_header_closure_status,
xxen_util.meaning(pla.closed_code,'DOCUMENT STATE',201) po_line_closure_status,
xxen_util.meaning(plla.closed_code,'DOCUMENT STATE',201) po_shipment_closure_status,
trunc(pha.creation_date) po_creation_date,
trunc(pha.approved_date) po_approved_date,
trunc(pra.release_date) po_release_date,
pha.currency_code po_currency,
(
select
sum(decode(plla2.quantity,null,plla2.amount-nvl(plla2.amount_cancelled,0),(plla2.quantity-nvl(plla2.quantity_cancelled,0))*nvl2(plla2.price_override,plla2.price_override,nvl(pla2.unit_price,0))))
from
po_line_locations_all plla2,
po_lines_all pla2
where
pha.po_header_id=plla2.po_header_id and
plla2.po_line_id=pla2.po_line_id
) po_total_amount,
pla.line_num po_line_number,
pltv.line_type po_line_type,
(select mck.concatenated_segments from mtl_categories_kfv mck where pla.category_id=mck.category_id) po_line_category,
msiv.item po_line_item,
nvl(pla.item_description,msiv.description) po_line_description,
xxen_util.user_name(pla.last_updated_by) po_line_last_updated_by,
pla.last_update_date po_line_last_update_date,
plla.shipment_num po_shipment_number,
plla.need_by_date po_shipment_need_by_date,
plla.promised_date po_shipment_promised_date,
plla.firm_date po_shipment_firm_date,
plla.unit_meas_lookup_code po_uom,
plla.quantity - nvl(plla.quantity_cancelled,0) po_quantity_ordered,
plla.quantity_accepted po_quantity_accepted,
plla.quantity_rejected po_quantity_rejected,
plla.quantity_received po_quantity_received,
plla.quantity_billed po_quantity_billed,
nvl(plla.price_override,pla.unit_price) po_unit_price,
decode(plla.quantity, null, (plla.amount - nvl(plla.amount_cancelled,0)),(plla.quantity - nvl(plla.quantity_cancelled,0))*nvl2(plla.price_override,plla.price_override,nvl(pla.unit_price,0)))po_amount_ordered,
decode(plla.quantity_accepted,null,plla.amount_accepted,plla.quantity_accepted*nvl(plla.price_override,pla.unit_price))po_amount_accepted,
decode(plla.quantity_rejected,null,plla.amount_rejected,plla.quantity_rejected*nvl(plla.price_override,pla.unit_price))po_amount_rejected,
decode(plla.quantity_received,null,plla.amount_received,plla.quantity_received*nvl(plla.price_override,pla.unit_price))po_amount_received,
plla.amount_billed po_amount_billed,
trunc(plla.creation_date) po_shipment_creation_date,
decode(plla.cancel_flag,'Y','Y',null) po_shipment_cancelled_flag,
trunc(plla.cancel_date) po_shipment_cancelled_date,
plla.cancel_reason po_shipment_cancelled_reason,
xxen_util.user_name(plla.cancelled_by) po_shipment_cancelled_by,
mp1.organization_code po_ship_to_organization,
hl1.location_code po_ship_to_location,
(
select rtrim(xmlagg(xmlelement(e,x.receipt_num||', ') order by x.receipt_num).extract('//text()').getclobval(),', ')
from
(select distinct rt.po_line_location_id,
rsh.receipt_num
from 
rcv_transactions rt,
rcv_shipment_headers rsh
where 
rt.shipment_header_id=rsh.shipment_header_id and
rt.transaction_type in ('RECEIVE','DELIVER')) x
where
x.po_line_location_id=plla.line_location_id
) receipt_number,
&ap_cte_columns
&po_dist_columns
&po_dff_cols
plla.po_header_id,
plla.po_line_id,
plla.line_location_id,
pha.attribute_category po_hdr_dff_cat,
pha.rowid po_hdr_rowid,
pla.attribute_category po_line_dff_cat,
pla.rowid po_line_rowid
from
po_headers_all pha,
po_lines_all pla,
po_line_locations_all plla,
&po_dist_tables
po_releases_all pra,
po_line_types_v pltv,
ap_suppliers asu,
ap_supplier_sites_all assa,
financials_system_params_all fspa,
gl_ledgers gl,
hr_all_organization_units_vl haouv,
hr_locations hl1,
mtl_parameters mp1,
(
select 
fspa.org_id,
msiv.inventory_item_id,
msiv.concatenated_segments item,
xxen_util.meaning(msiv.item_type,'ITEM_TYPE',3) item_type,
msiv.description
from 
financials_system_params_all fspa,
mtl_system_items_vl msiv
where
msiv.organization_id=fspa.inventory_organization_id
) msiv
where
2=2 and
pha.po_header_id=pla.po_header_id and
pla.po_header_id=plla.po_header_id and
pla.po_line_id=plla.po_line_id and
&po_dist_joins
plla.po_release_id=pra.po_release_id(+) and
pha.vendor_id=asu.vendor_id and
pha.vendor_site_id=assa.vendor_site_id and
pha.org_id=fspa.org_id and
gl.ledger_id=fspa.set_of_books_id and
haouv.organization_id=pha.org_id and
pla.line_type_id=pltv.line_type_id and
pla.item_id=msiv.inventory_item_id(+) and
pla.org_id=msiv.org_id(+) and
plla.ship_to_organization_id=mp1.organization_id(+) and
plla.ship_to_location_id=hl1.location_id(+)
)
select 
req.operating_unit,
req.requisition_type,
req.requisition_number,
req.creation_date,
req.created_by_user,
req.preparer_name,
req.description,
req.req_total_amount,
req.req_auth_status,
req.req_approved_date,
&approval_columns
req.req_closure_status,
req.cancelled_flag,
req.cancelled_date,
req.cancelled_reason,
req.cancelled_by,
req.note_to_authorizer,
req.agent_return_flag,
req.line_number,
req.line_source_type,
req.line_type,
req.line_order_type,
req.line_creation_date,
req.req_line_last_updated_by,
req.req_line_last_update_date,
req.item,
req.item_revision,
req.user_item_type,
req.item_status,
req.inventory_item_flag,
req.stock_enabled_flag,
req.inventory_asset_flag,
req.item_expense_account,
&category_columns
req.category,
req.line_description,
req.need_by_date,
req.unit_price, 
req.requestor_name,
req.destination_organization,
req.deliver_to_location,
req.source_organization,
req.source_subinventory,
req.suggested_supplier,
req.suggested_supplier_site,
req.suggested_supplier_contact,
req.supplier_item,
&req_line_columns_disp 
&req_dist_columns_disp
req.note_to_agent,
req.on_rfq,
req.parent_req_line_number,
&req_dff_cols_disp
&item_dff_cols_disp
xxen_util.yes(nvl2(req.line_location_id,'Y',null)) converted_to_po,
&split_shipment_columns
po.po_vendor_name,
po.po_vendor_number,
po.po_vendor_site,
po.po_vendor_country,
po.po_number,
po.po_release_num,
po.buyer_name,
po.po_auth_status,
po.po_release_auth_status,
po.po_header_closure_status,
po.po_line_closure_status,
po.po_shipment_closure_status,
po.po_creation_date,
po.po_approved_date,
po.po_release_date,
po.po_currency,
po.po_total_amount,
po.po_line_number,
po.po_line_type,
po.po_line_category,
po.po_line_item,
po.po_line_description,
po.po_line_last_updated_by,
po.po_line_last_update_date,
po.po_shipment_number,
po.po_shipment_need_by_date,
po.po_shipment_promised_date,
po.po_shipment_firm_date,
po.receipt_number,
po.po_ship_to_organization,
po.po_ship_to_location,
po.po_unit_price,
po.po_uom, 
&po_line_columns_disp
&po_dist_columns_disp
&ap_columns
&po_dff_cols_disp
po.po_shipment_creation_date,
po.po_shipment_cancelled_flag,
po.po_shipment_cancelled_date,
po.po_shipment_cancelled_reason,
po.po_shipment_cancelled_by
from 
req,
po
where
3=3 and
&req_to_po_dist_joins
req.po_line_location_id=po.line_location_id(+)
order by 
req.operating_unit,
req.creation_date,
req.requisition_number,
req.line_number,
req.possible_split_shipment nulls first,
po.po_shipment_number
&dist_order_by
