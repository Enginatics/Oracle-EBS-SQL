/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: BOM Bill of Materials Upload
-- Description: Report: BOM Bill of Materials Upload
-- Description:
-- This upload can be used to create and/or update existing standard BOMs, including
-- - BOM Header
-- - BOM Components
-- - BOM Component Substitutes
-- The functionality supports the creation and update of Alternate Bills.
-- The functionality does not support the creation and update of Common Bills.
-- Parameter Assembly Type selects manufacturing or engineering bills. Engineering bills accept engineering items as assembly and as components.
-- The template BOM Upload Template (with attachment) adds the attachment columns, which attach a file, a short text or a web page to the bill or, with Attachment Level Component, to the component of the row. A downloaded attachment is updated in place, its category, title and description included. On any other row a short text or web page replaces the one of the same Attachment Category and Attachment Title, or Attachment Description where no title is given. Enter the Attachment Category, the Attachment Type and, in Attachment Content, the text, the web address or the file; for a file, click Upload Attachments before uploading.
-- Show Attachments downloads the short text, web page and file attachments: a component's attachments in its first row, repeated once per attachment, and the bill's attachments in further copies of the bill's first row. Component attachments exist on manufacturing bills from EBS 12.2.
-- Excel Example Output: https://www.enginatics.com/example/bom-bill-of-materials-upload/
-- Library Link: https://www.enginatics.com/reports/bom-bill-of-materials-upload/
-- Run Report: https://demo.enginatics.com/

