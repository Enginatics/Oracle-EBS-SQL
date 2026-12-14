---
layout: default
last_modified_at: 2026-12-14
title: 'AP Invoice on Hold | Oracle EBS SQL Report'
description: 'Based on Oracle standard Invoice on Hold report Source: Invoice on Hold Report (XML) Short Name: APXINROHXML For holds on a purchase order shipment, such…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Payables, Enginatics, Invoice, Hold, ap_lookup_codes, ap_invoice_lines, ap_invoice_distributions'
permalink: /AP%20Invoice%20on%20Hold/
report_name: 'AP Invoice on Hold'
report_web_name: ap-invoice-on-hold
module: 'Payables'
module_url: /modules/payables/
---

# AP Invoice on Hold – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/ap-invoice-on-hold/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold).
**Oracle EBS module:** [Payables](/modules/payables/ "Oracle EBS Payables reports") · [all Payables reports](/modules/payables/)  

## Overview
Based on Oracle standard Invoice on Hold report
Source: Invoice on Hold Report (XML)
Short Name: APXINROH_XML

For holds on a purchase order shipment, such as quantity and price matching holds, the report shows the purchase order item, quantities and buyer. The Category Set parameter adds the item category columns of a category set.

When India Localization is installed, the following GST columns are also included: GST Registration No, Supplier GSTIN (Invoice Date), GST PAN No, GST TAN No, CGST Amount, SGST Amount, IGST Amount, CESS Amount, CGST Rate, SGST Rate, IGST Rate, CESS Rate, Custom Amount, Unclassified Tax Amount, Taxable Value, HSN SAC Code, Days Since Invoice, Amount Settled, Amount Unpaid, ITC Reversal Due, ITC Reversal Exposure.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Operating Unit, Hold Name, Trading Partner, Order By, Entered Date From, Entered Date To, Due Date From, Due Date To, Discount Date From, Discount Date To, ITC Reversal Days, Category Set

