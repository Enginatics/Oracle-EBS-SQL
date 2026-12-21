---
layout: default
last_modified_at: 2026-12-21
title: 'FA Asset Cost | Oracle EBS SQL Report'
description: 'Asset Costs Summary/Detail Report Equivalent to Oracle Standard Reports: Cost Summary Report Cost Detail Report DB package: XXENFAFASXMLP Asset Account…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Assets, Enginatics, R12 only, Asset, Cost, fa_adjustments, fa_distribution_history, xla_distribution_links'
permalink: /FA%20Asset%20Cost/
report_name: 'FA Asset Cost'
report_web_name: fa-asset-cost
module: 'Assets'
module_url: /modules/assets/
---

# FA Asset Cost – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/fa-asset-cost/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost).
**Oracle EBS module:** [Assets](/modules/assets/ "Oracle EBS Assets reports") · [all Assets reports](/modules/assets/)  

## Overview
Asset Costs Summary/Detail Report

Equivalent to Oracle Standard Reports:
Cost Summary Report
Cost Detail Report

DB package: XXEN_FA_FAS_XMLP

Asset Account Segments is the account of the distribution's latest asset cost line up to the To Period in Subledger Accounting, and Accounting Status the status of its accounting entry. An entry that is not Final, such as an Invalid one, was not transferred to the General Ledger. Where Create Accounting has not created an entry yet, Accounting Status shows the status of the accounting event, such as Unprocessed, and the account is blank. Both are blank for a distribution whose cost was never accounted in Subledger Accounting, such as an asset added before the upgrade to R12.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Set of Books, Book, From Period, To Period, Show Depreciation Reserve

