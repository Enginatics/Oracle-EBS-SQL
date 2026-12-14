/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: INV Customer Item and Cross Reference Upload
-- Description: Creates and updates customer items and their cross references to inventory items, as the Customer Items and Customer Item Cross References forms do.
-- A row holds one cross reference. The customer item columns repeat on each cross reference row of a customer item and are applied from the first of them. A row without Item and Rank maintains the customer item only.
-- As in the forms, the cross references are those of the item master organization of the inventory organization that the upload is run for, and the containers of a new customer item belong to it.
-- Customer, Definition Level, Address Category and Site Number identify a customer item and cannot be changed afterwards. Site Number is the address of a customer item defined at Address level.
-- Nothing can be deleted, as in the forms: clear Customer Item Active or Cross Reference Active instead. A customer item can only be inactivated once all its cross references are inactive, and the cross references of an inactive customer item cannot be changed.
-- A Model must exist before the rows that refer to it are uploaded.
-- Excel Example Output: https://www.enginatics.com/example/inv-customer-item-and-cross-reference-upload/
-- Library Link: https://www.enginatics.com/reports/inv-customer-item-and-cross-reference-upload/
-- Run Report: https://demo.enginatics.com/

select
null action_,
null status_,
null message_,
null modified_columns_,
hp.party_name customer_name,
hca.account_number customer_number,
xxen_util.meaning(mci.item_definition_level,'INV_ITEM_DEFINITION_LEVEL',700) definition_level,
decode(mci.item_definition_level,'2',xxen_util.meaning(mci.customer_category_code,'ADDRESS_CATEGORY',222)) address_category,
decode(mci.item_definition_level,'3',hps.party_site_number||
case when (select count(*) from hz_cust_acct_sites_all hcasa2 where hcasa.cust_account_id=hcasa2.cust_account_id and hcasa.party_site_id=hcasa2.party_site_id)>1 then
' ('||(select haouv.name from hr_all_organization_units_vl haouv where hcasa.org_id=haouv.organization_id)||')'
end) site_number,
decode(mci.item_definition_level,'3',arp_addr_pkg.format_address(hl.address_style,hl.address1,hl.address2,hl.address3,hl.address4,hl.city,hl.county,hl.state,hl.province,hl.postal_code,ftv.territory_short_name)) address,
mci.customer_item_number customer_item,
mci.customer_item_desc customer_item_description,
mci_m.customer_item_number||
case when (select count(*) from mtl_customer_items mci2 where mci_m.customer_id=mci2.customer_id and mci_m.customer_item_number=mci2.customer_item_number)>1 then
' ('||xxen_util.meaning(mci_m.item_definition_level,'INV_ITEM_DEFINITION_LEVEL',700)||
decode(mci_m.item_definition_level,'2',': '||xxen_util.meaning(mci_m.customer_category_code,'ADDRESS_CATEGORY',222),'3',': '||(select hps2.party_site_number from hz_cust_acct_sites_all hcasa2, hz_party_sites hps2 where mci_m.address_id=hcasa2.cust_acct_site_id and hcasa2.party_site_id=hps2.party_site_id))||')'
end model,
mcc.commodity_code,
mcc.description commodity_description,
msiv_mc.concatenated_segments master_container,
msiv_dc.concatenated_segments detail_container,
mci.min_fill_percentage,
xxen_util.yes(mci.dep_plan_required_flag) departure_plan_required,
xxen_util.yes(mci.dep_plan_prior_bld_flag) departure_plan_before_build,
mci.demand_tolerance_positive,
mci.demand_tolerance_negative,
xxen_util.yes(decode(mci.inactive_flag,'N','Y')) customer_item_active,
xxen_util.display_flexfield_context(401,'MTL_CUSTOMER_ITEMS',mci.attribute_category) ci_attribute_category,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEMS',mci.attribute_category,'ATTRIBUTE1',mci.rowid,mci.attribute1) ci_attribute1,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEMS',mci.attribute_category,'ATTRIBUTE2',mci.rowid,mci.attribute2) ci_attribute2,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEMS',mci.attribute_category,'ATTRIBUTE3',mci.rowid,mci.attribute3) ci_attribute3,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEMS',mci.attribute_category,'ATTRIBUTE4',mci.rowid,mci.attribute4) ci_attribute4,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEMS',mci.attribute_category,'ATTRIBUTE5',mci.rowid,mci.attribute5) ci_attribute5,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEMS',mci.attribute_category,'ATTRIBUTE6',mci.rowid,mci.attribute6) ci_attribute6,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEMS',mci.attribute_category,'ATTRIBUTE7',mci.rowid,mci.attribute7) ci_attribute7,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEMS',mci.attribute_category,'ATTRIBUTE8',mci.rowid,mci.attribute8) ci_attribute8,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEMS',mci.attribute_category,'ATTRIBUTE9',mci.rowid,mci.attribute9) ci_attribute9,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEMS',mci.attribute_category,'ATTRIBUTE10',mci.rowid,mci.attribute10) ci_attribute10,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEMS',mci.attribute_category,'ATTRIBUTE11',mci.rowid,mci.attribute11) ci_attribute11,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEMS',mci.attribute_category,'ATTRIBUTE12',mci.rowid,mci.attribute12) ci_attribute12,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEMS',mci.attribute_category,'ATTRIBUTE13',mci.rowid,mci.attribute13) ci_attribute13,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEMS',mci.attribute_category,'ATTRIBUTE14',mci.rowid,mci.attribute14) ci_attribute14,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEMS',mci.attribute_category,'ATTRIBUTE15',mci.rowid,mci.attribute15) ci_attribute15,
(select mp.organization_code from mtl_parameters mp where mp.organization_id=:p_master_organization_id) master_organization,
msiv.concatenated_segments item,
msiv.description item_description,
mcix.preference_number rank,
xxen_util.yes(decode(mcix.inactive_flag,'N','Y')) cross_reference_active,
xxen_util.display_flexfield_context(401,'MTL_CUSTOMER_ITEM_XREFS',mcix.attribute_category) xref_attribute_category,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEM_XREFS',mcix.attribute_category,'ATTRIBUTE1',mcix.row_id,mcix.attribute1) xref_attribute1,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEM_XREFS',mcix.attribute_category,'ATTRIBUTE2',mcix.row_id,mcix.attribute2) xref_attribute2,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEM_XREFS',mcix.attribute_category,'ATTRIBUTE3',mcix.row_id,mcix.attribute3) xref_attribute3,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEM_XREFS',mcix.attribute_category,'ATTRIBUTE4',mcix.row_id,mcix.attribute4) xref_attribute4,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEM_XREFS',mcix.attribute_category,'ATTRIBUTE5',mcix.row_id,mcix.attribute5) xref_attribute5,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEM_XREFS',mcix.attribute_category,'ATTRIBUTE6',mcix.row_id,mcix.attribute6) xref_attribute6,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEM_XREFS',mcix.attribute_category,'ATTRIBUTE7',mcix.row_id,mcix.attribute7) xref_attribute7,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEM_XREFS',mcix.attribute_category,'ATTRIBUTE8',mcix.row_id,mcix.attribute8) xref_attribute8,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEM_XREFS',mcix.attribute_category,'ATTRIBUTE9',mcix.row_id,mcix.attribute9) xref_attribute9,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEM_XREFS',mcix.attribute_category,'ATTRIBUTE10',mcix.row_id,mcix.attribute10) xref_attribute10,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEM_XREFS',mcix.attribute_category,'ATTRIBUTE11',mcix.row_id,mcix.attribute11) xref_attribute11,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEM_XREFS',mcix.attribute_category,'ATTRIBUTE12',mcix.row_id,mcix.attribute12) xref_attribute12,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEM_XREFS',mcix.attribute_category,'ATTRIBUTE13',mcix.row_id,mcix.attribute13) xref_attribute13,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEM_XREFS',mcix.attribute_category,'ATTRIBUTE14',mcix.row_id,mcix.attribute14) xref_attribute14,
xxen_util.display_flexfield_value(401,'MTL_CUSTOMER_ITEM_XREFS',mcix.attribute_category,'ATTRIBUTE15',mcix.row_id,mcix.attribute15) xref_attribute15,
mci.customer_item_id,
null xref_row_id,
mcix.inventory_item_id orig_inventory_item_id,
to_number(null) upload_row
from
mtl_customer_items mci,
hz_cust_accounts hca,
hz_parties hp,
hz_cust_acct_sites_all hcasa,
hz_party_sites hps,
hz_locations hl,
fnd_territories_vl ftv,
mtl_commodity_codes mcc,
mtl_customer_items mci_m,
mtl_system_items_vl msiv_mc,
mtl_system_items_vl msiv_dc,
(
select
mcix.rowid row_id,
mcix.*
from
mtl_customer_item_xrefs mcix
where
:p_show_cross_references='Y' and
mcix.master_organization_id=:p_master_organization_id
) mcix,
mtl_system_items_vl msiv
where
1=1 and
mci.customer_id=hca.cust_account_id and
hca.party_id=hp.party_id and
mci.address_id=hcasa.cust_acct_site_id(+) and
hcasa.party_site_id=hps.party_site_id(+) and
hps.location_id=hl.location_id(+) and
hl.country=ftv.territory_code(+) and
mci.commodity_code_id=mcc.commodity_code_id(+) and
mci.model_customer_item_id=mci_m.customer_item_id(+) and
mci.master_container_item_id=msiv_mc.inventory_item_id(+) and
mci.container_item_org_id=msiv_mc.organization_id(+) and
mci.detail_container_item_id=msiv_dc.inventory_item_id(+) and
mci.container_item_org_id=msiv_dc.organization_id(+) and
mci.customer_item_id=mcix.customer_item_id(+) and
mcix.inventory_item_id=msiv.inventory_item_id(+) and
mcix.master_organization_id=msiv.organization_id(+)
