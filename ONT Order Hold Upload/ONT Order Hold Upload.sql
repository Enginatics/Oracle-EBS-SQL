/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: ONT Order Hold Upload
-- Description: Applies and releases Order Management holds on sales orders and order lines in bulk - the Excel equivalent of Actions > Apply Hold and Actions > Release Holds in the Sales Orders and Order Organizer windows.
-- Download the holds of the orders selected by the parameters, enter a Release Reason and optionally Release Comments on the rows to release, and upload. To apply a hold, add a row with the order, the line for a line level hold, the Hold Name, and optionally a Hold Until Date and Hold Comments. A row with a Release Reason releases the hold, a row without one applies it.
-- Each row is processed by the routines the form calls, for one order or line at a time, with the form's checks: the Hold Name list offers the holds the Apply Holds window offers for the order or line level and the responsibility's hold authorizations, holds cannot be applied to closed orders or lines, a release needs a release authorization where the hold has release authorizations, and system holds cannot be released. The responsibility needs the Apply Holds or Release Holds function, as for the form's actions.
-- Progress Workflow defaults from the hold definition. With Yes, the released order or line continues its workflow during the upload.
-- A hold applied through hold criteria (Create Hold Sources) can be released for one order or line here; creating and releasing hold sources stays in the form. Hold definitions and their authorizations are maintained with the ONT Hold Definition Upload.
-- Excel Example Output: https://www.enginatics.com/example/ont-order-hold-upload/
-- Library Link: https://www.enginatics.com/reports/ont-order-hold-upload/
-- Run Report: https://demo.enginatics.com/

select
to_char(null) action_,
to_char(null) status_,
to_char(null) message_,
null modified_columns_,
haouv.name operating_unit,
ooha.order_number,
ottt.name order_type,
rtrim(oola.line_number||'.'||oola.shipment_number||'.'||oola.option_number||'.'||oola.component_number||'.'||oola.service_number,'.') line,
hp.party_name customer,
msiv.concatenated_segments item,
ohd.name hold_name,
xxen_util.meaning(ohd.type_code,'HOLD_TYPE',660) hold_type,
ohd.description hold_description,
ohsa.hold_until_date,
ohsa.hold_comment hold_comments,
xxen_util.meaning(ohsa.hold_entity_code,'HOLD_ENTITY_DESC',660) hold_criteria,
oe_holds_pvt.entity_id_value(ohsa.hold_entity_code,ohsa.hold_entity_id) hold_criteria_value,
xxen_util.user_name(oohoa.created_by) held_by,
xxen_util.client_time(oohoa.creation_date) applied_date,
xxen_util.yes(oohoa.released_flag) released,
xxen_util.meaning(ohr.release_reason_code,'RELEASE_REASON',660) release_reason,
ohr.release_comment release_comments,
xxen_util.yes(ohd.progress_wf_on_release_flag) progress_workflow,
xxen_util.user_name(ohr.created_by) released_by,
xxen_util.client_time(ohr.creation_date) release_date,
oohoa.order_hold_id,
null upload_row
from
hr_all_organization_units_vl haouv,
oe_order_headers_all ooha,
oe_order_holds_all oohoa,
oe_hold_sources_all ohsa,
oe_hold_definitions ohd,
oe_hold_releases ohr,
oe_order_lines_all oola,
mtl_system_items_vl msiv,
hz_cust_accounts hca,
hz_parties hp,
oe_transaction_types_tl ottt
where
1=1 and
haouv.organization_id in (select xroa.id from xxen_report_org_access xroa where xroa.access_type='OU') and
haouv.organization_id=ooha.org_id and
nvl(ooha.transaction_phase_code,'F')='F' and
ooha.header_id=oohoa.header_id and
oohoa.hold_source_id=ohsa.hold_source_id and
ohsa.hold_id=ohd.hold_id and
oohoa.hold_release_id=ohr.hold_release_id(+) and
oohoa.line_id=oola.line_id(+) and
oola.inventory_item_id=msiv.inventory_item_id(+) and
oola.ship_from_org_id=msiv.organization_id(+) and
ooha.sold_to_org_id=hca.cust_account_id(+) and
hca.party_id=hp.party_id(+) and
ooha.order_type_id=ottt.transaction_type_id and
ottt.language=userenv('lang')
