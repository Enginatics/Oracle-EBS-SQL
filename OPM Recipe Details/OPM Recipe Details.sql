/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: OPM Recipe Details
-- Description: OPM (Process Manufacturing) recipe details combining recipe status, validity rules, preferences, formula product quantity and routing step / resource quantities. Supports data cleaning before cost roll up. Optionally shows an item category code via the Category Set parameter.
-- Step Qty and Total Output Qty are the values of the Recipe Details form: the step quantity is the recipe's own where the recipe sets one, otherwise the routing step quantity scaled by the formula's total output over the routing quantity.
-- Each validity rule is shown under its own organization, a global validity rule under the recipe owner organization. Organization Code can also be a cost organization: the report then also shows the validity rules of the organizations assigned to it in the OPM Financials Cost Organizations setup, as effective today.
-- Excel Example Output: https://www.enginatics.com/example/opm-recipe-details/
-- Library Link: https://www.enginatics.com/reports/opm-recipe-details/
-- Run Report: https://demo.enginatics.com/

select
ood.organization_code,
msiv.segment1,
msiv.inventory_item_status_code,
msiv.description,
msiv.weight_uom_code,
cat.ca_code,
grv.recipe_no,
grv.recipe_description,
grv.recipe_version,
gsv_r.meaning recipe_status,
frh.routing_no,
grvr.preference validity_rule_preference,
grvr.start_date validity_rule_from_date,
gsv_v.meaning validity_rule_status,
grvr.std_qty validity_rule_qty,
grvr.detail_uom validity_rule_uom,
ffmb.total_output_qty,
ffmb.yield_uom total_output_uom,
ff.product_line_no,
ff.product_item,
ff.product_qty,
ff.product_uom,
aa.step_no,
coalesce(
(select grrs.step_qty from gmd_recipe_routing_steps grrs where grv.recipe_id=grrs.recipe_id and aa.routingstep_id=grrs.routingstep_id),
aa.step_qty*decode(grv.calculate_step_quantity,1,1,nvl(
case
when frh.routing_uom=ffmb.yield_uom then ffmb.total_output_qty
else
(
select
case
when min(inv_convert.inv_um_convert(fmd.inventory_item_id,9,fmd.qty,fmd.detail_uom,frh.routing_uom,null,null))>=0 and sum(inv_convert.inv_um_convert(fmd.inventory_item_id,9,fmd.qty,fmd.detail_uom,frh.routing_uom,null,null))>0 then sum(inv_convert.inv_um_convert(fmd.inventory_item_id,9,fmd.qty,fmd.detail_uom,frh.routing_uom,null,null))
when inv_convert.inv_um_convert(0,9,ffmb.total_output_qty,ffmb.yield_uom,frh.routing_uom,null,null)>=0 then inv_convert.inv_um_convert(0,9,ffmb.total_output_qty,ffmb.yield_uom,frh.routing_uom,null,null)
end
from
fm_matl_dtl fmd
where
grv.formula_id=fmd.formula_id and
fmd.line_type in (1,2)
)
end/nullif(frh.routing_qty,0),1))
) step_qty,
aa.step_qty_uom,
aa.resource_code,
aa.proc_qty,
aa.proc_uom,
aa.res_usage,
aa.res_uom
from
gmd_recipes_vl grv,
org_organization_definitions ood,
gmd_recipe_validity_rules grvr,
mtl_system_items_vl msiv,
gmd_status_vl gsv_r,
gmd_status_vl gsv_v,
fm_rout_hdr frh,
fm_form_mst_b ffmb,
(
select
mic.organization_id,
mic.inventory_item_id,
mcbk.concatenated_segments ca_code
from
mtl_item_categories mic,
mtl_categories_b_kfv mcbk,
mtl_category_sets_vl mcsv
where
mic.category_id=mcbk.category_id and
mic.category_set_id=mcsv.category_set_id and
mcsv.category_set_name=:p_category_set
) cat,
(
select
fmd.formula_id,
fmd.line_no product_line_no,
msiv_prod.concatenated_segments product_item,
fmd.qty product_qty,
fmd.detail_uom product_uom
from
fm_matl_dtl fmd,
mtl_system_items_vl msiv_prod
where
fmd.line_type=1 and
fmd.inventory_item_id=msiv_prod.inventory_item_id and
fmd.organization_id=msiv_prod.organization_id
) ff,
(
select
frd.routing_id,
frd.routingstep_id,
frd.routingstep_no step_no,
frd.step_qty,
gov.process_qty_uom step_qty_uom,
gor.resources resource_code,
gor.process_qty proc_qty,
gor.resource_process_uom proc_uom,
gor.resource_usage res_usage,
gor.resource_usage_uom res_uom
from
gmd_operation_resources gor,
gmd_operation_activities goa,
gmd_operations_vl gov,
fm_rout_dtl frd
where
gov.oprn_id=frd.oprn_id and
gov.oprn_id=goa.oprn_id and
gor.oprn_line_id=goa.oprn_line_id
) aa
where
1=1 and
ood.organization_id in (select xroa.id from xxen_report_org_access xroa where xroa.access_type='INV') and
grv.recipe_id=grvr.recipe_id and
nvl(grvr.organization_id,grv.owner_organization_id)=ood.organization_id and
msiv.inventory_item_id=grvr.inventory_item_id and
msiv.organization_id=nvl(grvr.organization_id,grv.owner_organization_id) and
gsv_r.status_code(+)=grv.recipe_status and
gsv_v.status_code(+)=grvr.validity_rule_status and
grv.routing_id=frh.routing_id(+) and
grv.formula_id=ffmb.formula_id and
grv.formula_id=ff.formula_id(+) and
grv.routing_id=aa.routing_id(+) and
msiv.organization_id=cat.organization_id(+) and
msiv.inventory_item_id=cat.inventory_item_id(+) and
grv.recipe_status<>'1000'
order by
ood.organization_code,
grv.recipe_no
