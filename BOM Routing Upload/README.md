---
layout: default
last_modified_at: 2026-12-28
title: 'BOM Routing Upload | Oracle EBS SQL Report'
description: 'Creates and updates manufacturing or, with Assembly Type Engineering, engineering routings - standard, flow and lot based (network) routings - through the…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Enginatics, Upload, BOM, Routing, bom_operational_routings, bom_operation_sequences, mtl_item_locations_kfv'
permalink: /BOM%20Routing%20Upload/
report_name: 'BOM Routing Upload'
report_web_name: bom-routing-upload
---

# BOM Routing Upload – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/bom-routing-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload).

## Overview
Creates and updates manufacturing or, with Assembly Type Engineering, engineering routings - standard, flow and lot based (network) routings - through the Oracle routing business object API: routing headers, revisions, operations, operation resources, substitute resources and the operation network of lot based routings.

Each row holds one operation resource, substitute resource or network link, with the routing and operation columns repeated on every row of the routing.

Set Delete Routing, Delete Revision, Delete Operation, Delete Resource or Delete Network Link to remove that record. Routings and operations are deleted through delete groups, as in the Delete Groups form.

Common Routing Item assigns a common routing to a routing that has no operations of its own; the Common Routing Assignments template downloads and uploads these assignments.

With End Date Matching Op Seq? set to Yes, creating an operation end-dates the active operation with the same sequence number.

The attachment columns attach a file, a short text or a web page to the operation of the row, or to the routing on a row without an operation or with Attachment Level Routing. They are in the All Columns excluding DFFs template and in the (with attachment) variant of the Standard, Flow, Lot Based and Routing Headers Only templates. A downloaded attachment is updated in place, its category, title and description included. On any other row a short text or web page replaces the one of the same Attachment Category and Attachment Title, or Attachment Description where no title is given. Enter the Attachment Category, the Attachment Type and, in Attachment Content, the text, the web address or the file; for a file, click Upload Attachments before uploading.

Show Attachments downloads the short text, web page and file attachments: an operation's attachments in its first row, repeated once per attachment, and the routing's attachments in further copies of the routing's first row, or in its only row where it has no operations.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Upload Mode, End Date Matching Op Seq?, Assembly Type, Routing Type, Organization Code, Item, Item From, Item To, Alternate, Revision, Effective Date, Display, Implemented Only, Common Routing Assignments, Show Operations, Show Resources, Show Substitute Resources, Routings With Substibutes Only, Show Networks, Routings With Networks Only, Show Attachments

