---
layout: default
last_modified_at: 2026-11-30
title: 'AP Invoice Upload | Oracle EBS SQL Report'
description: 'Creates Payables invoices through Payables Open Interface Import. Rows with the same Operating Unit, Supplier, Supplier Site and Invoice Number form one…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Enginatics, Upload, Invoice, dual, fnd_doc_sequence_categories, ap_invoices_all'
permalink: /AP%20Invoice%20Upload/
report_name: 'AP Invoice Upload'
report_web_name: ap-invoice-upload
---

# AP Invoice Upload – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/ap-invoice-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload).

## Overview
Creates Payables invoices through Payables Open Interface Import. Rows with the same Operating Unit, Supplier, Supplier Site and Invoice Number form one invoice, and an error on any of its rows keeps the whole invoice out of the import.

To split a line across several distributions, enter it on several rows with the same Line Number and line details, each with its own Distribution Line Number, and either a Distribution Percent on every row, adding up to 100, or a Distribution Amount on every row, adding up to the Line Amount. A rounding difference goes to the largest distribution, as with distribution sets. The distributions are created after the import and before invoice validation, as the Invoices window enters them.

Each row of a split line carries its own Distribution Account or its own project details. For a row with project details the Projects account generator derives the account, unless the row has a Distribution Account and profile PA: Allow Override of PA Distributions in AP/PO is Yes, as for a line that is not split. Project Quantity is the quantity of that distribution. The line keeps the project details only when all its rows share them.

A line matched to a purchase order or receipt, using a Distribution Set or prorated cannot be split.

The result shows one row per distribution, including the distributions Payables creates for a line from a Distribution Set or a purchase order.

To add lines to an existing invoice, use the template Add Lines to Existing Invoice, which sets Add to Existing Invoice to Yes on each row; Yes is accepted only when the invoice exists. The lines are added as in the Invoices window, and Invoice Amount on these rows is the amount added to the invoice, including the tax of the added lines, the same on every row of the invoice; the result shows the invoice's new Invoice Amount. The other invoice columns identify the invoice and are not changed. The invoice must be unpaid, and its Invoice Amount changeable in the Invoices window. Item, Freight and Miscellaneous lines can be added, without a purchase order or receipt match, proration or India Localization taxes, and a Line Number already on the invoice is rejected.

India Localization GST
With Oracle Financials for India installed, the India Organization, India Location, GST Tax Category and HSN or SAC Code of an unmatched invoice line give the line its India GST, as in the India tax details form, after the import and before validation. India Organization and India Location are the same on every unmatched Item line of an invoice. A line matched to a purchase order or receipt takes its GST from the receipt. An invoice whose GST details fail is created but not validated, with the reason in the result.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Operating Unit, Invoice Source, Batch Name, GL Date, Submit Invoice Validation, Default Line Amount?