## Oracle EBS Tables Used
[fa_adjustments](https://www.enginatics.com/library/?pg=1&find=fa_adjustments&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost), [fa_distribution_history](https://www.enginatics.com/library/?pg=1&find=fa_distribution_history&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost), [xla_distribution_links](https://www.enginatics.com/library/?pg=1&find=xla_distribution_links&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost), [xla_ae_headers](https://www.enginatics.com/library/?pg=1&find=xla_ae_headers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost), [xla_ae_lines](https://www.enginatics.com/library/?pg=1&find=xla_ae_lines&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost), [gl_code_combinations_kfv](https://www.enginatics.com/library/?pg=1&find=gl_code_combinations_kfv&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost), [fa_transaction_headers](https://www.enginatics.com/library/?pg=1&find=fa_transaction_headers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost), [xla_events](https://www.enginatics.com/library/?pg=1&find=xla_events&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost), [fa_deprn_periods](https://www.enginatics.com/library/?pg=1&find=fa_deprn_periods&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost), [fa_book_controls](https://www.enginatics.com/library/?pg=1&find=fa_book_controls&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost), [gl_code_combinations](https://www.enginatics.com/library/?pg=1&find=gl_code_combinations&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost), [msc_form_query](https://www.enginatics.com/library/?pg=1&find=msc_form_query&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost), [fa_system_controls](https://www.enginatics.com/library/?pg=1&find=fa_system_controls&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost), [gl_ledgers](https://www.enginatics.com/library/?pg=1&find=gl_ledgers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost), [fnd_currencies](https://www.enginatics.com/library/?pg=1&find=fnd_currencies&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost), [fa_asset_history](https://www.enginatics.com/library/?pg=1&find=fa_asset_history&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost), [fa_category_books](https://www.enginatics.com/library/?pg=1&find=fa_category_books&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost), [fa_additions](https://www.enginatics.com/library/?pg=1&find=fa_additions&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost), [fa_additions_b](https://www.enginatics.com/library/?pg=1&find=fa_additions_b&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost), [fa_asset_keywords_kfv](https://www.enginatics.com/library/?pg=1&find=fa_asset_keywords_kfv&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost), [R12 only](https://www.enginatics.com/library/?pg=1&category%5B%5D=R12%20only&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost)

## Related Reports
[FA Asset Retirements](/FA%20Asset%20Retirements/ "FA Asset Retirements Oracle EBS SQL Report"), [FA Asset Additions](/FA%20Asset%20Additions/ "FA Asset Additions Oracle EBS SQL Report"), [FA Depreciation Reserve](/FA%20Depreciation%20Reserve/ "FA Depreciation Reserve Oracle EBS SQL Report"), [FA Journal Entry Reserve Ledger](/FA%20Journal%20Entry%20Reserve%20Ledger/ "FA Journal Entry Reserve Ledger Oracle EBS SQL Report"), [GL Account Distribution Analysis](/GL%20Account%20Distribution%20Analysis/ "GL Account Distribution Analysis Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/FA%20Asset%20Cost/FA%20Asset%20Cost.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [FA Asset Cost - Asset Cost Detail 20-Jul-2023 032253.xlsx](https://www.enginatics.com/example/fa-asset-cost/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost) |
| Blitz Report™ XML Import | [FA_Asset_Cost.xml](https://www.enginatics.com/xml/fa-asset-cost/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost) |
| SQL Source | [FA Asset Cost.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/FA%20Asset%20Cost/FA%20Asset%20Cost.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/fa-asset-cost/](https://www.enginatics.com/reports/fa-asset-cost/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost) |

## Case Study & Technical Analysis: FA Asset Cost Report

### Executive Summary
The **FA Asset Cost** report is the definitive tool for reconciling Fixed Asset subledger balances. It provides a detailed "Roll Forward" analysis of asset costs, tracking movements from the beginning balance through additions, adjustments, retirements, revaluations, and transfers to the ending balance. This report is indispensable for Period Close activities and external audits, ensuring that the Fixed Assets register aligns perfectly with the General Ledger.

### Business Challenge
Reconciling Fixed Assets is often a manual and error-prone process:
*   **Static Reporting:** Standard Oracle "Cost Summary" and "Cost Detail" reports are PDF-based or text-based, making it difficult to perform variance analysis in Excel.
*   **Data Integrity:** Identifying specific assets that cause out-of-balance conditions between the subledger and GL requires tedious line-by-line comparison.
*   **Fragmented View:** Users often have to run separate reports for Cost and Depreciation Reserve, making it hard to see the net book value impact in one place.

### The Solution
This report modernizes the standard asset reconciliation process by extracting the core data into a flat, pivot-ready format.
*   **Automated Roll-Forward:** Clearly displays the formula: `Beginning Balance + Additions + Adjustments - Retirements +/- Transfers = Ending Balance`.
*   **Exception Handling:** Automatically calculates and highlights "Out of Balance" amounts, allowing accountants to instantly focus on problem assets.
*   **Unified Detail:** Combines the high-level summary with asset-level details (Asset Number, Description, Cost Center), eliminating the need to cross-reference multiple reports.

### Technical Architecture (High Level)
The report leverages Oracle's standard reconciliation logic to ensure 100% accuracy while enhancing the data presentation.

#### Primary Tables
*   `FA_BALANCES_REPORT_GT`: A Global Temporary Table that acts as the primary data source. It is populated by the standard Oracle logic (similar to the standard Cost Summary Report) before the query runs.
*   `FA_ADDITIONS`: Provides master data like Asset Number and Description.
*   `FA_ASSET_HISTORY`: Used to track historical changes to asset distributions (Cost Centers).
*   `GL_CODE_COMBINATIONS`: Decodes the accounting flexfields for Balancing Segments and Asset Accounts.

#### Logical Relationships
*   **Standard Logic Wrapper:** The report calls a PL/SQL package (`XXEN_FA_FAS_XMLP` or standard `FA_FASCOSTS_XMLP_PKG`) to populate the temporary table. This ensures that the numbers reported match the standard Oracle reports exactly.
*   **Pivot Logic:** The SQL uses `SUM(DECODE(source_type_code, ...))` to transform the transactional rows in the temporary table (which stores movements as separate rows) into a single row per asset with columns for each movement type (Beginning, Addition, Retirement, etc.).
*   **Dynamic Flexfields:** It uses `fnd_flex_xml_publisher_apis.process_kff_combination_1` to dynamically retrieve segment values (like Cost Center) based on the client's specific Chart of Accounts setup.

### Parameters & Filtering
*   **Book:** Selects the Depreciation Book (Corporate, Tax, etc.).
*   **From Period / To Period:** Defines the reconciliation range.
*   **Show Depreciation Reserve:** A powerful option that, when enabled, adds columns for Depreciation Reserve movements, effectively turning the report into a full "Net Book Value" roll forward.

### Performance & Optimization
*   **Leveraging Standard Code:** By using the standard Oracle temporary table population, the report guarantees consistency with official records.
*   **Aggregation:** The query aggregates data at the Asset and Cost Center level, reducing the volume of data transferred to Excel while maintaining sufficient detail for reconciliation.

### FAQ
**Q: Why does this report match the standard Oracle Cost Summary Report?**
A: It uses the exact same underlying PL/SQL logic to calculate the balances. The difference is only in how the data is presented (Excel vs. PDF).

**Q: What does the "Out of Balance Amount" column mean?**
A: This column checks the mathematical integrity of the asset's history. If `Begin + Activity != End`, it shows the difference. This usually indicates a data corruption issue or a bug in a previous transaction that needs IT investigation.

**Q: Can I use this for Tax Books?**
A: Yes, simply select the desired Tax Book in the "Book" parameter.

---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-asset-cost)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
