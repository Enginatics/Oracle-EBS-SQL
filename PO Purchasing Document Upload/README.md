---
layout: default
last_modified_at: 2026-12-07
title: 'PO Purchasing Document Upload | Oracle EBS SQL Report'
description: 'Upload to create and update purchase documents The buyer of an existing standard purchase order can be changed. An approved order then requires…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Enginatics, Upload, Purchasing, Document, po_document_types_all_vl, hr_all_organization_units_vl, po_lines_all'
permalink: /PO%20Purchasing%20Document%20Upload/
report_name: 'PO Purchasing Document Upload'
report_web_name: po-purchasing-document-upload
---

# PO Purchasing Document Upload – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/po-purchasing-document-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload).

## Overview
Upload to create and update purchase documents

The buyer of an existing standard purchase order can be changed. An approved order then requires reapproval, which the upload submits with the new buyer as preparer.

Cancel Line removes a standard purchase order line as the purchase order form does: a line that was never approved and has no reserved funds is deleted, any other line is cancelled. Cancelled lines are downloaded with Cancel Line Yes and cannot be changed.

The item of an existing standard purchase order line cannot be changed. A changed item creates a new line with the row's values at the next free line number, and once the new line is imported the old line is deleted or cancelled by the same rule. Change the item on every row of the line.

A changed quotation line is imported again with all its price breaks, which get new ids. A row is rejected when the import would reject one of the line's existing price breaks, which it would otherwise delete.

India Localization
With Oracle Financials for India installed, the India Tax Category and HSN or SAC Code of a standard purchase order shipment are changed as in the India tax details form. A new purchase order takes them after the import, so it is imported with Approval Status INCOMPLETE and approved afterwards; an existing one only while it is not approved.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Operating Unit, Upload Mode, Create Empty File, Document Type, Document Status, Unreceived Shipments Only, Active Price Breaks Only, Document Number, Document Number From, Document Number To, Supplier, Creation Date From, Creation Date To, Need By Date From, Need By Date To, Agent Name, Created By

