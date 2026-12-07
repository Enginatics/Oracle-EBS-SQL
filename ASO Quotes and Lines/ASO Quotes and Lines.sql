/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: ASO Quotes and Lines
-- Description: Oracle Quoting quotes with their lines, one row per quote line. A quote without lines shows on one row.
-- Quotes entered in Order Management are listed by ONT Orders and Lines with Type Quote, not by this report.
-- Line is the line number as Oracle Quoting displays it: 1.0 for a model or standard line, 1.1, 1.2 for the options of the model, and a third number for a service attached to a quote line.
-- Line Amount is the quantity times the selling price. Total Quote Price on the header includes tax and shipping charges.
-- The Quote Headers template shows one row per quote.
-- Excel Example Output: https://www.enginatics.com/example/aso-quotes-and-lines/
-- Library Link: https://www.enginatics.com/reports/aso-quotes-and-lines/
-- Run Report: https://demo.enginatics.com/

select
haouv.name operating_unit,
aqha.quote_number,
aqha.quote_version,
aqha.quote_name,
aqsv.meaning status,
aqha.quote_source_code source,
hp.party_name customer,
hca.account_number,
(
select
hp2.party_name
from
hz_relationships hr,
hz_parties hp2
where
aqha.party_id=hr.party_id and
hr.subject_type='PERSON' and
hr.subject_table_name='HZ_PARTIES' and
hr.subject_id=hp2.party_id
) contact,
jrrev.resource_name salesperson,
xxen_util.client_time(aqha.creation_date) creation_date,
aqha.quote_expiration_date expiration_date,
aqha.currency_code currency,
(select qlhv.name from qp_list_headers_vl qlhv where aqha.price_list_id=qlhv.list_header_id) price_list,
aqha.total_list_price,
aqha.total_adjusted_amount total_adjustment,
aqha.total_tax,
aqha.total_shipping_charge,
aqha.total_quote_price,
ooha.order_number,
count(aqla.quote_line_id) over (partition by aqha.quote_header_id) line_count,
aqha.quote_description,
xxen_util.user_name(aqha.created_by) created_by,
xxen_util.client_time(aqha.last_update_date) last_update_date,
aqla.line,
xxen_util.meaning(aqla.item_type_code,'ASO_ITEM_TYPE',697) item_type,
msiv.concatenated_segments item,
msiv.description item_description,
aqla.quantity,
aqla.uom_code uom,
aqla.line_list_price unit_list_price,
aqla.line_adjusted_percent discount_percent,
aqla.line_quote_price unit_selling_price,
aqla.quantity*aqla.line_quote_price line_amount,
ash_line.request_date,
(select hz_format_pub.format_address(hps.location_id,null,null,' , ') from hz_party_sites hps where nvl(ash_line.ship_to_party_site_id,ash_hdr.ship_to_party_site_id)=hps.party_site_id) ship_to_address
from
hr_all_organization_units_vl haouv,
aso_quote_headers_all aqha,
aso_quote_statuses_vl aqsv,
hz_cust_accounts hca,
hz_parties hp,
jtf_rs_resource_extns_vl jrrev,
oe_order_headers_all ooha,
aso_shipments ash_hdr,
(
select
y.*,
y.top_line||'.'||count(case when y.line_type='C' then 1 end) over (partition by y.quote_header_id,y.top_line order by y.line_number,y.sort_order,y.sort_line_id,y.service_sort rows unbounded preceding)||
case when y.line_type='S' then '.'||count(case when y.line_type='S' then 1 end) over (partition by y.quote_header_id,y.sort_line_id order by y.service_sort rows unbounded preceding) end line
from
(
select
z.*,
count(case when z.line_type='T' then 1 end) over (partition by z.quote_header_id order by z.line_number,z.sort_order,z.sort_line_id,z.service_sort rows unbounded preceding) top_line
from
(
select
aqla.*,
case
when aqla.item_type_code in ('STD','MDL','OPT','PLN') or aqla.serviceable_product_flag='Y' and aqla.item_type_code<>'CFG' then 'T'
when aqla.service_item_flag='Y' and aqld.service_ref_type_code='QUOTE' then 'S'
when aqla.service_item_flag='Y' then 'T'
when aqla.item_type_code='CFG' then 'C'
end line_type,
case when aqld.service_ref_type_code='QUOTE' then (select aqld2.bom_sort_order from aso_quote_line_details aqld2 where aqld.service_ref_line_id=aqld2.quote_line_id) else aqld.bom_sort_order end sort_order,
case when aqld.service_ref_type_code='QUOTE' then aqld.service_ref_line_id else aqla.quote_line_id end sort_line_id,
decode(aqla.serviceable_product_flag,'Y',0,aqla.quote_line_id) service_sort
from
aso_quote_lines_all aqla,
aso_quote_line_details aqld
where
aqla.quote_line_id=aqld.quote_line_id(+)
) z
) y
) aqla,
aso_shipments ash_line,
mtl_system_items_vl msiv
where
1=1 and
aqha.org_id in (select xroa.id from xxen_report_org_access xroa where xroa.access_type='OU') and
aqha.org_id=haouv.organization_id and
aqha.quote_status_id=aqsv.quote_status_id and
aqha.cust_account_id=hca.cust_account_id(+) and
nvl(aqha.cust_party_id,aqha.party_id)=hp.party_id(+) and
aqha.resource_id=jrrev.resource_id(+) and
aqha.order_id=ooha.header_id(+) and
aqha.quote_header_id=ash_hdr.quote_header_id(+) and
ash_hdr.quote_line_id(+) is null and
aqha.quote_header_id=aqla.quote_header_id(+) and
aqla.quote_line_id=ash_line.quote_line_id(+) and
aqla.inventory_item_id=msiv.inventory_item_id(+) and
aqla.organization_id=msiv.organization_id(+)
order by
haouv.name,
aqha.quote_number,
aqha.quote_version,
aqla.line_number,
aqla.sort_order,
aqla.sort_line_id,
aqla.service_sort