with
bom_tree as
(
 select  /*+ materialize */ distinct
  bbom.bill_sequence_id
 from
  bom_bill_of_materials    bbom
 ,bom_inventory_components bic
 where
  bbom.common_bill_sequence_id = bic.bill_sequence_id (+) and
  bbom.assembly_type=:p_assembly_type and
  nvl(bbom.effectivity_control,1) < 3 and
  nvl(bic.eco_for_production,2) = 2 and
  --
  &lp_effective_display_clause1
  &lp_effective_display_clause2
  --
  nvl(bbom.alternate_bom_designator,'?') = nvl(:p_alternate_bom,'?') and
  -- exclude common boms for the moment
  bbom.bill_sequence_id = bbom.common_bill_sequence_id and
  bbom.common_organization_id is null and
  bbom.common_assembly_item_id is null
 connect by nocycle
  prior decode(:p_explode_bom,'Y',bic.component_item_id,null) = bbom.assembly_item_id and
  prior decode(:p_explode_bom,'Y',bbom.organization_id,null) = bbom.organization_id and
  prior decode(:p_explode_bom,'Y',nvl(bbom.alternate_bom_designator,'?'),null) = nvl(bbom.alternate_bom_designator,'?')
 start with
  bbom.bill_sequence_id in
(select /*+ materialize */
  bbom.bill_sequence_id
 from
  mtl_parameters mp,
  mtl_system_items_vl msiv,
  bom_bill_of_materials bbom
 where
   mp.organization_id = msiv.organization_id and
   msiv.organization_id = bbom.organization_id and
   msiv.inventory_item_id = bbom.assembly_item_id and
   msiv.bom_enabled_flag = 'Y' and
   msiv.bom_item_type != 5 and -- exclude product family
   bbom.assembly_type=:p_assembly_type and
   nvl(bbom.effectivity_control,1) < 3 and
   nvl(bbom.alternate_bom_designator,'?') = nvl(:p_alternate_bom,'?') and
   -- exclude common boms for the moment
   bbom.bill_sequence_id = bbom.common_bill_sequence_id and
   bbom.common_organization_id is null and
   bbom.common_assembly_item_id is null and
   mp.organization_code = :p_organization_code and
   1=1
)
),
bom as
(
 select
  mp.organization_code,
  msiv1.concatenated_segments assembly_item,
  msiv1.description assembly_description,
  bbom.specific_assembly_comment bill_comment,
  xxen_util.meaning(decode(bbom.implementation_date,null,2,1),'SYS_YES_NO',700) bill_implemented_flag,
  bbom.implementation_date bill_implementation_date,
  bbom.effectivity_control effectivity_control_code,
  xxen_util.meaning(bbom.effectivity_control,'MTL_EFFECTIVITY_CONTROL',700) effectivity_control,
  bbom.alternate_bom_designator alternate_bom,
  xxen_util.meaning(nvl2(bbom.common_assembly_item_id,1,2),'SYS_YES_NO',700) common_bill_flag,
  xxen_util.display_flexfield_context(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category) bill_attribute_category,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE1',bbom.rowid) bom_bill_attribute1,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE2',bbom.rowid) bom_bill_attribute2,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE3',bbom.rowid) bom_bill_attribute3,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE4',bbom.rowid) bom_bill_attribute4,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE5',bbom.rowid) bom_bill_attribute5,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE6',bbom.rowid) bom_bill_attribute6,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE7',bbom.rowid) bom_bill_attribute7,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE8',bbom.rowid) bom_bill_attribute8,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE9',bbom.rowid) bom_bill_attribute9,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE10',bbom.rowid) bom_bill_attribute10,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE11',bbom.rowid) bom_bill_attribute11,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE12',bbom.rowid) bom_bill_attribute12,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE13',bbom.rowid) bom_bill_attribute13,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE14',bbom.rowid) bom_bill_attribute14,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE15',bbom.rowid) bom_bill_attribute15,
  --
  msiv2.concatenated_segments component_item,
  msiv2.description component_description,
  bic.item_num item_seq,
  bic.operation_seq_num operation_seq,
  bic.component_quantity,
  round(decode(bic.component_quantity,0,0,1/bic.component_quantity),37) inverse_quantity,
  bic.effectivity_date  date_effective_from,
  bic.disable_date      date_effective_to,
  bic.from_end_item_unit_number end_item_unit_number_from,
  bic.to_end_item_unit_number end_item_unit_number_to,
  nvl(bic.basis_type,1) basis_type,
  xxen_util.meaning(nvl(bic.basis_type,1),'BOM_BASIS_TYPE',700) basis,
  bic.planning_factor planning_percent,
  bic.component_yield_factor yield,
  xxen_util.meaning(bic.enforce_int_requirements,'BOM_ENFORCE_INT_REQUIREMENTS',700) enforce_integer_quantity,
  xxen_util.meaning(bic.include_in_cost_rollup,'SYS_YES_NO',700) include_in_cost_rollup,
  xxen_util.meaning(bic.wip_supply_type,'WIP_SUPPLY',700) supply_type,
  bic.supply_subinventory,
  (select milk.concatenated_segments from mtl_item_locations_kfv milk where milk.inventory_location_id = bic.supply_locator_id) supply_locator,
  xxen_util.meaning(decode(bic.implementation_date,null,2,1),'SYS_YES_NO',700) component_implemented_flag,
  bic.implementation_date component_implementation_date,
  xxen_util.display_flexfield_context(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category) component_attribute_category,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE1',bic.rowid) bom_comp_attribute1,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE2',bic.rowid) bom_comp_attribute2,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE3',bic.rowid) bom_comp_attribute3,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE4',bic.rowid) bom_comp_attribute4,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE5',bic.rowid) bom_comp_attribute5,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE6',bic.rowid) bom_comp_attribute6,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE7',bic.rowid) bom_comp_attribute7,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE8',bic.rowid) bom_comp_attribute8,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE9',bic.rowid) bom_comp_attribute9,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE10',bic.rowid) bom_comp_attribute10,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE11',bic.rowid) bom_comp_attribute11,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE12',bic.rowid) bom_comp_attribute12,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE13',bic.rowid) bom_comp_attribute13,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE14',bic.rowid) bom_comp_attribute14,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE15',bic.rowid) bom_comp_attribute15,
  --
  bbom.bill_sequence_id,
  bbom.organization_id,
  bbom.assembly_item_id,
  bic.component_sequence_id,
  bic.component_item_id
 from
  bom_bill_of_materials  bbom
 ,bom_inventory_components bic
 ,(select msiv.* from mtl_system_items_vl msiv where msiv.organization_id = :p_organization_id) msiv1
 ,(select msiv.* from mtl_system_items_vl msiv where msiv.organization_id = :p_organization_id) msiv2
 ,(select mp.* from mtl_parameters mp where mp.organization_id = :p_organization_id) mp
 where
  bbom.common_bill_sequence_id = bic.bill_sequence_id (+) and
  bbom.organization_id = mp.organization_id and
  bbom.assembly_item_id = msiv1.inventory_item_id and
  bbom.organization_id = msiv1.organization_id and
  bic.component_item_id = msiv2.inventory_item_id (+) and
  bbom.organization_id = nvl(msiv2.organization_id,bbom.organization_id) and
  --
  bbom.bill_sequence_id in (select bom_tree.bill_sequence_id from bom_tree) and
  --
  &lp_effective_display_clause1
  &lp_effective_display_clause2
  --
  nvl(bic.eco_for_production,2) = 2
),
bom_subst as
( --from bom_substitute_components_v
 select
  bic2.component_sequence_id,
  bsc.substitute_component_id,
  msiv.concatenated_segments substitute_item,
  msiv.description substitute_description,
  bsc.substitute_item_quantity substitute_quantity,
  round(decode(bsc.substitute_item_quantity,0,0,1/bsc.substitute_item_quantity),37) substitute_inverse_quantity,
  xxen_util.meaning(bsc.enforce_int_requirements,'BOM_ENFORCE_INT_REQUIREMENTS',700) subst_integer_requirements,
  xxen_util.display_flexfield_context(702,'BOM_SUBSTITUTE_COMPONENTS',bsc.attribute_category) substitute_attribute_category,
  xxen_util.display_flexfield_value(702,'BOM_SUBSTITUTE_COMPONENTS',bsc.attribute_category,'ATTRIBUTE1',bsc.rowid) bom_sub_attribute1,
  xxen_util.display_flexfield_value(702,'BOM_SUBSTITUTE_COMPONENTS',bsc.attribute_category,'ATTRIBUTE2',bsc.rowid) bom_sub_attribute2,
  xxen_util.display_flexfield_value(702,'BOM_SUBSTITUTE_COMPONENTS',bsc.attribute_category,'ATTRIBUTE3',bsc.rowid) bom_sub_attribute3,
  xxen_util.display_flexfield_value(702,'BOM_SUBSTITUTE_COMPONENTS',bsc.attribute_category,'ATTRIBUTE4',bsc.rowid) bom_sub_attribute4,
  xxen_util.display_flexfield_value(702,'BOM_SUBSTITUTE_COMPONENTS',bsc.attribute_category,'ATTRIBUTE5',bsc.rowid) bom_sub_attribute5,
  xxen_util.display_flexfield_value(702,'BOM_SUBSTITUTE_COMPONENTS',bsc.attribute_category,'ATTRIBUTE6',bsc.rowid) bom_sub_attribute6,
  xxen_util.display_flexfield_value(702,'BOM_SUBSTITUTE_COMPONENTS',bsc.attribute_category,'ATTRIBUTE7',bsc.rowid) bom_sub_attribute7,
  xxen_util.display_flexfield_value(702,'BOM_SUBSTITUTE_COMPONENTS',bsc.attribute_category,'ATTRIBUTE8',bsc.rowid) bom_sub_attribute8,
  xxen_util.display_flexfield_value(702,'BOM_SUBSTITUTE_COMPONENTS',bsc.attribute_category,'ATTRIBUTE9',bsc.rowid) bom_sub_attribute9,
  xxen_util.display_flexfield_value(702,'BOM_SUBSTITUTE_COMPONENTS',bsc.attribute_category,'ATTRIBUTE10',bsc.rowid) bom_sub_attribute10,
  xxen_util.display_flexfield_value(702,'BOM_SUBSTITUTE_COMPONENTS',bsc.attribute_category,'ATTRIBUTE11',bsc.rowid) bom_sub_attribute11,
  xxen_util.display_flexfield_value(702,'BOM_SUBSTITUTE_COMPONENTS',bsc.attribute_category,'ATTRIBUTE12',bsc.rowid) bom_sub_attribute12,
  xxen_util.display_flexfield_value(702,'BOM_SUBSTITUTE_COMPONENTS',bsc.attribute_category,'ATTRIBUTE13',bsc.rowid) bom_sub_attribute13,
  xxen_util.display_flexfield_value(702,'BOM_SUBSTITUTE_COMPONENTS',bsc.attribute_category,'ATTRIBUTE14',bsc.rowid) bom_sub_attribute14,
  xxen_util.display_flexfield_value(702,'BOM_SUBSTITUTE_COMPONENTS',bsc.attribute_category,'ATTRIBUTE15',bsc.rowid) bom_sub_attribute15
 from
  bom_substitute_components bsc,
  bom_bill_of_materials bbom,
  bom_inventory_components bic1,
  bom_inventory_components bic2, /* current component record */
  mtl_system_items_vl msiv /* component being referenced */
 where
  bsc.component_sequence_id = bic1.component_sequence_id and
  bic1.bill_sequence_id = bbom.bill_sequence_id and
  bsc.substitute_component_id = msiv.inventory_item_id and
  bbom.organization_id = msiv.organization_id and
  nvl(bsc.acd_type, 1) <> 3 and
  bic2.bill_sequence_id = bic1.bill_sequence_id and
  decode(bic2.implementation_date, null, bic2.old_component_sequence_id, bic2.component_sequence_id) = decode(bic1.implementation_date, null, bic1.old_component_sequence_id, bic1.component_sequence_id) and
  bic1.effectivity_date =
  (select
    max(bic3.effectivity_date)
   from
    bom_substitute_components bsc3,
    bom_inventory_components bic3
   where
    bic3.component_sequence_id = bsc3.component_sequence_id and
    decode(bic3.implementation_date, null, bic3.old_component_sequence_id, bic3.component_sequence_id) = decode(bic1.implementation_date, null, bic1.old_component_sequence_id, bic1.component_sequence_id) and
    bic3.bill_sequence_id = bic1.bill_sequence_id and
    bsc3.substitute_component_id = bsc.substitute_component_id and
    bic3.effectivity_date <= bic2.effectivity_date
  )
),
processed_boms as
(select /*+ ordered use_nl(bbom) push_pred(bom_subst) */ distinct
  xm.organization_code,
  xm.assembly_item,
  (select msit.description from mtl_system_items_tl msit where msit.organization_id = bbom.organization_id and msit.inventory_item_id = bbom.assembly_item_id and msit.language = userenv('lang')) assembly_description,
  bbom.specific_assembly_comment bill_comment,
  xxen_util.meaning(decode(bbom.implementation_date,null,2,1),'SYS_YES_NO',700) bill_implemented_flag,
  bbom.implementation_date bill_implementation_date,
  bbom.effectivity_control effectivity_control_code,
  xxen_util.meaning(bbom.effectivity_control,'MTL_EFFECTIVITY_CONTROL',700) effectivity_control,
  bbom.alternate_bom_designator alternate_bom,
  xxen_util.meaning(nvl2(bbom.common_assembly_item_id,1,2),'SYS_YES_NO',700) common_bill_flag,
  xxen_util.display_flexfield_context(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category) bill_attribute_category,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE1',bbom.rowid) bom_bill_attribute1,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE2',bbom.rowid) bom_bill_attribute2,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE3',bbom.rowid) bom_bill_attribute3,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE4',bbom.rowid) bom_bill_attribute4,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE5',bbom.rowid) bom_bill_attribute5,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE6',bbom.rowid) bom_bill_attribute6,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE7',bbom.rowid) bom_bill_attribute7,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE8',bbom.rowid) bom_bill_attribute8,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE9',bbom.rowid) bom_bill_attribute9,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE10',bbom.rowid) bom_bill_attribute10,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE11',bbom.rowid) bom_bill_attribute11,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE12',bbom.rowid) bom_bill_attribute12,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE13',bbom.rowid) bom_bill_attribute13,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE14',bbom.rowid) bom_bill_attribute14,
  xxen_util.display_flexfield_value(702,'BOM_BILL_OF_MATERIALS',bbom.attribute_category,'ATTRIBUTE15',bbom.rowid) bom_bill_attribute15,
  --
  msik.concatenated_segments component_item,
  (select msit.description from mtl_system_items_tl msit where msit.organization_id = bbom.organization_id and msit.inventory_item_id = bic.component_item_id and msit.language = userenv('lang'))component_description,
  bic.item_num item_seq,
  bic.operation_seq_num operation_seq,
  bic.component_quantity,
  round(decode(bic.component_quantity,0,0,1/bic.component_quantity),37) inverse_quantity,
  bic.effectivity_date  date_effective_from,
  bic.disable_date      date_effective_to,
  bic.from_end_item_unit_number end_item_unit_number_from,
  bic.to_end_item_unit_number end_item_unit_number_to,
  nvl(bic.basis_type,1) basis_type,
  xxen_util.meaning(nvl(bic.basis_type,1),'BOM_BASIS_TYPE',700) basis,
  bic.planning_factor planning_percent,
  bic.component_yield_factor yield,
  xxen_util.meaning(bic.enforce_int_requirements,'BOM_ENFORCE_INT_REQUIREMENTS',700) enforce_integer_quantity,
  xxen_util.meaning(bic.include_in_cost_rollup,'SYS_YES_NO',700) include_in_cost_rollup,
  xxen_util.meaning(bic.wip_supply_type,'WIP_SUPPLY',700) supply_type,
  bic.supply_subinventory,
  (select milk.concatenated_segments from mtl_item_locations_kfv milk where milk.inventory_location_id = bic.supply_locator_id) supply_locator,
  xxen_util.meaning(decode(bic.implementation_date,null,2,1),'SYS_YES_NO',700) component_implemented_flag,
  bic.implementation_date component_implementation_date,
  xxen_util.display_flexfield_context(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category) component_attribute_category,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE1',bic.rowid) bom_comp_attribute1,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE2',bic.rowid) bom_comp_attribute2,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE3',bic.rowid) bom_comp_attribute3,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE4',bic.rowid) bom_comp_attribute4,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE5',bic.rowid) bom_comp_attribute5,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE6',bic.rowid) bom_comp_attribute6,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE7',bic.rowid) bom_comp_attribute7,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE8',bic.rowid) bom_comp_attribute8,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE9',bic.rowid) bom_comp_attribute9,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE10',bic.rowid) bom_comp_attribute10,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE11',bic.rowid) bom_comp_attribute11,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE12',bic.rowid) bom_comp_attribute12,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE13',bic.rowid) bom_comp_attribute13,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE14',bic.rowid) bom_comp_attribute14,
  xxen_util.display_flexfield_value(702,'BOM_INVENTORY_COMPONENTS',bic.attribute_category,'ATTRIBUTE15',bic.rowid) bom_comp_attribute15,
  --
  bom_subst.substitute_item,
  bom_subst.substitute_description,
  bom_subst.substitute_quantity,
  bom_subst.substitute_inverse_quantity,
  bom_subst.subst_integer_requirements,
  bom_subst.substitute_attribute_category,
  bom_subst.bom_sub_attribute1,
  bom_subst.bom_sub_attribute2,
  bom_subst.bom_sub_attribute3,
  bom_subst.bom_sub_attribute4,
  bom_subst.bom_sub_attribute5,
  bom_subst.bom_sub_attribute6,
  bom_subst.bom_sub_attribute7,
  bom_subst.bom_sub_attribute8,
  bom_subst.bom_sub_attribute9,
  bom_subst.bom_sub_attribute10,
  bom_subst.bom_sub_attribute11,
  bom_subst.bom_sub_attribute12,
  bom_subst.bom_sub_attribute13,
  bom_subst.bom_sub_attribute14,
  bom_subst.bom_sub_attribute15,
  --
  bbom.bill_sequence_id,
  bbom.organization_id,
  bbom.assembly_item_id,
  bic.component_sequence_id,
  bic.component_item_id,
  bom_subst.substitute_component_id
 from
  (select /*+ materialize */
   distinct
   xm.organization_code,
   xm.assembly_item,
   xm.alternate_bom,
   (select mp.organization_id from mtl_parameters mp where mp.organization_code=xm.organization_code) inv_org_id,
   (select msik.inventory_item_id from mtl_parameters mp,mtl_system_items_kfv msik where mp.organization_code=xm.organization_code and msik.organization_id = mp.organization_id and msik.concatenated_segments = xm.assembly_item) bom_item_id
   from
   xxen_bom_bill_of_materi_1523_u xm
  ) xm,
  bom_bill_of_materials  bbom,
  bom_inventory_components bic,
  mtl_system_items_kfv msik,
  bom_subst
 where
  xm.inv_org_id = bbom.organization_id and
  xm.bom_item_id = bbom.assembly_item_id and
  nvl(xm.alternate_bom,' ') = nvl(bbom.alternate_bom_designator,' ') and
  --
  bbom.common_bill_sequence_id = bic.bill_sequence_id and
  --
  &lp_effective_display_clause1
  &lp_effective_display_clause2
  --
  nvl(bic.eco_for_production,2) = 2 and
  bbom.organization_id = msik.organization_id and
  bic.component_item_id = msik.inventory_item_id and
  --
  bic.component_sequence_id = bom_subst.component_sequence_id (+)
)
--
-- Main Query Starts Here
select /*+ push_pred(att) */
 --process--
 null action_,
 null status_,
 null message_,
 null request_id_,
 null modified_columns_,
 :p_upload_mode upload_mode,
 :p_enable_attrs_update enable_attrs_update,
 --
 z.organization_code,
 z.assembly_item,
 z.assembly_description,
 z.bill_comment,
 z.alternate_bom,
 z.bill_implementation_date,
 z.bill_implemented_flag,
 z.common_bill_flag,
 z.effectivity_control,
 z.effectivity_control_code,
 z.bill_attribute_category,
 z.bom_bill_attribute1,
 z.bom_bill_attribute2,
 z.bom_bill_attribute3,
 z.bom_bill_attribute4,
 z.bom_bill_attribute5,
 z.bom_bill_attribute6,
 z.bom_bill_attribute7,
 z.bom_bill_attribute8,
 z.bom_bill_attribute9,
 z.bom_bill_attribute10,
 z.bom_bill_attribute11,
 z.bom_bill_attribute12,
 z.bom_bill_attribute13,
 z.bom_bill_attribute14,
 z.bom_bill_attribute15,
 --
 z.item_seq,
 z.operation_seq operation_seq_old,
 z.operation_seq,
 z.component_item,
 z.component_description,
 z.component_quantity,
 z.inverse_quantity,
 z.date_effective_from date_effective_from_old,
 z.date_effective_from,
 z.date_effective_to,
 z.end_item_unit_number_from end_item_unit_number_from_old,
 z.end_item_unit_number_from,
 z.end_item_unit_number_to,
 z.basis_type,
 z.basis,
 z.planning_percent,
 z.yield,
 z.enforce_integer_quantity,
 z.include_in_cost_rollup,
 z.supply_type,
 z.supply_subinventory,
 z.supply_locator,
 z.component_implemented_flag,
 z.component_implementation_date,
 z.component_attribute_category,
 z.bom_comp_attribute1,
 z.bom_comp_attribute2,
 z.bom_comp_attribute3,
 z.bom_comp_attribute4,
 z.bom_comp_attribute5,
 z.bom_comp_attribute6,
 z.bom_comp_attribute7,
 z.bom_comp_attribute8,
 z.bom_comp_attribute9,
 z.bom_comp_attribute10,
 z.bom_comp_attribute11,
 z.bom_comp_attribute12,
 z.bom_comp_attribute13,
 z.bom_comp_attribute14,
 z.bom_comp_attribute15,
 --
 z.substitute_item substitute_item_old,
 z.substitute_item,
 z.substitute_description,
 z.substitute_quantity,
 z.substitute_inverse_quantity,
 z.subst_integer_requirements,
 z.substitute_attribute_category,
 z.bom_sub_attribute1,
 z.bom_sub_attribute2,
 z.bom_sub_attribute3,
 z.bom_sub_attribute4,
 z.bom_sub_attribute5,
 z.bom_sub_attribute6,
 z.bom_sub_attribute7,
 z.bom_sub_attribute8,
 z.bom_sub_attribute9,
 z.bom_sub_attribute10,
 z.bom_sub_attribute11,
 z.bom_sub_attribute12,
 z.bom_sub_attribute13,
 z.bom_sub_attribute14,
 z.bom_sub_attribute15,
 --
 z.bill_sequence_id,
 z.organization_id,
 z.assembly_item_id,
 z.component_sequence_id,
 z.component_item_id,
 z.substitute_component_id,
 :p_assembly_type assembly_type,
 to_char(null) row_id,
 xxen_util.meaning(decode(att.entity_name,'BOM_BILL_OF_MATERIALS','2','BOM_COMPONENTS_B','4'),'BOM_DELETE_ENTITY_TYPE',700) attachment_level_,
 att.attachment_category_,
 att.attachment_title_,
 att.attachment_description_,
 att.attachment_type_,
 att.attachment_content_,
 att.attachment_file_id_,
 att.attachment_id_,
 to_number(null) upload_row
