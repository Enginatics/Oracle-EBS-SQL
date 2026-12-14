---
layout: default
last_modified_at: 2026-12-14
title: 'OPM Recipe Upload | Oracle EBS SQL Report'
description: 'Creates and updates Oracle Process Manufacturing recipes and their details. Every row carries a Row Type, and the recipe key (Organization Code, Recipe…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Enginatics, R12 only, Upload, OPM, Recipe, mtl_parameters, fm_form_mst_b, gmd_routings_b'
permalink: /OPM%20Recipe%20Upload/
report_name: 'OPM Recipe Upload'
report_web_name: opm-recipe-upload
---

# OPM Recipe Upload – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/opm-recipe-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload).

## Overview
Creates and updates Oracle Process Manufacturing recipes and their details. Every row carries a Row Type, and the recipe key (Organization Code, Recipe, Recipe Version) repeats on all rows of a recipe; keep the rows of one recipe together.

Recipe: the header with formula, routing, recipe type, process loss, yield and owner. A new recipe needs this row and is created in status New.
Validity Rule: a validity rule for a product, with its use, organization, quantities and dates.
Routing Step: the recipe's own step quantity and yield for a routing step.
Step Material: the association of a formula line with a routing step, with transfer quantity and delays.
Process Loss: the process loss of the recipe in an organization.
Customer: a customer the recipe is used for.
Org Operation: the activity factor of an operation activity in an organization.
Org Resource: the usage, process quantity, capacities and process parameters of an operation resource in an organization.

Sub Organization Code is required on Process Loss, Org Operation and Org Resource rows. Each template shows the columns of one row type.

As in the Recipes window, the rows of an existing recipe are rejected while its status does not allow changes (Request Approval, On Hold, Frozen, Obsolete/Archived) or it is marked for purge. The download leaves such recipes out unless Include Non-Updatable Recipes is Yes.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Upload Mode, Organization Code, Include Non-Updatable Recipes, Recipe Status, Recipe

