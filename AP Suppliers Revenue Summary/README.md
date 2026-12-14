---
layout: default
last_modified_at: 2026-12-14
title: 'AP Suppliers Revenue Summary | Oracle EBS SQL Report'
description: 'AP suppliers (po vendors) revenue summary across different operating units – Oracle EBS Payables SQL report: free SQL, parameters and tables used.'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Payables, Enginatics, Suppliers, Revenue, Summary, gl_periods, gl_ledgers, iby_external_payees_all'
permalink: /AP%20Suppliers%20Revenue%20Summary/
report_name: 'AP Suppliers Revenue Summary'
report_web_name: ap-suppliers-revenue-summary
module: 'Payables'
module_url: /modules/payables/
---

# AP Suppliers Revenue Summary – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/ap-suppliers-revenue-summary/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary).
**Oracle EBS module:** [Payables](/modules/payables/ "Oracle EBS Payables reports") · [all Payables reports](/modules/payables/)  

## Overview
AP suppliers (po vendors) revenue summary across different operating units

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Ledger, Operating Unit, Supplier, Supplier Number, Country, As of Date, Summary Level

## Oracle EBS Tables Used
[gl_periods](https://www.enginatics.com/library/?pg=1&find=gl_periods&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary), [gl_ledgers](https://www.enginatics.com/library/?pg=1&find=gl_ledgers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary), [iby_external_payees_all](https://www.enginatics.com/library/?pg=1&find=iby_external_payees_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary), [iby_pmt_instr_uses_all](https://www.enginatics.com/library/?pg=1&find=iby_pmt_instr_uses_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary), [iby_ext_bank_accounts](https://www.enginatics.com/library/?pg=1&find=iby_ext_bank_accounts&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary), [ap_suppliers](https://www.enginatics.com/library/?pg=1&find=ap_suppliers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary), [ap_supplier_sites_all](https://www.enginatics.com/library/?pg=1&find=ap_supplier_sites_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary), [fnd_territories_vl](https://www.enginatics.com/library/?pg=1&find=fnd_territories_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary), [ap_terms_tl](https://www.enginatics.com/library/?pg=1&find=ap_terms_tl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary), [ap_invoices_all](https://www.enginatics.com/library/?pg=1&find=ap_invoices_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary), [hr_operating_units](https://www.enginatics.com/library/?pg=1&find=hr_operating_units&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary)

## Related Reports
[AP Supplier Upload](/AP%20Supplier%20Upload/ "AP Supplier Upload Oracle EBS SQL Report"), [AP Suppliers](/AP%20Suppliers/ "AP Suppliers Oracle EBS SQL Report"), [AP Invoices and Lines](/AP%20Invoices%20and%20Lines/ "AP Invoices and Lines Oracle EBS SQL Report"), [AP Accounted Invoice Aging](/AP%20Accounted%20Invoice%20Aging/ "AP Accounted Invoice Aging Oracle EBS SQL Report"), [CE Bank Branches](/CE%20Bank%20Branches/ "CE Bank Branches Oracle EBS SQL Report"), [IBY Supplier Bank Account Changes](/IBY%20Supplier%20Bank%20Account%20Changes/ "IBY Supplier Bank Account Changes Oracle EBS SQL Report"), [AR Customer Upload](/AR%20Customer%20Upload/ "AR Customer Upload Oracle EBS SQL Report"), [AP Invoice Payments 11g](/AP%20Invoice%20Payments%2011g/ "AP Invoice Payments 11g Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/AP%20Suppliers%20Revenue%20Summary/AP%20Suppliers%20Revenue%20Summary.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [AP Suppliers Revenue Summary 16-Nov-2020 043149.xlsx](https://www.enginatics.com/example/ap-suppliers-revenue-summary/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary) |
| Blitz Report™ XML Import | [AP_Suppliers_Revenue_Summary.xml](https://www.enginatics.com/xml/ap-suppliers-revenue-summary/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary) |
| SQL Source | [AP Suppliers Revenue Summary.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/AP%20Suppliers%20Revenue%20Summary/AP%20Suppliers%20Revenue%20Summary.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/ap-suppliers-revenue-summary/](https://www.enginatics.com/reports/ap-suppliers-revenue-summary/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary) |

## Case Study & Technical Analysis: AP Suppliers Revenue Summary

### 1. Executive Summary

#### Business Problem
Procurement and Finance teams often struggle to get a consolidated view of supplier spend across the organization. Standard Oracle reports focus on transactional details (Invoice Register) or open balances (Aging), but lack the analytical view needed for strategic decision-making. Key challenges include:
*   **Fragmented Data:** Spend data is scattered across multiple Operating Units and years.
*   **Negotiation Leverage:** Difficulty in quickly identifying total spend with a vendor to negotiate better terms.
*   **Vendor Rationalization:** Inability to identify low-volume or dormant suppliers for cleanup.
*   **Trend Analysis:** Hard to see if spend with a specific supplier is increasing or decreasing year-over-year.

#### Solution Overview
The **AP Suppliers Revenue Summary** is a high-level analytical report designed for Strategic Sourcing and Spend Analysis. It aggregates AP invoice data to provide a multi-year view of supplier revenue. By summarizing spend into fiscal year and rolling year buckets (e.g., Current FY, Last 3 Years), it allows users to instantly identify their top suppliers and analyze spending trends.

#### Key Benefits
*   **Strategic Insight:** Provides a clear picture of "Who are our top suppliers?" and "How much did we spend with them last year?".
*   **Trend Analysis:** Side-by-side comparison of spend across multiple fiscal years (FY, FY-1, FY-2).
*   **Consolidation:** Aggregates data across Operating Units (depending on parameters) for a global view of supplier relationships.
*   **Master Data Audit:** Includes key vendor details like Tax IDs, Payment Terms, and masked IBANs alongside spend data.
*   **Efficiency:** Replaces manual Excel consolidation of multiple "Invoice Register" exports.

### 2. Technical Analysis

#### Core Tables and Views
The report combines master data with transactional aggregates:
*   **`AP_INVOICES_ALL`**: The source of truth for spend data (Invoice Amounts).
*   **`AP_SUPPLIERS` / `AP_SUPPLIER_SITES_ALL`**: Vendor master data.
*   **`GL_PERIODS` / `GL_LEDGERS`**: Used to determine Fiscal Year boundaries relative to the "As of Date".
*   **`IBY_EXT_BANK_ACCOUNTS`**: Fetches bank account details (IBAN) for the supplier.
*   **`HR_OPERATING_UNITS`**: For multi-org context.

#### SQL Logic and Data Flow
The query uses advanced analytical functions to pivot time-based data into columns without complex subqueries.
*   **Common Table Expression (CTE):** The `with x as (...)` block calculates the start and end dates of the fiscal year containing the `:as_of_date`. This dynamic date logic drives the column buckets.
*   **Analytical Sums:** Uses `SUM(CASE WHEN ...)` with `OVER (PARTITION BY ...)` to calculate spend for specific time windows (e.g., `amount_fy_&fy`, `amount_3_years`) within a single pass of the data.
*   **Dense Rank:** Uses `keep (dense_rank last order by ...)` to fetch the most relevant site details (Address, City) for the aggregated row, ensuring that even if a supplier has multiple sites, the report displays a representative location (usually the most recently created or updated).
*   **IBAN Aggregation:** Subqueries for `iban_prio1`, `iban_prio2`, etc., fetch the top priority bank accounts for the supplier, providing a snapshot of payment details.

#### Integration Points
*   **General Ledger:** Relies on the GL Calendar to define Fiscal Years.
*   **Payments (IBY):** Fetches banking details.
*   **Payables:** Aggregates invoice history.

### 3. Functional Capabilities

#### Reporting Dimensions
*   **Time Horizons:**
    *   **Fiscal Years:** Current FY, Previous FY, 2 Years Ago.
    *   **Rolling Periods:** Last 12 Months, Last 24 Months, Last 36 Months, Last 10 Years.
*   **Grouping:**
    *   **Summary Level:** Can likely group by Supplier (Global) or Supplier Site (Local).
    *   **Geography:** Analyze spend by Country or City.

#### Key Parameters
*   **As of Date:** The reference date for calculating "Current Year" and backward-looking buckets.
*   **Operating Unit:** Filter for specific business units or leave blank for all (if access allows).
*   **Supplier Filters:** Focus on specific vendors or categories.

### 4. Implementation Considerations

#### Performance
*   **Data Volume:** Aggregating `AP_INVOICES_ALL` over 10 years can be resource-intensive. The query is optimized with analytical functions, but running it for "All Suppliers" during peak hours should be avoided.
*   **Currency:** The report groups by `invoice_currency_code`. If a supplier is paid in multiple currencies, they will appear in multiple rows (one per currency). Users may need to convert to a functional currency in Excel for a total global spend view.

#### Best Practices
*   **Sourcing Reviews:** Use this report prior to contract renewals to understand total business volume.
*   **Supplier Rationalization:** Filter for suppliers with `amount_total < X` to identify candidates for deactivation.
*   **Fraud Detection:** Look for suppliers with significant spend increases (`amount_fy` >> `amount_fy_1`) without a known business reason.

---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ap-suppliers-revenue-summary)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