from
(
--the first row of a component, or of a bill without components, once per attachment, and the bill's first row once more per bill attachment
select /*+ no_merge */
x.*,
rowgen.column_value attachment_pass,
case
when x.component_sequence_id is null or rowgen.column_value=2 then 'BOM_BILL_OF_MATERIALS'
when x.component_row=1 then 'BOM_COMPONENTS_B'
end attachment_entity,
to_char(case when x.component_sequence_id is null or rowgen.column_value=2 then x.bill_sequence_id when x.component_row=1 then x.component_sequence_id end) attachment_pk1
from
(
select /*+ push_pred(bom_subst) */
bom.*,
bom_subst.substitute_item,
bom_subst.substitute_description,
bom_subst.substitute_quantity,
bom_subst.substitute_inverse_quantity,
bom_subst.subst_integer_requirements,
bom_subst.substitute_attribute_category,
bom_subst.bom_sub_attribute1,
bom_subst.bom_sub_attribute2,
bom_subst.bom_sub_attribute3,
bom_subst.bom_sub_attribute4,
bom_subst.bom_sub_attribute5,
bom_subst.bom_sub_attribute6,
bom_subst.bom_sub_attribute7,
bom_subst.bom_sub_attribute8,
bom_subst.bom_sub_attribute9,
bom_subst.bom_sub_attribute10,
bom_subst.bom_sub_attribute11,
bom_subst.bom_sub_attribute12,
bom_subst.bom_sub_attribute13,
bom_subst.bom_sub_attribute14,
bom_subst.bom_sub_attribute15,
bom_subst.substitute_component_id,
row_number() over (partition by bom.bill_sequence_id order by bom.operation_seq,bom.item_seq,bom.component_item,bom_subst.substitute_item) bill_row,
row_number() over (partition by bom.component_sequence_id order by bom_subst.substitute_item) component_row
from
bom,
bom_subst
where
:p_display_option = :p_display_option and
 nvl(:p_restrict_org,'?') = nvl(:p_restrict_org,'?') and
 bom.component_sequence_id = bom_subst.component_sequence_id (+)
) x,
table(xxen_util.rowgen(case when :p_show_attachments='Y' and x.bill_row=1 and x.component_sequence_id is not null then 2 else 1 end)) rowgen
) z,
(
select /*+ leading(fad) use_nl(fd fdt fddv fdcuv faf fdc) */
fad.entity_name,
fad.pk1_value,
fdcuv.user_name attachment_category_,
fdt.title attachment_title_,
fdt.description attachment_description_,
fddv.user_name attachment_type_,
case fddv.name
when 'SHORT_TEXT' then (select fdst.short_text from fnd_documents_short_text fdst where nvl(fd.media_id,fdt.media_id)=fdst.media_id)
when 'WEB_PAGE' then fd.url
when 'FILE' then (select fl.file_name from fnd_lobs fl where nvl(fd.media_id,fdt.media_id)=fl.file_id)
end attachment_content_,
decode(fddv.name,'FILE',nvl(fd.media_id,fdt.media_id)) attachment_file_id_,
fad.attached_document_id attachment_id_
from
fnd_attached_documents fad,
fnd_documents fd,
fnd_documents_tl fdt,
fnd_document_datatypes_vl fddv,
fnd_doc_category_usages_vl fdcuv,
fnd_attachment_functions faf,
fnd_document_categories fdc
where
:p_show_attachments='Y' and
fad.entity_name in ('BOM_BILL_OF_MATERIALS','BOM_COMPONENTS_B') and
fad.document_id=fd.document_id and
fd.document_id=fdt.document_id and
fdt.language=userenv('lang') and
fd.datatype_id=fddv.datatype_id and
fddv.name in ('SHORT_TEXT','WEB_PAGE','FILE') and
fd.category_id=fdcuv.category_id and
fdcuv.attachment_function_id=faf.attachment_function_id and
faf.function_name=decode(:p_assembly_type,2,'ENG_BOMFDBOM','BOM_BOMFDBOM') and
faf.function_type='F' and
fdcuv.category_id=fdc.category_id and
nvl(fdc.start_date_active,sysdate-1)<=sysdate and
nvl(fdc.end_date_active,sysdate+1)>sysdate
) att
where
z.attachment_entity=att.entity_name(+) and
z.attachment_pk1=att.pk1_value(+) and
(z.attachment_pass=1 or att.entity_name is not null)