## Oracle EBS Tables Used
[mtl_parameters](https://www.enginatics.com/library/?pg=1&find=mtl_parameters&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [fm_form_mst_b](https://www.enginatics.com/library/?pg=1&find=fm_form_mst_b&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [gmd_routings_b](https://www.enginatics.com/library/?pg=1&find=gmd_routings_b&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [gmd_status_vl](https://www.enginatics.com/library/?pg=1&find=gmd_status_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [fnd_user](https://www.enginatics.com/library/?pg=1&find=fnd_user&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [gmd_recipes_vl](https://www.enginatics.com/library/?pg=1&find=gmd_recipes_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [xxen_report_org_access](https://www.enginatics.com/library/?pg=1&find=xxen_report_org_access&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [mtl_system_items_vl](https://www.enginatics.com/library/?pg=1&find=mtl_system_items_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [gmd_recipe_validity_rules](https://www.enginatics.com/library/?pg=1&find=gmd_recipe_validity_rules&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [gmd_operations_vl](https://www.enginatics.com/library/?pg=1&find=gmd_operations_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [fm_rout_dtl](https://www.enginatics.com/library/?pg=1&find=fm_rout_dtl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [gmd_recipe_routing_steps](https://www.enginatics.com/library/?pg=1&find=gmd_recipe_routing_steps&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [fm_matl_dtl](https://www.enginatics.com/library/?pg=1&find=fm_matl_dtl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [gmd_recipe_step_materials](https://www.enginatics.com/library/?pg=1&find=gmd_recipe_step_materials&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [gmd_recipe_process_loss](https://www.enginatics.com/library/?pg=1&find=gmd_recipe_process_loss&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [hz_cust_accounts](https://www.enginatics.com/library/?pg=1&find=hz_cust_accounts&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [gmd_recipe_customers](https://www.enginatics.com/library/?pg=1&find=gmd_recipe_customers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [gmd_recipe_orgn_activities](https://www.enginatics.com/library/?pg=1&find=gmd_recipe_orgn_activities&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [gmd_operation_activities](https://www.enginatics.com/library/?pg=1&find=gmd_operation_activities&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [gmd_recipe_orgn_resources](https://www.enginatics.com/library/?pg=1&find=gmd_recipe_orgn_resources&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [gmd_recipes_b](https://www.enginatics.com/library/?pg=1&find=gmd_recipes_b&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [gmd_status_b](https://www.enginatics.com/library/?pg=1&find=gmd_status_b&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [R12 only](https://www.enginatics.com/library/?pg=1&category%5B%5D=R12%20only&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload), [Upload](https://www.enginatics.com/library/?pg=1&category%5B%5D=Upload&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload)

## Related Reports
[OPM Recipe Details](/OPM%20Recipe%20Details/ "OPM Recipe Details Oracle EBS SQL Report"), [CAC Inventory Organization Summary](/CAC%20Inventory%20Organization%20Summary/ "CAC Inventory Organization Summary Oracle EBS SQL Report"), [OPM Formula Where-Used](/OPM%20Formula%20Where-Used/ "OPM Formula Where-Used Oracle EBS SQL Report"), [OPM Formula Upload](/OPM%20Formula%20Upload/ "OPM Formula Upload Oracle EBS SQL Report"), [CAC OPM Costed Formula](/CAC%20OPM%20Costed%20Formula/ "CAC OPM Costed Formula Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/OPM%20Recipe%20Upload/OPM%20Recipe%20Upload.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [Example](https://www.enginatics.com/example/opm-recipe-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload) |
| Blitz Report™ XML Import | [OPM_Recipe_Upload.xml](https://www.enginatics.com/xml/opm-recipe-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload) |
| SQL Source | [OPM Recipe Upload.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/OPM%20Recipe%20Upload/OPM%20Recipe%20Upload.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/opm-recipe-upload/](https://www.enginatics.com/reports/opm-recipe-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload) |

## Case Study & Technical Analysis: OPM Recipe Upload

### Executive Summary
The OPM Recipe Upload maintains process manufacturing recipes in Oracle Process Manufacturing (OPM), the Recipe Management structure that defines how a product is made. A recipe is downloaded as a multi-row structure covering the recipe header, validity rules, routing steps, step materials, process losses, customers, organisation activities and organisation resources, and each row is typed so that the user can see which part of the recipe it belongs to.
### Business Challenge
*   **Complex recipe structure:** A recipe spans a header, validity rules, steps, materials, losses and resources, and keying each part in the form is slow and error prone.
*   **Versioning and validity:** Products are made by a recipe under specific validity rules, such as organisation, quantity range and dates, and those rules must be correct for each product.
*   **Customer-specific and organisation-specific data:** Some recipes apply to particular customers or organisations, and the upload must maintain those links.

### The Solution
*   **Typed rows:** Each row carries a row type of Recipe, Validity Rule, Routing Step, Step Material, Process Loss, Customer, Org Operation or Org Resource, so the file reads as the recipe's structure.
*   **Recipe header detail:** The header returns organisation, recipe number and version, formula, routing, status, yield, process loss, owner and flexfield values.
*   **Validity rule detail:** Each validity rule shows its use, product, revision, preference, standard, minimum and maximum quantities, detail unit of measure and effective dates.
*   **Step and material detail:** Routing steps show the operation and version, step quantity and yield, and step materials show the item, line type and transfer and delay values.

### Technical Architecture (High Level)
#### Primary Tables
*   `GMD_RECIPES_VL`: the recipe header, used as the root of every row type.
*   `GMD_RECIPE_VALIDITY_RULES`: the validity rules that define where and how a recipe applies.
*   `GMD_RECIPE_ROUTING_STEPS`: the recipe's routing steps with step quantity and operation yield.
*   `GMD_RECIPE_STEP_MATERIALS`: the materials consumed or produced in each step.
*   `GMD_RECIPE_PROCESS_LOSS`: the process loss definitions for the recipe.
*   `GMD_RECIPE_CUSTOMERS`: the customers associated with the recipe.
*   `GMD_RECIPE_ORGN_ACTIVITIES` and `GMD_RECIPE_ORGN_RESOURCES`: the organisation-level activities and resources of the recipe.
*   `GMD_OPERATIONS_VL` and `GMD_OPERATION_ACTIVITIES`: the operations and their activities.
*   `FM_FORM_MST_B`, `FM_ROUT_DTL` and `FM_MATL_DTL`: the formula, routing detail and formula material lines the recipe is built from.
*   `MTL_PARAMETERS`, `MTL_SYSTEM_ITEMS_VL` and `HZ_CUST_ACCOUNTS`: the organisation, item and customer references.
*   `ORG_ACCESS_VIEW`: the organisations accessible to the current responsibility.

#### Logical Relationships
1. Each recipe in `GMD_RECIPES_VL` links to its owner organisation in `MTL_PARAMETERS`, and only recipes not marked for deletion are returned.
2. Validity rules join to the recipe on the recipe identifier and to `MTL_SYSTEM_ITEMS_VL` for the product.
3. Routing steps join `FM_ROUT_DTL` to the recipe's routing and then to `GMD_RECIPE_ROUTING_STEPS` on the routing step identifier.
4. Step materials join to the recipe and to the routing step, and their item is resolved through `FM_MATL_DTL` and `MTL_SYSTEM_ITEMS_VL`.
5. Process losses, customers and organisation activities join to the recipe, with activities linked to `GMD_OPERATION_ACTIVITIES` by operation line.
6. Organisation resources join to the recipe and the operation activity in the same way as activities.
7. The row types are combined with `union all` and ordered by recipe, version, row type, step, product and validity rule.

### Parameters & Filtering
*   **Upload Mode:** Chooses whether the file is used to create or update recipes. Every row type is returned only when the mode includes update.
*   **Organization Code:** Restricts the recipes to one owner organisation.
*   **Recipe:** Restricts the recipes to one recipe number.

### Performance & Optimization
*   **Organisation access filter:** Each branch of the union is restricted to owner organisations in `ORG_ACCESS_VIEW` for the current responsibility, so recipes outside the user's access are not read.
*   **Mode check first:** The condition on the upload mode is applied to every branch, so downloads that do not require the detail rows return only the header rows.

### FAQ
**Q: How do I download a recipe with its routing steps and materials in OPM?**
A: Set the Recipe and Organization Code parameters and run the report in update mode. The Routing Step and Step Material rows show each step and its materials.

**Q: What does a Validity Rule row represent?**
A: A validity rule defines the product, organisation, quantity range, revision and effective dates for which a recipe applies, and each one is a separate row under its recipe.

**Q: Which columns identify the step a material belongs to?**
A: The step column holds the routing step number, and the material rows carry the same recipe and routing step identifiers.

---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=opm-recipe-upload)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