## Oracle EBS Tables Used
[bom_operational_routings](https://www.enginatics.com/library/?pg=1&find=bom_operational_routings&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [bom_operation_sequences](https://www.enginatics.com/library/?pg=1&find=bom_operation_sequences&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [mtl_item_locations_kfv](https://www.enginatics.com/library/?pg=1&find=mtl_item_locations_kfv&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [mtl_system_items_vl](https://www.enginatics.com/library/?pg=1&find=mtl_system_items_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [mtl_rtg_item_revisions](https://www.enginatics.com/library/?pg=1&find=mtl_rtg_item_revisions&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [bom_department_resources](https://www.enginatics.com/library/?pg=1&find=bom_department_resources&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [bom_setup_types](https://www.enginatics.com/library/?pg=1&find=bom_setup_types&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [cst_activities_val_v](https://www.enginatics.com/library/?pg=1&find=cst_activities_val_v&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [mtl_parameters](https://www.enginatics.com/library/?pg=1&find=mtl_parameters&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [wip_lines](https://www.enginatics.com/library/?pg=1&find=wip_lines&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [bom_departments](https://www.enginatics.com/library/?pg=1&find=bom_departments&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [bom_standard_operations](https://www.enginatics.com/library/?pg=1&find=bom_standard_operations&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [bom_operation_resources](https://www.enginatics.com/library/?pg=1&find=bom_operation_resources&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [bom_resources](https://www.enginatics.com/library/?pg=1&find=bom_resources&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [bom_sub_operation_resources](https://www.enginatics.com/library/?pg=1&find=bom_sub_operation_resources&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [bom_operation_networks](https://www.enginatics.com/library/?pg=1&find=bom_operation_networks&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [fnd_documents_short_text](https://www.enginatics.com/library/?pg=1&find=fnd_documents_short_text&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [fnd_lobs](https://www.enginatics.com/library/?pg=1&find=fnd_lobs&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [fnd_attached_documents](https://www.enginatics.com/library/?pg=1&find=fnd_attached_documents&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [fnd_documents](https://www.enginatics.com/library/?pg=1&find=fnd_documents&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [fnd_documents_tl](https://www.enginatics.com/library/?pg=1&find=fnd_documents_tl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [fnd_document_datatypes_vl](https://www.enginatics.com/library/?pg=1&find=fnd_document_datatypes_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [fnd_doc_category_usages_vl](https://www.enginatics.com/library/?pg=1&find=fnd_doc_category_usages_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [fnd_attachment_functions](https://www.enginatics.com/library/?pg=1&find=fnd_attachment_functions&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [fnd_document_categories](https://www.enginatics.com/library/?pg=1&find=fnd_document_categories&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload), [Upload](https://www.enginatics.com/library/?pg=1&category%5B%5D=Upload&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload)

## Related Reports
[BOM Routings](/BOM%20Routings/ "BOM Routings Oracle EBS SQL Report"), [CAC Item Cost & Routing](/CAC%20Item%20Cost%20-%20Routing/ "CAC Item Cost & Routing Oracle EBS SQL Report"), [GL Account Analysis](/GL%20Account%20Analysis/ "GL Account Analysis Oracle EBS SQL Report"), [CAC Manufacturing Variance](/CAC%20Manufacturing%20Variance/ "CAC Manufacturing Variance Oracle EBS SQL Report"), [GL Account Analysis (Drilldown) (with inventory and WIP)](/GL%20Account%20Analysis%20%28Drilldown%29%20%28with%20inventory%20and%20WIP%29/ "GL Account Analysis (Drilldown) (with inventory and WIP) Oracle EBS SQL Report"), [WIP Job Upload](/WIP%20Job%20Upload/ "WIP Job Upload Oracle EBS SQL Report"), [CAC Last Standard Item Cost](/CAC%20Last%20Standard%20Item%20Cost/ "CAC Last Standard Item Cost Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/BOM%20Routing%20Upload/BOM%20Routing%20Upload.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [Example](https://www.enginatics.com/example/bom-routing-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload) |
| Blitz Report™ XML Import | [BOM_Routing_Upload.xml](https://www.enginatics.com/xml/bom-routing-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload) |
| SQL Source | [BOM Routing Upload.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/BOM%20Routing%20Upload/BOM%20Routing%20Upload.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/bom-routing-upload/](https://www.enginatics.com/reports/bom-routing-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload) |

## Case Study & Technical Analysis: BOM Routing Upload

### Executive Summary
This upload maintains manufacturing routings in Oracle Bills of Material. It downloads the existing routings of an organization, with their operations, departments, resources, substitute resources and operation networks, and lets a planner or process engineer create, correct, or delete them in a spreadsheet before uploading the changes. It covers Standard, Flow and Lot Based (network) routings, and it can also upload Common Routing Assignments. Manufacturing engineering and planning teams use it when routings are created from a template, when resource usage rates change, or when a large number of items need the same operation sequence.

### Business Challenge
*   **Routing data is deep:** A routing is a header, several operations, each with departments and resources, plus substitute resources and network links, which is hard to maintain through the forms one record at a time.
*   **Effectivity by revision:** Routing revisions carry effectivity dates, and the correct revision must be matched to the planning date.

### The Solution
*   Downloads routings for one organization, filtered by assembly type, routing type, item, alternate, revision and effective date, using the same effectivity rule as the Bills of Material forms.
*   Returns each operation with its department, standard operation code, count point, backflush, yield, labour and machine times, and the flexfield values of the routing, revision, operation and resource.
*   Adds the substitute resources and the operation networks as separate sets of rows, shown only when the corresponding Show options are set.
*   Provides delete flags for routings, revisions, operations, resources and network links, so that the upload can remove rows that are no longer needed.

### Technical Architecture (High Level)
#### Primary Tables
*   `BOM_OPERATIONAL_ROUTINGS`: the routing header, with its assembly item, routing type, alternate, completion data and common routing assignment.
*   `MTL_RTG_ITEM_REVISIONS`: the routing revisions and their effectivity and implementation dates.
*   `BOM_OPERATION_SEQUENCES`: the operations of a routing, with effectivity and disable dates, yields and times.
*   `BOM_STANDARD_OPERATIONS` and `BOM_DEPARTMENTS`: the operation code and the department of each operation.
*   `BOM_OPERATION_RESOURCES` and `BOM_RESOURCES`: the resources of each operation, with usage rate, basis and scheduling.
*   `BOM_SUB_OPERATION_RESOURCES`: the substitute resources of an operation.
*   `BOM_OPERATION_NETWORKS`: the transitions between operations in a network routing.
*   `MTL_SYSTEM_ITEMS_VL`, `MTL_PARAMETERS`, `MTL_ITEM_LOCATIONS_KFV`, `WIP_LINES`, `BOM_DEPARTMENT_RESOURCES`, `BOM_SETUP_TYPES` and `CST_ACTIVITIES_VAL_V`: the item, organization, completion locator, production line, department availability, setup and activity reference data.

#### Logical Relationships
1. `MTL_PARAMETERS` and `MTL_SYSTEM_ITEMS_VL` restrict the rows to one organization and to BOM-enabled items that are not EAM maintenance items.
2. `BOM_OPERATIONAL_ROUTINGS` is joined to the item and to the production line in `WIP_LINES`.
3. `MTL_RTG_ITEM_REVISIONS` is matched to the routing on item and organization, with the revision whose effectivity date is the latest on or before the effective date.
4. `BOM_OPERATION_SEQUENCES` is joined to the routing on routing sequence, and to `BOM_STANDARD_OPERATIONS` and `BOM_DEPARTMENTS`.
5. The resource branch joins `BOM_OPERATION_RESOURCES` to `BOM_RESOURCES`, the substitute branch joins `BOM_SUB_OPERATION_RESOURCES`, and the network branch joins `BOM_OPERATION_NETWORKS` to a second operation sequence for the target operation.
6. The three branches are combined with UNION ALL, so resources, substitute resources and networks each appear as their own rows.

### Parameters & Filtering
*   **Upload Mode:** selects create only, or create and update with the existing routings downloaded.
*   **Routing Type:** selects Standard, Flow or Lot Based routings.
*   **Organization Code**, **Item**, **Item From** and **Item To:** limit the routings to an organization and item range.
*   **Alternate** and **Revision:** select an alternate routing and a specific revision.
*   **Effective Date:** sets the date used to choose the routing revision and the operations that are current.
*   **Display** and **Implemented Only:** choose All, Current or Future and Current operations, and whether only implemented operations are shown.
*   **Show Operations**, **Show Resources**, **Show Substitute Resources** and **Show Networks:** control which levels of the routing are included.
*   **Routings With Substitutes Only** and **Routings With Networks Only:** limit the download to routings that have those structures.

### Performance & Optimization
*   The revision is selected through a correlated maximum effectivity date, which avoids returning every revision of the item to the report.
*   The operation join is driven by the Show Operations flag through a decode on the routing identifier, so operations are attached only when that flag is Y.

### FAQ
**Q: How do I download the routings of one item for correction?**
A: Enter the Organization Code and the Item, and set Show Operations, Show Resources and Show Substitute Resources to Yes. Edit the rows and upload with Create, Update.

**Q: Which revision does the download show?**
A: The revision whose effectivity date is the latest on or before the Effective Date, or the earliest revision when none is on or before that date.

---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-routing-upload)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
