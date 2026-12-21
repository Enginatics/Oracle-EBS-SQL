---
layout: default
last_modified_at: 2026-12-21
title: 'PO Headers and Lines | Oracle EBS SQL Report'
description: 'PO headers, lines, receiving transactions and corresponding AP invoices When India Localization is installed, the following GST columns are also included…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Purchasing, Enginatics, Headers, Lines, po_line_locations_all, po_distributions_all, gl_daily_conversion_types'
permalink: /PO%20Headers%20and%20Lines/
report_name: 'PO Headers and Lines'
report_web_name: po-headers-and-lines
module: 'Purchasing'
module_url: /modules/purchasing/
---

# PO Headers and Lines – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/po-headers-and-lines/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines).
**Oracle EBS module:** [Purchasing](/modules/purchasing/ "Oracle EBS Purchasing reports") · [all Purchasing reports](/modules/purchasing/)  

## Overview
PO headers, lines, receiving transactions and corresponding AP invoices

When India Localization is installed, the following GST columns are also included: GST Registration No, GST PAN No, GST TAN No, CGST Amount, SGST Amount, IGST Amount, CGST Rate, SGST Rate, IGST Rate, Custom Amount, Unclassified Tax Amount, Taxable Value, HSN SAC Code.

Purchasing document security (Setup > Purchasing > Document Types) applies to the listed purchase orders and releases, so users see the documents the Purchase Order Summary form shows them. Profile Blitz Report Disable PO Document Security switches it off.

Show Receipts and Invoices = No lists one row per shipment (one per distribution when Show Distributions is Yes), without the receiving transactions and AP invoice lines that repeat a shipment.

An AP invoice line matched to a receipt is listed with that receipt. An invoice line matched to the purchase order only is listed once per shipment, with the first receipt.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Operating Unit, Receiving Organization, PO Number, Release, Buyer, Supplier, Supplier Site, Item, Item From, Item To, Item Type, Category Set 1, Category Set 2, Category Set 3, WIP Job, Project, Has Open Quantity, Promised, Overdue, Document Type, Document Closure Status, Shipment Closure Status, Document Creation Date From, Document Creation Date To, Document Created By, Exclude Cancelled, Open Lines/Shipments only, Promised Date From, Promised Date To, Need By Date From, Need By Date To, Receipt Date From, Receipt Date To, PO Unit Price From, PO Unit Price To, Show Distributions, DFF Display, Show Attachment Details, Show Receipts and Invoices

