/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: INV Physical Inventory Adjustments
-- Description: For process manufacturing (OPM) organizations, the values use the OPM item cost of the cost period that contains the physical inventory date, or of the latest earlier period with a cost for the item.
-- Imported from BI Publisher
-- Description: Physical inventory adjustments report
-- Application: Inventory
-- Source: Physical inventory adjustments report (XML)
-- Short Name: INVARPARXML
-- DB package: INVINVARPARXMLPPKG
-- Excel Example Output: https://www.enginatics.com/example/inv-physical-inventory-adjustments/
-- Library Link: https://www.enginatics.com/reports/inv-physical-inventory-adjustments/
-- Run Report: https://demo.enginatics.com/

with
q_dual as (select dummy from dual)
,q_opm_cost as
(
select
x.physical_inventory_id,
x.inventory_item_id,
sum(ccd.cmpnt_cost) keep (dense_rank last order by gps.start_date) item_cost
from
(
select /*+ no_merge*/ distinct
mpa.physical_inventory_id,
mpa.inventory_item_id,
nvl(
(
select
cwa.cost_organization_id
from
cm_whse_asc cwa
where
mp.organization_id=cwa.organization_id and
mpi.physical_inventory_date between cwa.eff_start_date and cwa.eff_end_date and
cwa.delete_mark=0
),mp.organization_id) organization_id,
mpi.physical_inventory_date
from
mtl_parameters mp,
mtl_physical_adjustments mpa,
mtl_physical_inventories mpi
where
mp.organization_id=:p_org_id and
mp.process_enabled_flag='Y' and
mp.organization_id=mpa.organization_id and
mpa.physical_inventory_id=mpi.physical_inventory_id
) x,
gmf_organization_definitions god,
gmf_fiscal_policies gfp,
gmf_period_statuses gps,
cm_cmpt_dtl ccd
where
x.organization_id=god.organization_id and
god.legal_entity_id=gfp.legal_entity_id and
gfp.delete_mark=0 and
gfp.legal_entity_id=gps.legal_entity_id and
gfp.cost_type_id=gps.cost_type_id and
gps.delete_mark=0 and
gps.start_date<=x.physical_inventory_date and
gps.period_id=ccd.period_id and
gps.cost_type_id=ccd.cost_type_id and
x.organization_id=ccd.organization_id and
x.inventory_item_id=ccd.inventory_item_id
group by
x.physical_inventory_id,
x.inventory_item_id
)
&lp_with_query
--
-- Main Query starts here
--
select /*+ push_pred(qm) */
qm.physical_inventory_name,
qm.c_item_flex item,
qm.rev,
qm.subinv subinventory,
qm.c_loc_flex locator,
qm.lot_number,
case
when qm.serial_count_option=2 then qs.sl_serial_number
else qm.serial_number
end serial_number,
case when 1=row_number() over (partition by qm.adjustment_id order by nvl(qs.sl_serial_number,qm.serial_number)) then qm.tag end tag,
--
case when 1=row_number() over (partition by qm.adjustment_id order by nvl(qs.sl_serial_number,qm.serial_number)) then qm.cf_approver end approver,
--
case when 1=row_number() over (partition by qm.adjustment_id order by nvl(qs.sl_serial_number,qm.serial_number)) then qm.count_quantity end count_quantity,
case when 1=row_number() over (partition by qm.adjustment_id order by nvl(qs.sl_serial_number,qm.serial_number)) then qm.uom end uom,
case when 1=row_number() over (partition by qm.adjustment_id order by nvl(qs.sl_serial_number,qm.serial_number)) then qm.adjustment_quantity end adjustment_quantity,
case when 1=row_number() over (partition by qm.adjustment_id order by nvl(qs.sl_serial_number,qm.serial_number)) then qm.count_value end count_value,
case when 1=row_number() over (partition by qm.adjustment_id order by nvl(qs.sl_serial_number,qm.serial_number)) then qm.adjustment_value end adjustment_value,
&lp_select_clause
from
q_main qm,
q_serial qs
where
1=1 and
:p_version_control=:p_version_control and
case when :p_show_detail_sn='Y' and qm.serial_count_option=2 and qm.serial_number_control_code in (2,5) then qm.adjustment_id end=qs.adjustment_id(+)
order by
qm.physical_inventory_name,
(nvl(qm.count_quantity*qm.actual_cost, 0)-nvl(qm.system_quantity*qm.actual_cost,0)) &c_sort,
qm.system_value asc,
qm.c_item_flex asc,
qm.rev asc,
qm.c_loc_flex asc,
qm.lot_number asc,
nvl(qs.sl_serial_number,qm.serial_number) asc
