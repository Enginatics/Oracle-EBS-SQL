---
layout: default
last_modified_at: 2026-12-28
title: 'BOM Bill of Materials Upload | Oracle EBS SQL Report'
description: 'Report: BOM Bill of Materials Upload Description: This upload can be used to create and/or update existing standard BOMs, including - BOM Header - BOM…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Enginatics, Upload, BOM, Bill, Materials, bom_bill_of_materials, bom_inventory_components, mtl_parameters'
permalink: /BOM%20Bill%20of%20Materials%20Upload/
report_name: 'BOM Bill of Materials Upload'
report_web_name: bom-bill-of-materials-upload
---

# BOM Bill of Materials Upload – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/bom-bill-of-materials-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload).

## Overview
Report: BOM Bill of Materials Upload
Description: 
This upload can be used to create and/or update existing standard BOMs, including
- BOM Header
- BOM Components
- BOM Component Substitutes

The functionality supports the creation and update of Alternate Bills. 
The functionality does not support the creation and update of Common Bills.

Parameter Assembly Type selects manufacturing or engineering bills. Engineering bills accept engineering items as assembly and as components.

The template BOM Upload Template (with attachment) adds the attachment columns, which attach a file, a short text or a web page to the bill or, with Attachment Level Component, to the component of the row. A downloaded attachment is updated in place, its category, title and description included. On any other row a short text or web page replaces the one of the same Attachment Category and Attachment Title, or Attachment Description where no title is given. Enter the Attachment Category, the Attachment Type and, in Attachment Content, the text, the web address or the file; for a file, click Upload Attachments before uploading.

Show Attachments downloads the short text, web page and file attachments: a component's attachments in its first row, repeated once per attachment, and the bill's attachments in further copies of the bill's first row. Component attachments exist on manufacturing bills from EBS 12.2.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Upload Mode, Organization Code, Restrict Organization, Assembly Type, Assembly, Alternate BOM, Include Sub-Assemblies, Implemented Only, Display, Effective Date, Show Attachments