## Oracle EBS Tables Used
[ap_lookup_codes](https://www.enginatics.com/library/?pg=1&find=ap_lookup_codes&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [ap_invoice_lines](https://www.enginatics.com/library/?pg=1&find=ap_invoice_lines&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [ap_invoice_distributions](https://www.enginatics.com/library/?pg=1&find=ap_invoice_distributions&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [gl_sets_of_books](https://www.enginatics.com/library/?pg=1&find=gl_sets_of_books&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [ap_holds](https://www.enginatics.com/library/?pg=1&find=ap_holds&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [gl_code_combinations](https://www.enginatics.com/library/?pg=1&find=gl_code_combinations&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [ap_invoice_payments_all](https://www.enginatics.com/library/?pg=1&find=ap_invoice_payments_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [ap_checks_all](https://www.enginatics.com/library/?pg=1&find=ap_checks_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [hr_all_organization_units](https://www.enginatics.com/library/?pg=1&find=hr_all_organization_units&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [hz_parties](https://www.enginatics.com/library/?pg=1&find=hz_parties&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [ap_supplier_sites](https://www.enginatics.com/library/?pg=1&find=ap_supplier_sites&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [ap_invoices](https://www.enginatics.com/library/?pg=1&find=ap_invoices&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [ap_batches_all](https://www.enginatics.com/library/?pg=1&find=ap_batches_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [ap_payment_schedules](https://www.enginatics.com/library/?pg=1&find=ap_payment_schedules&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [ap_hold_codes](https://www.enginatics.com/library/?pg=1&find=ap_hold_codes&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [fnd_currencies_vl](https://www.enginatics.com/library/?pg=1&find=fnd_currencies_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [ap_suppliers](https://www.enginatics.com/library/?pg=1&find=ap_suppliers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [po_line_locations_all](https://www.enginatics.com/library/?pg=1&find=po_line_locations_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [po_lines_all](https://www.enginatics.com/library/?pg=1&find=po_lines_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [po_headers_all](https://www.enginatics.com/library/?pg=1&find=po_headers_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [mtl_system_items_vl](https://www.enginatics.com/library/?pg=1&find=mtl_system_items_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [hr_locations_all_tl](https://www.enginatics.com/library/?pg=1&find=hr_locations_all_tl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold), [per_people_x](https://www.enginatics.com/library/?pg=1&find=per_people_x&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold)

## Related Reports
[AP Invoices and Lines](/AP%20Invoices%20and%20Lines/ "AP Invoices and Lines Oracle EBS SQL Report"), [AP Invoices and Lines 11i](/AP%20Invoices%20and%20Lines%2011i/ "AP Invoices and Lines 11i Oracle EBS SQL Report"), [AP Period Close Exceptions](/AP%20Period%20Close%20Exceptions/ "AP Period Close Exceptions Oracle EBS SQL Report"), [GL Account Distribution Analysis](/GL%20Account%20Distribution%20Analysis/ "GL Account Distribution Analysis Oracle EBS SQL Report"), [IBY Payment Process Request Details](/IBY%20Payment%20Process%20Request%20Details/ "IBY Payment Process Request Details Oracle EBS SQL Report"), [AP Supplier Upload](/AP%20Supplier%20Upload/ "AP Supplier Upload Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/AP%20Invoice%20on%20Hold/AP%20Invoice%20on%20Hold.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [AP Invoice on Hold - Invoice Holds Dashboard 09-Dec-2026 162057.xlsx](https://www.enginatics.com/example/ap-invoice-on-hold/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold) |
| Blitz Report™ XML Import | [AP_Invoice_on_Hold.xml](https://www.enginatics.com/xml/ap-invoice-on-hold/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold) |
| SQL Source | [AP Invoice on Hold.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/AP%20Invoice%20on%20Hold/AP%20Invoice%20on%20Hold.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/ap-invoice-on-hold/](https://www.enginatics.com/reports/ap-invoice-on-hold/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold) |

## Case Study & Technical Analysis: AP Invoice on Hold

### Executive Summary
The **AP Invoice on Hold** report provides a comprehensive and real-time view of all supplier invoices currently placed on hold within the Oracle Payables module. This report is a critical tool for Accounts Payable (AP) Managers and Financial Controllers to identify process bottlenecks, prevent payment delays, and maintain healthy supplier relationships. By aggregating hold data into a single operational view, it enables rapid resolution of disputes and processing errors.

### Business Challenge
In many organizations, invoices get stuck in the payment process due to various reasons such as price variances, quantity discrepancies, or missing documentation.
*   **Lack of Visibility:** Standard Oracle forms require checking invoices one by one or running static PDF reports that are hard to analyze.
*   **Operational Inefficiency:** AP clerks often spend hours manually compiling lists of problem invoices to distribute to purchasing or receiving departments for resolution.
*   **Financial Risk:** Unresolved holds lead to late payment penalties, lost early payment discounts, and potential credit holds placed by suppliers, disrupting the supply chain.

### The Solution
This report solves these challenges by providing a direct **Operational View** of all active holds.
*   **Proactive Management:** Users can instantly see which invoices are stopped and why (e.g., "Qty Rec vs Inv", "Max Qty Rec").
*   **Targeted Resolution:** The report allows filtering by "Hold Name" or "Trading Partner," enabling teams to tackle high-priority issues or specific systemic problems first.
*   **Enhanced Detail:** Unlike standard summaries, this report links the hold directly to invoice details, allowing for immediate investigation without navigating through multiple Oracle screens.

### Technical Architecture (High Level)
The report extracts data primarily from the Oracle Payables (AP) module, linking invoice headers to their specific hold details.

*   **Primary Tables:**
    *   `AP_INVOICES_ALL`: Contains the invoice header information (Invoice Number, Date, Amount).
    *   `AP_HOLDS_ALL`: Stores the specific hold details linked to the invoice.
    *   `AP_SUPPLIERS` / `AP_SUPPLIER_SITES_ALL`: Provides vendor master data.
    *   `PO_HEADERS_ALL`: (Optional join) Links to the Purchase Order if the invoice is matched.
*   **Logical Relationships:**
    *   The core join is between `AP_INVOICES_ALL` and `AP_HOLDS_ALL` on `INVOICE_ID`.
    *   Supplier information is retrieved by joining `VENDOR_ID` and `VENDOR_SITE_ID`.
    *   Lookup codes (`AP_LOOKUP_CODES`) are used to translate system codes into user-friendly descriptions.

### Parameters & Filtering
The report includes robust parameters to help users slice the data effectively:
*   **Operating Unit:** Segregates data by business entity for multi-org environments.
*   **Hold Name:** Allows users to filter for specific types of holds (e.g., filter only for "Price Variance" to route to the Purchasing team).
*   **Trading Partner:** Enables viewing all holds for a specific critical supplier.
*   **Date Ranges (Entered, Due, Discount):** Critical for prioritizing invoices that are approaching their due date or discount expiration.

### Performance & Optimization
*   **Direct Extraction:** The report uses direct SQL extraction, bypassing the overhead of XML parsing often found in standard Oracle BI Publisher reports.
*   **Indexing:** The query is optimized to utilize standard Oracle indexes on `INVOICE_DATE`, `VENDOR_ID`, and `ORG_ID`, ensuring fast execution even with large volumes of historical data.
*   **Selective Joins:** Joins to heavy tables like `PO_HEADERS_ALL` are typically handled efficiently to avoid Cartesian products or performance drags.

### FAQ
**Q: Does this report show holds that have already been released?**
A: Typically, "Invoice on Hold" reports focus on *active* holds that require attention. However, depending on the specific parameter selection (e.g., if a "Release Date" filter is available or ignored), it may show historical holds. The primary business use case is for active issues.

**Q: Can I see who placed the hold?**
A: Yes, the underlying `AP_HOLDS_ALL` table contains `HELD_BY` information (User ID). This report can be configured to display the username of the person or system process that applied the hold.

**Q: Why do I see multiple lines for the same invoice?**
A: An invoice can have multiple holds applied to it simultaneously (e.g., a Price Hold and a Qty Hold). This report will typically list each hold as a separate line item to ensure all reasons are visible and addressed.

---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-invoice-on-hold)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