## Oracle EBS Tables Used
[po_document_types_all_vl](https://www.enginatics.com/library/?pg=1&find=po_document_types_all_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [hr_all_organization_units_vl](https://www.enginatics.com/library/?pg=1&find=hr_all_organization_units_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [po_lines_all](https://www.enginatics.com/library/?pg=1&find=po_lines_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [po_line_types_tl](https://www.enginatics.com/library/?pg=1&find=po_line_types_tl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [mtl_categories_v](https://www.enginatics.com/library/?pg=1&find=mtl_categories_v&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [mtl_system_items_vl](https://www.enginatics.com/library/?pg=1&find=mtl_system_items_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [po_headers_all](https://www.enginatics.com/library/?pg=1&find=po_headers_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [po_line_locations_all](https://www.enginatics.com/library/?pg=1&find=po_line_locations_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [mtl_parameters](https://www.enginatics.com/library/?pg=1&find=mtl_parameters&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [hr_locations_all](https://www.enginatics.com/library/?pg=1&find=hr_locations_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [rcv_routing_headers](https://www.enginatics.com/library/?pg=1&find=rcv_routing_headers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [po_vendor_contacts](https://www.enginatics.com/library/?pg=1&find=po_vendor_contacts&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [ap_terms_tl](https://www.enginatics.com/library/?pg=1&find=ap_terms_tl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [per_all_people_f](https://www.enginatics.com/library/?pg=1&find=per_all_people_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [po_lookup_codes](https://www.enginatics.com/library/?pg=1&find=po_lookup_codes&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [wip_entities](https://www.enginatics.com/library/?pg=1&find=wip_entities&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [pa_projects_all](https://www.enginatics.com/library/?pg=1&find=pa_projects_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [pa_tasks_all_expend_v](https://www.enginatics.com/library/?pg=1&find=pa_tasks_all_expend_v&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [gl_daily_conversion_types](https://www.enginatics.com/library/?pg=1&find=gl_daily_conversion_types&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [po_vendors](https://www.enginatics.com/library/?pg=1&find=po_vendors&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [po_vendor_sites_all](https://www.enginatics.com/library/?pg=1&find=po_vendor_sites_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [po_distributions_all](https://www.enginatics.com/library/?pg=1&find=po_distributions_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [gl_code_combinations_kfv](https://www.enginatics.com/library/?pg=1&find=gl_code_combinations_kfv&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload), [Upload](https://www.enginatics.com/library/?pg=1&category%5B%5D=Upload&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload)

## Related Reports
[PO Headers and Lines](/PO%20Headers%20and%20Lines/ "PO Headers and Lines Oracle EBS SQL Report"), [PO Requisition Upload](/PO%20Requisition%20Upload/ "PO Requisition Upload Oracle EBS SQL Report"), [GL Account Distribution Analysis](/GL%20Account%20Distribution%20Analysis/ "GL Account Distribution Analysis Oracle EBS SQL Report"), [PO Purchase Requisitions with PO Details](/PO%20Purchase%20Requisitions%20with%20PO%20Details/ "PO Purchase Requisitions with PO Details Oracle EBS SQL Report"), [PO Requisition Upload 11i](/PO%20Requisition%20Upload%2011i/ "PO Requisition Upload 11i Oracle EBS SQL Report"), [AP Invoices and Lines](/AP%20Invoices%20and%20Lines/ "AP Invoices and Lines Oracle EBS SQL Report"), [AP Invoice Upload](/AP%20Invoice%20Upload/ "AP Invoice Upload Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/PO%20Purchasing%20Document%20Upload/PO%20Purchasing%20Document%20Upload.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [Example](https://www.enginatics.com/example/po-purchasing-document-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload) |
| Blitz Report™ XML Import | [PO_Purchasing_Document_Upload.xml](https://www.enginatics.com/xml/po-purchasing-document-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload) |
| SQL Source | [PO Purchasing Document Upload.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/PO%20Purchasing%20Document%20Upload/PO%20Purchasing%20Document%20Upload.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/po-purchasing-document-upload/](https://www.enginatics.com/reports/po-purchasing-document-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload) |

## Case Study & Technical Analysis: PO Purchasing Document Upload Report

### Executive Summary

The PO Purchasing Document Upload is a powerful data management tool designed to streamline the creation and update of various purchasing documents within Oracle Purchasing, including Standard Purchase Orders, Blanket Purchase Agreements, and Releases. This utility enables procurement professionals and buyers to efficiently manage a high volume of purchasing documents, lines, and distributions through a flexible Excel-based interface. It is essential for accelerating the procure-to-pay cycle, ensuring data accuracy, and reducing the manual effort associated with managing a high volume of external supply orders.

### Business Challenge

Creating and maintaining purchasing documents is a core function of procurement. However, manual entry and updates, especially for large organizations or during peak purchasing periods, can be a significant bottleneck:

-   **Time-Consuming Manual Entry:** Manually creating or updating numerous purchase orders, blanket agreements, or releases, along with their detailed lines and distributions, through Oracle forms is a slow, repetitive, and resource-intensive process.
-   **High Risk of Data Entry Errors:** Typing errors in pricing, quantities, delivery dates, or GL coding can lead to incorrect orders, supplier disputes, and financial discrepancies, requiring costly corrections.
-   **Inefficient Mass Updates:** Applying the same change (e.g., a new delivery date across multiple POs, updating a price on a blanket agreement) to a large group of documents is extremely cumbersome without a mass-upload capability.
-   **Delayed Procurement Cycle:** The manual effort required for document entry can directly impact procurement processing timelines, leading to delays in placing orders, receiving goods, and ultimately affecting operational continuity.

### The Solution

This Excel-based upload tool transforms the management of purchasing documents, making it efficient, accurate, and scalable.

-   **Bulk Creation and Update:** It enables the mass creation of new purchasing documents and the efficient update of existing ones (including headers, lines, and distributions) for numerous suppliers in a single operation, directly from a spreadsheet.
-   **Improved Data Accuracy:** By allowing data preparation in Excel, users can leverage spreadsheet validation features before uploading, drastically reducing data entry errors in critical purchasing information.
-   **Accelerated Procurement Cycle:** The ability to rapidly load and update purchasing documents significantly speeds up the procure-to-pay cycle, providing buyers and planners with more accurate, real-time information on external commitments.
-   **Flexible Document Type Handling:** The tool supports various `Document Type`s, allowing for a unified approach to managing different purchasing agreements and orders.

### Technical Architecture (High Level)

The upload process leverages Oracle Purchasing's standard APIs for purchasing document management, ensuring robust data validation and integrity.

-   **Primary Tables Involved:**
    -   `po_headers_all` (the central table for Purchase Order headers and releases).
    -   `po_lines_all` (for individual line items on a purchasing document).
    -   `po_line_locations_all` (for delivery schedules and pricing details of lines).
    -   `po_distributions_all` (for account distribution details of lines).
    -   `po_document_types_all_vl` (for document type definitions).
    -   `mtl_system_items_vl`, `ap_suppliers`, `po_vendors` (for validating master data).
-   **Logical Relationships:** The tool takes an Excel file, validates the data against relevant master data tables, and then utilizes Oracle APIs (e.g., `PO_CORE_S2.CREATE_PO`, `PO_DOCUMENT_UPDATE_PUB.update_po`) to perform the requested operations (insert, update) on the `po_headers_all`, `po_lines_all`, `po_line_locations_all`, and `po_distributions_all` tables. The `Upload Mode` dictates whether new records are created or existing ones are modified.

### Parameters & Filtering

The upload parameters provide granular control over the data operation:

-   **Operating Unit:** Filters the upload to a specific business unit or organizational context.
-   **Upload Mode:** The key parameter determining the action: 'Create' (for new documents), 'Update' (for modifying existing ones), or 'Create, Update' (for mixed operations).
-   **Create Empty File:** Allows users to start with a blank template for pasting in data, rather than downloading existing documents first.
-   **Document Identification:** `Document Type`, `Document Status`, `Document Number` (with `From`/`To` ranges), `Creation Date From/To`, `Need By Date From/To` allow for precise targeting of specific documents.
-   **Personnel Filter:** `Agent Name` and `Created By` allow for filtering by buyer or creator of the document.

### Performance & Optimization

Using an API-based upload for bulk purchasing document management is inherently more efficient than manual entry.

-   **Bulk Processing via APIs:** The tool processes purchasing documents, lines, and distributions in batches, leveraging Oracle's standard integration mechanisms (APIs) which are designed for high-volume, efficient data loading.
-   **API Validation:** By utilizing Oracle's own APIs, the tool benefits from built-in, efficient validation logic that ensures data integrity and prevents invalid entries from being committed to the system.
-   **Efficient Download for Update:** The ability to download existing document data based on extensive filters into the Excel template simplifies the update process by providing a clear starting point for modifications.

### FAQ

**1. Can this tool be used to create Blanket Purchase Agreements (BPAs) and their releases?**
   Yes, depending on the `Document Type` selected, this tool supports the creation and update of various purchasing documents, including both Blanket Purchase Agreements and their subsequent Releases, making it a versatile tool for managing strategic sourcing agreements.

**2. What happens if I try to update a PO that is already approved and closed?**
   Oracle Purchasing enforces workflow and status controls. If you attempt to update a PO that is in a status that does not allow modification (e.g., 'Closed for Receiving', 'Finally Closed'), the upload will likely fail for that specific document, and the output log will provide an error message indicating the reason for the rejection, consistent with standard Oracle behavior.

**3. Can I use this upload to modify the GL account distributions on a PO?**
   Yes, the tool supports the update of `po_distributions_all` details. This means you can use the upload to modify the GL account segments, project/task details, or other distribution-level attributes on existing PO lines, provided the PO is in a modifiable status.

---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-purchasing-document-upload)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