## Oracle EBS Tables Used
[dual](https://www.enginatics.com/library/?pg=1&find=dual&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [fnd_doc_sequence_categories](https://www.enginatics.com/library/?pg=1&find=fnd_doc_sequence_categories&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [ap_invoices_all](https://www.enginatics.com/library/?pg=1&find=ap_invoices_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [po_headers_all](https://www.enginatics.com/library/?pg=1&find=po_headers_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [gl_daily_conversion_types](https://www.enginatics.com/library/?pg=1&find=gl_daily_conversion_types&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [ap_terms](https://www.enginatics.com/library/?pg=1&find=ap_terms&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [gl_code_combinations_kfv](https://www.enginatics.com/library/?pg=1&find=gl_code_combinations_kfv&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [iby_payment_methods_vl](https://www.enginatics.com/library/?pg=1&find=iby_payment_methods_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [iby_delivery_channels_vl](https://www.enginatics.com/library/?pg=1&find=iby_delivery_channels_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [iby_payment_reasons_vl](https://www.enginatics.com/library/?pg=1&find=iby_payment_reasons_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [fnd_lookup_values_vl](https://www.enginatics.com/library/?pg=1&find=fnd_lookup_values_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [ap_awt_groups](https://www.enginatics.com/library/?pg=1&find=ap_awt_groups&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [fnd_shorthand_flex_aliases](https://www.enginatics.com/library/?pg=1&find=fnd_shorthand_flex_aliases&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [ap_distribution_sets_all](https://www.enginatics.com/library/?pg=1&find=ap_distribution_sets_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [hr_employees_current_v](https://www.enginatics.com/library/?pg=1&find=hr_employees_current_v&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [po_releases_all](https://www.enginatics.com/library/?pg=1&find=po_releases_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [po_lines_all](https://www.enginatics.com/library/?pg=1&find=po_lines_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [po_line_locations_all](https://www.enginatics.com/library/?pg=1&find=po_line_locations_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [po_distributions_all](https://www.enginatics.com/library/?pg=1&find=po_distributions_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [rcv_shipment_headers](https://www.enginatics.com/library/?pg=1&find=rcv_shipment_headers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [rcv_shipment_lines](https://www.enginatics.com/library/?pg=1&find=rcv_shipment_lines&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [mtl_system_items_vl](https://www.enginatics.com/library/?pg=1&find=mtl_system_items_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [fa_book_controls](https://www.enginatics.com/library/?pg=1&find=fa_book_controls&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [fa_categories_b_kfv](https://www.enginatics.com/library/?pg=1&find=fa_categories_b_kfv&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [pa_projects_all](https://www.enginatics.com/library/?pg=1&find=pa_projects_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [pa_tasks](https://www.enginatics.com/library/?pg=1&find=pa_tasks&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [hr_all_organization_units_vl](https://www.enginatics.com/library/?pg=1&find=hr_all_organization_units_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [fnd_territories_vl](https://www.enginatics.com/library/?pg=1&find=fnd_territories_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [zx_input_classifications_v](https://www.enginatics.com/library/?pg=1&find=zx_input_classifications_v&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [zx_fc_intended_use_v](https://www.enginatics.com/library/?pg=1&find=zx_fc_intended_use_v&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [hr_locations_all_tl](https://www.enginatics.com/library/?pg=1&find=hr_locations_all_tl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [zx_fc_product_fiscal_v](https://www.enginatics.com/library/?pg=1&find=zx_fc_product_fiscal_v&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [zx_fc_user_defined_v](https://www.enginatics.com/library/?pg=1&find=zx_fc_user_defined_v&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [zx_fc_business_categories_v](https://www.enginatics.com/library/?pg=1&find=zx_fc_business_categories_v&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [zx_product_types_v](https://www.enginatics.com/library/?pg=1&find=zx_product_types_v&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [zx_fc_product_categories_v](https://www.enginatics.com/library/?pg=1&find=zx_fc_product_categories_v&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [ap_payment_schedules_all](https://www.enginatics.com/library/?pg=1&find=ap_payment_schedules_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [ap_invoice_lines_all](https://www.enginatics.com/library/?pg=1&find=ap_invoice_lines_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [ap_invoice_distributions_all](https://www.enginatics.com/library/?pg=1&find=ap_invoice_distributions_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [financials_system_parameters](https://www.enginatics.com/library/?pg=1&find=financials_system_parameters&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [ap_suppliers](https://www.enginatics.com/library/?pg=1&find=ap_suppliers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [ap_supplier_sites_all](https://www.enginatics.com/library/?pg=1&find=ap_supplier_sites_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [ap_lookup_codes](https://www.enginatics.com/library/?pg=1&find=ap_lookup_codes&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload), [Upload](https://www.enginatics.com/library/?pg=1&category%5B%5D=Upload&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload)

## Related Reports
[AP Invoices and Lines](/AP%20Invoices%20and%20Lines/ "AP Invoices and Lines Oracle EBS SQL Report"), [IBY Payment Process Request Details](/IBY%20Payment%20Process%20Request%20Details/ "IBY Payment Process Request Details Oracle EBS SQL Report"), [AP Supplier Upload](/AP%20Supplier%20Upload/ "AP Supplier Upload Oracle EBS SQL Report"), [AP Accounted Invoice Aging](/AP%20Accounted%20Invoice%20Aging/ "AP Accounted Invoice Aging Oracle EBS SQL Report"), [AP Invoice Payments](/AP%20Invoice%20Payments/ "AP Invoice Payments Oracle EBS SQL Report"), [AP Invoice Payments 11g](/AP%20Invoice%20Payments%2011g/ "AP Invoice Payments 11g Oracle EBS SQL Report"), [AR Customer Upload](/AR%20Customer%20Upload/ "AR Customer Upload Oracle EBS SQL Report"), [GL Account Analysis](/GL%20Account%20Analysis/ "GL Account Analysis Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/AP%20Invoice%20Upload/AP%20Invoice%20Upload.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [AP Invoice Upload - Default 23-Mar-2026 103610 (1).xlsm](https://www.enginatics.com/example/ap-invoice-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload) |
| Blitz Report™ XML Import | [AP_Invoice_Upload.xml](https://www.enginatics.com/xml/ap-invoice-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload) |
| SQL Source | [AP Invoice Upload.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/AP%20Invoice%20Upload/AP%20Invoice%20Upload.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/ap-invoice-upload/](https://www.enginatics.com/reports/ap-invoice-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload) |

## Case Study & Technical Analysis: AP Invoice Upload

### 1. Executive Summary

#### Business Problem
Manual entry of Accounts Payable (AP) invoices in Oracle E-Business Suite is a time-consuming and error-prone process, especially for organizations with high transaction volumes. Accounts Payable departments often receive invoices in various formats (Excel, PDF, EDI) that require manual keying into the Oracle Invoice Workbench. This manual process leads to:
*   **Data Entry Errors:** Typos in amounts, dates, or account coding.
*   **Process Bottlenecks:** Delays in payment processing due to backlog.
*   **Lack of Standardization:** Inconsistent descriptions or categorization.
*   **Inefficiency:** High resource cost for low-value data entry tasks.

#### Solution Overview
The **AP Invoice Upload** report provides a robust, Excel-based interface for mass creating and importing AP invoices directly into Oracle EBS. Leveraging the Blitz Report™ upload framework, this tool allows users to prepare invoice data in a familiar Excel environment, validate it against Oracle master data (Suppliers, POs, GL Accounts), and upload it to the Oracle AP Interface tables (`AP_INVOICES_INTERFACE` and `AP_INVOICE_LINES_INTERFACE`). The solution supports the standard Oracle Payables Open Interface Import program to validate and create the final invoices.

#### Key Benefits
*   **Mass Processing:** Upload hundreds or thousands of invoices in a single batch.
*   **Data Integrity:** Pre-upload validation ensures data accuracy (e.g., valid Supplier Sites, open GL periods).
*   **PO Matching:** Supports 2-way, 3-way, and 4-way matching to Purchase Orders.
*   **Flexibility:** Handles various invoice types (Standard, Credit Memo, Debit Memo) and complex distributions (Project Accounting, Assets, Tax).
*   **Efficiency:** Reduces invoice processing time by up to 80% compared to manual entry.

### 2. Technical Analysis

#### Core Tables and Views
The solution interacts with the following key Oracle EBS tables and views:
*   **`AP_INVOICES_ALL` / `AP_INVOICE_LINES_ALL`**: The base tables for storing invoice header and line information.
*   **`AP_INVOICES_INTERFACE` / `AP_INVOICE_LINES_INTERFACE`**: The open interface tables where data is staged before being imported by the Payables Open Interface Import program.
*   **`PO_HEADERS_ALL` / `PO_LINES_ALL` / `PO_DISTRIBUTIONS_ALL`**: Used for validating and matching invoices to Purchase Orders.
*   **`AP_SUPPLIERS` / `AP_SUPPLIER_SITES_ALL`**: For validating vendor information.
*   **`GL_CODE_COMBINATIONS_KFV`**: For validating General Ledger account code combinations.
*   **`PA_PROJECTS_ALL` / `PA_TASKS`**: For validating Project Accounting related distributions.

#### SQL Logic and Data Flow
The SQL query provided serves two main purposes:
1.  **Data Extraction (Download):** It retrieves existing invoice data to serve as a template or for mass updates. It joins header and line information to present a flattened view suitable for Excel.
2.  **Interface Mapping:** The column aliases in the SQL correspond to the columns in the interface tables, ensuring seamless mapping during the upload process.

Key logic includes:
*   **Dynamic Lookups:** Uses subqueries and function calls (e.g., `xxen_util.meaning`) to resolve IDs to user-friendly names (e.g., `vendor_id` to `vendor_name`, `lookup_code` to `meaning`).
*   **PO Matching Logic:** Includes logic to link invoices to specific PO lines and shipments (`po_header_id`, `po_line_id`, `rcv_transaction_id`).
*   **Tax and Payment Details:** Fetches related payment methods, terms, and tax classifications.

#### Integration Points
*   **Payables Open Interface Import:** The upload triggers or prepares data for this standard Oracle concurrent program.
*   **General Ledger:** Validates account code combinations.
*   **Purchasing:** Validates PO references for matching.
*   **Projects:** Validates project coding for project-related invoices.

### 3. Functional Capabilities

#### Supported Operations
*   **Create New Invoices:** Upload new invoice headers and lines.
*   **PO Matching:** Match to Purchase Orders (Header, Line, Shipment, Distribution levels).
*   **Tax Handling:** Upload tax lines or allow Oracle to calculate tax.
*   **Project Invoices:** Assign costs to specific Projects, Tasks, and Expenditure Types.
*   **Asset Invoices:** Flag lines as assets and assign asset categories.

#### User Parameters
The report typically accepts parameters to filter the download or control the upload context:
*   **Operating Unit:** Specifies the context for the data.
*   **Batch Name:** Groups the uploaded invoices for easier management in the interface.
*   **GL Date:** Defaults the accounting date for the invoices.
*   **Submit Invoice Validation:** Option to automatically launch the validation program after upload.

### 4. Implementation Considerations

#### Prerequisites
*   **Oracle Payables:** Must be fully configured (Suppliers, Financial Options, etc.).
*   **Blitz Report:** The Blitz Report extension must be installed.
*   **Security:** Users need access to the relevant Operating Units and the "Payables Open Interface Import" concurrent program.

#### Best Practices
*   **Batching:** Use unique Batch Names for each upload to easily identify and correct errors in the interface.
*   **Validation:** Always review the output of the Payables Open Interface Import program for rejections.
*   **Template Management:** Create specific Excel templates for different invoice sources (e.g., "Utility Bills", "Inventory Invoices") to simplify the user experience.

---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-upload)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
