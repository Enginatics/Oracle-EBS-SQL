/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: CST Intransit Value
-- Description: Value of the intransit inventory of an inventory organization as of a date and time, calculated by Oracle's inventory valuation as in the Intransit Value Report: material shipped between inventory organizations and not yet received, and with Include Pending Receipts, material received but not yet delivered.
-- One row per shipment, item, owning cost group and unit cost. Quantity is in the primary unit of measure of the organization the report runs for. Unit Cost and Intransit Material Value are the owning organization's cost: the selected cost type in a standard costing organization, otherwise the cost group's actual cost as of the date. Unit Cost Defaulted marks a cost taken from the default cost type, as the item has no cost in the selected cost type.
-- Only Display Inventory You Own = No adds the intransit quantity that the other organization of the shipment owns, see FOB Point.
-- Transfer Charges and Freight Cost are converted from the shipping organization's ledger currency at the daily rate of the run date (profile Currency Conversion Type), and are blank when that rate is missing.
-- The Summary template shows one line per item and unit cost.
-- Excel Example Output: https://www.enginatics.com/example/cst-intransit-value/
-- Library Link: https://www.enginatics.com/reports/cst-intransit-value/
-- Run Report: https://demo.enginatics.com/

select
x.item,
x.description,
x.category,
x.revision,
x.from_organization,
x.to_organization,
x.fob_point,
x.owning_cost_group,
x.shipment_number,
x.ship_date,
x.arrival_date,
x.freight_carrier,
x.waybill_airbill,
x.number_of_containers,
x.uom,
decode(x.uom,x.owning_uom,x.owning_quantity,inv_convert.inv_um_convert(x.inventory_item_id,x.qty_precision,x.owning_quantity,x.owning_uom,x.uom,null,null)) quantity,
x.unit_cost,
xxen_util.yes(x.unit_cost_defaulted) unit_cost_defaulted,
decode(x.owning_organization_id,x.from_organization_id,x.owning_quantity*x.unit_cost,x.total_value) intransit_material_value,
x.transfer_cost*x.owning_quantity transfer_charges,
x.transportation_cost*x.owning_quantity freight_cost
from
(
select
y.item,
y.description,
y.category,
y.category_padded,
y.revision,
y.from_organization_id,
y.from_organization,
y.to_organization,
y.fob_point,
y.owning_cost_group,
y.shipment_number,
y.ship_date,
y.arrival_date,
y.freight_carrier,
y.waybill_airbill,
y.number_of_containers,
y.uom,
y.owning_uom,
y.inventory_item_id,
y.owning_organization_id,
y.qty_precision,
round(sum(y.rollback_qty),y.qty_precision) owning_quantity,
y.unit_cost,
y.unit_cost_defaulted,
round(sum(y.rollback_qty*y.item_cost)*y.exchange_rate/y.round_unit)*y.round_unit total_value,
y.transfer_cost,
y.transportation_cost
from
(
select
z.*,
case
when z.process_mismatch='Y' or z.internal_order_transfer='Y' then 0
when z.matl_interorg_transfer_code in (1,2) then round(nvl(z.line_transfer_cost,0)/z.daily_rate,z.ext_prec)
when z.matl_interorg_transfer_code in (3,4) then round(decode(z.fob_point_code,2,z.item_cost*z.exchange_rate*z.transfer_percentage/100,1,nvl(z.rate_or_amount,0)*z.exchange_rate)/z.daily_rate,z.ext_prec)
end transfer_cost,
round(nvl(z.line_transportation_cost,0)/z.daily_rate,z.ext_prec) transportation_cost
from
(
select
msiv.concatenated_segments item,
msiv.description,
mcbk.concatenated_segments category,
mcbk.padded_concatenated_segments category_padded,
decode(:p_item_revision,1,ciqt.revision) revision,
ciqt.from_organization_id,
mp_from.organization_code from_organization,
mp_to.organization_code to_organization,
xxen_util.meaning(decode(ciqt.organization_id,ciqt.to_organization_id,1,2),'MTL_FOB_POINT',700) fob_point,
ccg.cost_group owning_cost_group,
rsh.shipment_num shipment_number,
rsh.shipped_date ship_date,
rsh.expected_receipt_date+nvl(msib_to.postprocessing_lead_time,0) arrival_date,
rsh.freight_carrier_code freight_carrier,
rsh.waybill_airbill_num waybill_airbill,
rsh.num_of_containers number_of_containers,
msiv.primary_uom_code uom,
decode(ciqt.organization_id,ciqt.from_organization_id,msib_from.primary_uom_code,msib_to.primary_uom_code) owning_uom,
ciqt.inventory_item_id,
ciqt.organization_id owning_organization_id,
ciqt.rollback_qty,
nvl(cict.item_cost,0) item_cost,
round(nvl(cict.item_cost,0)*c.exchange_rate,c.ext_prec) unit_cost,
case when :p_cost_type_id is not null then decode(:p_cost_type_id,cict.cost_type_id,null,'Y') end unit_cost_defaulted,
case when mp_from.process_enabled_flag<>mp_to.process_enabled_flag then 'Y' end process_mismatch,
case when mmt.transaction_action_id=12 and mmt.transaction_source_type_id=101 or mmt.transaction_action_id=21 and mmt.transaction_source_type_id=7 then 'Y' end internal_order_transfer,
mip.matl_interorg_transfer_code,
mip.fob_point fob_point_code,
rsl.transfer_cost line_transfer_cost,
rsl.transfer_percentage,
rsl.transportation_cost line_transportation_cost,
mta.rate_or_amount,
(select nullif(greatest(gl_currency_api.get_rate_sql(cod.set_of_books_id,:p_currency_code,sysdate,c.conversion_type),0),0) from dual) daily_rate,
c.exchange_rate,
c.ext_prec,
c.round_unit,
c.qty_precision
from
(
select
nvl(fc.extended_precision,fc.precision) ext_prec,
nvl(fc.minimum_accountable_unit,power(10,nvl(-fc.precision,0))) round_unit,
fnd_number.canonical_to_number(:p_exchange_rate_char) exchange_rate,
:p_qty_precision qty_precision,
fnd_profile.value('CURRENCY_CONVERSION_TYPE') conversion_type
from
fnd_currencies fc
where
fc.currency_code=:p_currency_code
) c,
cst_inv_qty_temp ciqt,
cst_inv_cost_temp cict,
mtl_parameters mp_own,
mtl_parameters mp_from,
mtl_parameters mp_to,
mtl_system_items_vl msiv,
mtl_system_items_b msib_from,
mtl_system_items_b msib_to,
mtl_categories_b_kfv mcbk,
cst_cost_groups ccg,
rcv_shipment_lines rsl,
rcv_shipment_headers rsh,
mtl_material_transactions mmt,
mtl_transaction_accounts mta,
mtl_interorg_parameters mip,
cst_organization_definitions cod
where
ciqt.organization_id=cict.organization_id(+) and
ciqt.inventory_item_id=cict.inventory_item_id(+) and
ciqt.cost_type_id=cict.cost_type_id(+) and
ciqt.organization_id=mp_own.organization_id and
(mp_own.primary_cost_method=1 or nvl(cict.cost_group_id,ciqt.cost_group_id)=ciqt.cost_group_id) and
ciqt.from_organization_id=mp_from.organization_id and
ciqt.to_organization_id=mp_to.organization_id and
msiv.organization_id=:p_org_id and
ciqt.inventory_item_id=msiv.inventory_item_id and
ciqt.from_organization_id=msib_from.organization_id and
ciqt.inventory_item_id=msib_from.inventory_item_id and
ciqt.to_organization_id=msib_to.organization_id and
ciqt.inventory_item_id=msib_to.inventory_item_id and
ciqt.category_id=mcbk.category_id and
ciqt.cost_group_id=ccg.cost_group_id and
ciqt.shipment_line_id=rsl.shipment_line_id and
rsl.shipment_header_id=rsh.shipment_header_id and
rsh.shipped_date<=:p_as_of_date and
rsl.mmt_transaction_id=mmt.transaction_id(+) and
rsl.mmt_transaction_id=mta.transaction_id(+) and
mta.accounting_line_type(+)=11 and
ciqt.from_organization_id=mip.from_organization_id(+) and
ciqt.to_organization_id=mip.to_organization_id(+) and
mp_from.organization_id=cod.organization_id
) z
) y
group by
y.item,
y.description,
y.category,
y.category_padded,
y.revision,
y.from_organization_id,
y.from_organization,
y.to_organization,
y.fob_point,
y.owning_cost_group,
y.shipment_number,
y.ship_date,
y.arrival_date,
y.freight_carrier,
y.waybill_airbill,
y.number_of_containers,
y.uom,
y.owning_uom,
y.inventory_item_id,
y.owning_organization_id,
y.qty_precision,
y.unit_cost,
y.unit_cost_defaulted,
y.exchange_rate,
y.round_unit,
y.transfer_cost,
y.transportation_cost
having
round(sum(y.rollback_qty),y.qty_precision)<>0
) x
order by
decode(:p_sort_option,5,x.freight_carrier,6,x.to_organization,7,x.shipment_number),
decode(:p_sort_option,2,x.category_padded),
x.item,
x.owning_uom,
x.from_organization_id,
x.to_organization
