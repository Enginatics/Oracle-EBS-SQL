/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: INV Min-max planning
-- Description: Oracle's Min-max planning report: Oracle's min-max calculation runs for one organization, at organization or subinventory level, and the report lists the planned items. It never restocks, so no requisitions, move orders or jobs are created.
-- Exclude Subinventories deducts each item's on-hand quantity in those subinventories from the organization level result and recalculates the available and reorder quantities. The deduction is the on-hand quantity as Oracle's subinventory level planning counts it, which includes consigned stock and stock in locators or lots that are not nettable. Supply and demand tied to those subinventories still count.
-- An item with several categories in the category set is listed once per category.
-- Excel Example Output: https://www.enginatics.com/example/inv-min-max-planning/
-- Library Link: https://www.enginatics.com/reports/inv-min-max-planning/
-- Run Report: https://demo.enginatics.com/

select
y.organization_code,
y.subinventory,
y.item,
y.item_description,
y.uom,
y.category,
y.planner,
y.buyer,
y.make_or_buy,
y.minimum_quantity,
y.maximum_quantity,
y.onhand_quantity,
y.supply_quantity,
y.demand_quantity,
y.available_quantity,
case when y.excluded_onhand_quantity=0 then y.reord_qty else xxen_inv_min_max.reorder_quantity(y.minimum_quantity,y.maximum_quantity,y.minimum_order_quantity,y.maximum_order_quantity,y.available_quantity,y.fixed_lot_multiplier) end reorder_quantity,
y.minimum_order_quantity,
y.maximum_order_quantity,
y.fixed_lot_multiplier
from
(
select
x.*,
x.onhand_qty-x.excluded_onhand_quantity onhand_quantity,
x.tot_avail_qty-x.excluded_onhand_quantity available_quantity
from
(
select
mp.organization_code,
immt.subinventory_code subinventory,
immt.item_segments item,
msiv.description item_description,
msiv.primary_uom_code uom,
immt.sortee category,
msiv.planner_code planner,
(select ppx.full_name from per_people_x ppx where msiv.buyer_id=ppx.person_id) buyer,
xxen_util.meaning(msiv.planning_make_buy_code,'MTL_PLANNING_MAKE_BUY',700) make_or_buy,
immt.min_qty minimum_quantity,
immt.max_qty maximum_quantity,
immt.onhand_qty,
immt.supply_qty supply_quantity,
immt.demand_qty demand_quantity,
immt.tot_avail_qty,
immt.reord_qty,
immt.min_ord_qty minimum_order_quantity,
immt.max_ord_qty maximum_order_quantity,
immt.fix_mult fixed_lot_multiplier,
0&excluded_onhand_quantity excluded_onhand_quantity
from
inv_min_max_temp immt,
mtl_parameters mp,
mtl_system_items_vl msiv
where
mp.organization_code=:p_organization_code and
mp.organization_id in (select xroa.id from xxen_report_org_access xroa where xroa.access_type='INV') and
mp.organization_id=msiv.organization_id and
immt.item_segments=msiv.concatenated_segments
/*&exclude_subinventories_list*/
) x
) y
where
1=1
order by
y.subinventory,
y.item,
y.category