## Oracle EBS Tables Used
[bom_bill_of_materials](https://www.enginatics.com/library/?pg=1&find=bom_bill_of_materials&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload), [bom_inventory_components](https://www.enginatics.com/library/?pg=1&find=bom_inventory_components&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload), [mtl_parameters](https://www.enginatics.com/library/?pg=1&find=mtl_parameters&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload), [mtl_system_items_vl](https://www.enginatics.com/library/?pg=1&find=mtl_system_items_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload), [mtl_item_locations_kfv](https://www.enginatics.com/library/?pg=1&find=mtl_item_locations_kfv&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload), [bom_substitute_components](https://www.enginatics.com/library/?pg=1&find=bom_substitute_components&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload), [mtl_system_items_tl](https://www.enginatics.com/library/?pg=1&find=mtl_system_items_tl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload), [mtl_system_items_kfv](https://www.enginatics.com/library/?pg=1&find=mtl_system_items_kfv&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload), [xxen_bom_bill_of_materi_1523_u](https://www.enginatics.com/library/?pg=1&find=xxen_bom_bill_of_materi_1523_u&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload), [fnd_documents_short_text](https://www.enginatics.com/library/?pg=1&find=fnd_documents_short_text&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload), [fnd_lobs](https://www.enginatics.com/library/?pg=1&find=fnd_lobs&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload), [fnd_attached_documents](https://www.enginatics.com/library/?pg=1&find=fnd_attached_documents&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload), [fnd_documents](https://www.enginatics.com/library/?pg=1&find=fnd_documents&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload), [fnd_documents_tl](https://www.enginatics.com/library/?pg=1&find=fnd_documents_tl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload), [fnd_document_datatypes_vl](https://www.enginatics.com/library/?pg=1&find=fnd_document_datatypes_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload), [fnd_doc_category_usages_vl](https://www.enginatics.com/library/?pg=1&find=fnd_doc_category_usages_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload), [fnd_attachment_functions](https://www.enginatics.com/library/?pg=1&find=fnd_attachment_functions&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload), [fnd_document_categories](https://www.enginatics.com/library/?pg=1&find=fnd_document_categories&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload), [Upload](https://www.enginatics.com/library/?pg=1&category%5B%5D=Upload&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload)

## Related Reports
[BOM Bill of Material Structure](/BOM%20Bill%20of%20Material%20Structure/ "BOM Bill of Material Structure Oracle EBS SQL Report"), [FND Attached Documents](/FND%20Attached%20Documents/ "FND Attached Documents Oracle EBS SQL Report"), [BOM Common Bill of Materials Upload](/BOM%20Common%20Bill%20of%20Materials%20Upload/ "BOM Common Bill of Materials Upload Oracle EBS SQL Report"), [WIP Job Upload](/WIP%20Job%20Upload/ "WIP Job Upload Oracle EBS SQL Report"), [BOM Routing Upload](/BOM%20Routing%20Upload/ "BOM Routing Upload Oracle EBS SQL Report"), [CST Supply Chain Indented Bills of Material Cost](/CST%20Supply%20Chain%20Indented%20Bills%20of%20Material%20Cost/ "CST Supply Chain Indented Bills of Material Cost Oracle EBS SQL Report"), [INV Item Upload](/INV%20Item%20Upload/ "INV Item Upload Oracle EBS SQL Report"), [INV Items](/INV%20Items/ "INV Items Oracle EBS SQL Report"), [WSH Commercial Invoice](/WSH%20Commercial%20Invoice/ "WSH Commercial Invoice Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/BOM%20Bill%20of%20Materials%20Upload/BOM%20Bill%20of%20Materials%20Upload.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [Example](https://www.enginatics.com/example/bom-bill-of-materials-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload) |
| Blitz Report™ XML Import | [BOM_Bill_of_Materials_Upload.xml](https://www.enginatics.com/xml/bom-bill-of-materials-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload) |
| SQL Source | [BOM Bill of Materials Upload.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/BOM%20Bill%20of%20Materials%20Upload/BOM%20Bill%20of%20Materials%20Upload.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/bom-bill-of-materials-upload/](https://www.enginatics.com/reports/bom-bill-of-materials-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload) |

## BOM Bill of Materials Upload - Case Study

### Executive Summary
The **BOM Bill of Materials Upload** tool is a critical utility for Manufacturing and Engineering teams, designed to streamline the mass creation and maintenance of Bill of Materials (BOM) structures in Oracle EBS. By automating the upload process, organizations can significantly reduce the time spent on manual data entry, ensure data accuracy during product launches, and facilitate rapid engineering change management.

### Business Challenge
Managing complex Bill of Materials manually presents several operational hurdles:
*   **High Data Volume:** New product introductions often require creating thousands of BOM components, which is time-consuming and prone to human error when done manually.
*   **Engineering Changes:** Reflecting design changes (ECOs) in the ERP system quickly is essential for production planning, but manual updates lag behind engineering releases.
*   **Data Integrity:** Inconsistent data entry can lead to production stoppages or incorrect material planning.
*   **Migration Efforts:** During system implementations or mergers, migrating legacy BOM structures is a massive undertaking without automated tools.

### The Solution
The **BOM Bill of Materials Upload** report provides a robust "Operational View" for mass data management.

**Key Features:**
*   **Comprehensive Updates:** Supports the creation and update of BOM Headers, Components, and Component Substitutes.
*   **Alternate BOM Support:** Fully capable of managing Alternate Bills, allowing for flexible manufacturing processes.
*   **Validation:** Ensures that item existence, organizations, and effectivity dates are validated against Oracle master data before processing.
*   **Efficiency:** Replaces manual form entry with a bulk upload capability, often utilizing Excel-based templates for ease of use.

### Technical Architecture
This solution interacts with the core Oracle Bills of Material schema to ensure data integrity and referential accuracy.

**Primary Tables:**
*   `BOM_BILL_OF_MATERIALS`: Stores the BOM Header information, including the assembly item and organization.
*   `BOM_INVENTORY_COMPONENTS`: Contains the specific components, quantities, and effectivity dates for each bill.
*   `BOM_SUBSTITUTE_COMPONENTS`: Manages substitute items defined for specific components.
*   `MTL_SYSTEM_ITEMS_VL`: Used to validate Assembly and Component item numbers and descriptions.
*   `MTL_PARAMETERS`: Validates Organization codes.

**Logical Relationships:**
The tool links the **Assembly Item** in the Header table to its constituent **Component Items** in the Components table. It further validates these items against the **Master Item** table to ensure they exist and are active in the target organization.

### Parameters & Filtering
The tool offers flexible parameters to control the scope of the upload and reporting:
*   **Upload Mode:** Determines whether the action is a creation, update, or sync.
*   **Organization Code:** Specifies the inventory organization where the BOMs are defined.
*   **Assembly:** Allows filtering or targeting a specific parent item.
*   **Alternate BOM:** Specifies if the upload targets the Primary or an Alternate BOM designator.
*   **Effective Date:** Sets the start date for the components, crucial for phasing in engineering changes.

### Performance & Optimization
This report is optimized for high-volume data processing:
*   **Direct Validation:** Uses direct SQL lookups for validation rather than heavy API calls for every single field check where possible, speeding up the pre-validation phase.
*   **Batch Processing:** Designed to handle large datasets (e.g., thousands of lines) in a single execution, minimizing database round-trips.

### Frequently Asked Questions
**Q: Does this tool support "Common Bills"?**
A: No, the current functionality supports Standard and Alternate Bills but does not support the creation or update of Common Bills (bills that reference another bill).

**Q: Can I use this to update Component Substitutes?**
A: Yes, the tool explicitly supports the upload and maintenance of BOM Component Substitutes.

**Q: What happens if an item does not exist in the destination organization?**
A: The upload validation process checks `MTL_SYSTEM_ITEMS` for the specific organization. If the item is missing or not assigned, the row will fail validation to prevent data corruption.

---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=bom-bill-of-materials-upload)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