## Oracle EBS Tables Used
[po_line_locations_all](https://www.enginatics.com/library/?pg=1&find=po_line_locations_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [po_distributions_all](https://www.enginatics.com/library/?pg=1&find=po_distributions_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [gl_daily_conversion_types](https://www.enginatics.com/library/?pg=1&find=gl_daily_conversion_types&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [mrp_item_purchase_orders](https://www.enginatics.com/library/?pg=1&find=mrp_item_purchase_orders&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [mrp_recommendations](https://www.enginatics.com/library/?pg=1&find=mrp_recommendations&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [mrp_full_pegging](https://www.enginatics.com/library/?pg=1&find=mrp_full_pegging&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [mrp_gross_requirements](https://www.enginatics.com/library/?pg=1&find=mrp_gross_requirements&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [wip_entities](https://www.enginatics.com/library/?pg=1&find=wip_entities&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [po_line_locations_archive_all](https://www.enginatics.com/library/?pg=1&find=po_line_locations_archive_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [po_action_history](https://www.enginatics.com/library/?pg=1&find=po_action_history&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [po_headers_all](https://www.enginatics.com/library/?pg=1&find=po_headers_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [financials_system_params_all](https://www.enginatics.com/library/?pg=1&find=financials_system_params_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [po_lines_all](https://www.enginatics.com/library/?pg=1&find=po_lines_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [hr_operating_units](https://www.enginatics.com/library/?pg=1&find=hr_operating_units&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [gl_sets_of_books](https://www.enginatics.com/library/?pg=1&find=gl_sets_of_books&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [po_releases_all](https://www.enginatics.com/library/?pg=1&find=po_releases_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [pa_projects_all](https://www.enginatics.com/library/?pg=1&find=pa_projects_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [pa_tasks](https://www.enginatics.com/library/?pg=1&find=pa_tasks&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [ap_suppliers](https://www.enginatics.com/library/?pg=1&find=ap_suppliers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [ap_supplier_sites_all](https://www.enginatics.com/library/?pg=1&find=ap_supplier_sites_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [fnd_territories_vl](https://www.enginatics.com/library/?pg=1&find=fnd_territories_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [po_vendor_contacts](https://www.enginatics.com/library/?pg=1&find=po_vendor_contacts&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [po_document_types_all_vl](https://www.enginatics.com/library/?pg=1&find=po_document_types_all_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [po_line_types_v](https://www.enginatics.com/library/?pg=1&find=po_line_types_v&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [hr_locations_all_tl](https://www.enginatics.com/library/?pg=1&find=hr_locations_all_tl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [per_people_x](https://www.enginatics.com/library/?pg=1&find=per_people_x&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [rcv_shipment_lines](https://www.enginatics.com/library/?pg=1&find=rcv_shipment_lines&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [rcv_shipment_headers](https://www.enginatics.com/library/?pg=1&find=rcv_shipment_headers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [rcv_transactions](https://www.enginatics.com/library/?pg=1&find=rcv_transactions&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [hr_locations_all](https://www.enginatics.com/library/?pg=1&find=hr_locations_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [mtl_parameters](https://www.enginatics.com/library/?pg=1&find=mtl_parameters&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [mtl_system_items_vl](https://www.enginatics.com/library/?pg=1&find=mtl_system_items_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [mtl_units_of_measure_tl](https://www.enginatics.com/library/?pg=1&find=mtl_units_of_measure_tl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [mtl_categories_kfv](https://www.enginatics.com/library/?pg=1&find=mtl_categories_kfv&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [cst_item_costs](https://www.enginatics.com/library/?pg=1&find=cst_item_costs&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [ap_invoice_lines_all](https://www.enginatics.com/library/?pg=1&find=ap_invoice_lines_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [ap_invoices_all](https://www.enginatics.com/library/?pg=1&find=ap_invoices_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [fnd_attached_documents](https://www.enginatics.com/library/?pg=1&find=fnd_attached_documents&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [fnd_documents](https://www.enginatics.com/library/?pg=1&find=fnd_documents&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [fnd_documents_tl](https://www.enginatics.com/library/?pg=1&find=fnd_documents_tl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [fnd_document_datatypes](https://www.enginatics.com/library/?pg=1&find=fnd_document_datatypes&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [fnd_document_categories_vl](https://www.enginatics.com/library/?pg=1&find=fnd_document_categories_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [fnd_lobs](https://www.enginatics.com/library/?pg=1&find=fnd_lobs&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [fnd_documents_short_text](https://www.enginatics.com/library/?pg=1&find=fnd_documents_short_text&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines), [fnd_documents_long_text](https://www.enginatics.com/library/?pg=1&find=fnd_documents_long_text&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines)

## Related Reports
[MRP Pegging](/MRP%20Pegging/ "MRP Pegging Oracle EBS SQL Report"), [CRP Resource Plan](/CRP%20Resource%20Plan/ "CRP Resource Plan Oracle EBS SQL Report"), [MRP End Assembly Pegging](/MRP%20End%20Assembly%20Pegging/ "MRP End Assembly Pegging Oracle EBS SQL Report"), [GL Account Distribution Analysis](/GL%20Account%20Distribution%20Analysis/ "GL Account Distribution Analysis Oracle EBS SQL Report"), [INV Item Upload 11i](/INV%20Item%20Upload%2011i/ "INV Item Upload 11i Oracle EBS SQL Report"), [WIP Discrete Job Shortage](/WIP%20Discrete%20Job%20Shortage/ "WIP Discrete Job Shortage Oracle EBS SQL Report"), [INV Items](/INV%20Items/ "INV Items Oracle EBS SQL Report"), [INV Item Upload](/INV%20Item%20Upload/ "INV Item Upload Oracle EBS SQL Report"), [CAC Purchase Price Variance](/CAC%20Purchase%20Price%20Variance/ "CAC Purchase Price Variance Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/PO%20Headers%20and%20Lines/PO%20Headers%20and%20Lines.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [PO Headers and Lines 01-May-2021 005057.xlsx](https://www.enginatics.com/example/po-headers-and-lines/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines) |
| Blitz Report™ XML Import | [PO_Headers_and_Lines.xml](https://www.enginatics.com/xml/po-headers-and-lines/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines) |
| SQL Source | [PO Headers and Lines.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/PO%20Headers%20and%20Lines/PO%20Headers%20and%20Lines.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/po-headers-and-lines/](https://www.enginatics.com/reports/po-headers-and-lines/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines) |

## Case Study: End-to-End Procurement Lifecycle Visibility

### Executive Summary
The **PO Headers and Lines** report provides a comprehensive, "cradle-to-grave" view of the procurement process within Oracle E-Business Suite. By consolidating data from purchase order headers, lines, shipments, and distributions—and linking them to receiving transactions and Accounts Payable invoices—this report enables organizations to track the complete lifecycle of every purchasing document. It is an essential tool for procurement managers, buyers, and financial analysts to monitor spend, ensure compliance, and streamline the procure-to-pay cycle.

### Business Challenge
Managing procurement in a complex ERP environment often involves navigating fragmented data. Key challenges include:
*   **Fragmented Visibility:** Critical purchasing data is scattered across multiple tables (Headers, Lines, Shipments, Distributions), making it difficult to get a single, unified view of a PO.
*   **Process Gaps:** Tracking a PO from creation to receipt and final invoicing often requires running multiple disparate reports, leading to inefficiencies and data reconciliation errors.
*   **Spend Management:** Without a consolidated view of what was ordered versus what was billed, organizations struggle to analyze spend patterns and enforce contract compliance.
*   **Accrual Reconciliation:** Discrepancies between ordered amounts, received quantities, and invoiced amounts can lead to inaccurate financial reporting and accrual write-offs.

### The Solution
This report solves these challenges by creating a unified data model that flattens the complex hierarchy of Oracle Purchasing tables.
*   **Full Lifecycle Tracking:** Links POs directly to receipts and invoices, allowing users to see exactly what was ordered, what has been received, and what has been paid.
*   **Granular Detail:** Provides analysis down to the distribution level, ensuring that project associations, charge accounts, and budget centers are clearly visible.
*   **Status Monitoring:** Includes fields for "Document Closure Status," "Promised Date," and "Overdue" flags, enabling proactive management of open orders and supplier performance.
*   **Flexible Filtering:** Users can filter by Buyer, Supplier, Item, Project, and Date ranges to focus on specific areas of interest.

### Technical Architecture
The solution leverages a robust SQL architecture to join core Purchasing tables with Inventory, Receiving, and Payables modules.
*   **Core Tables:** `PO_HEADERS_ALL`, `PO_LINES_ALL`, `PO_LINE_LOCATIONS_ALL`, `PO_DISTRIBUTIONS_ALL`.
*   **Integration Points:**
    *   **Receiving:** Joins with `RCV_TRANSACTIONS` to bring in receipt dates and quantities.
    *   **Payables:** Links to `AP_INVOICES_ALL` and `AP_INVOICE_LINES_ALL` to show billed amounts and invoice status.
    *   **General Ledger:** Resolves account code combinations via `GL_CODE_COMBINATIONS` for accurate financial reporting.
    *   **Projects:** Integrates with `PA_PROJECTS_ALL` for project-centric procurement tracking.

### Parameters & Filtering
The report offers extensive parameters for targeted analysis:
*   **Organizational Context:** Operating Unit, Receiving Organization.
*   **Document Attributes:** PO Number, Release, Document Type, Document Closure Status.
*   **Parties:** Buyer, Supplier, Supplier Site.
*   **Item Details:** Item, Item Type, Category Sets.
*   **Dates:** Document Creation Date, Promised Date, Need By Date, Receipt Date.
*   **Status Flags:** Has Open Quantity, Overdue, Exclude Cancelled.

### Performance & Optimization
*   **Materialized Views:** For high-volume environments, consider using materialized views for the heavy joins between PO and AP tables to improve query response times.
*   **Indexing:** Ensure standard Oracle indexes on `PO_HEADER_ID`, `PO_LINE_ID`, and `CREATION_DATE` are active and analyzed.
*   **Date Ranges:** Always encourage users to run the report with specific date ranges (e.g., "Creation Date" or "Need By Date") to limit the dataset and enhance performance.

### FAQ
**Q: Does this report include Cancelled POs?**
A: By default, you can choose to include or exclude cancelled lines using the "Exclude Cancelled" parameter.

**Q: Can I see the GL Charge Account for each line?**
A: Yes, the report includes distribution-level details, showing the full GL Charge Account segments.

**Q: How does it handle Blanket Purchase Agreements (BPAs)?**
A: The report supports Releases against BPAs. You can filter by "Release" number or view the release details associated with the blanket header.

---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=po-headers-and-lines)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
