---
layout: default
last_modified_at: 2026-12-28
title: 'PN GL Reconciliation | Oracle EBS SQL Report'
description: 'Application: Property Manager Report: PN GL Reconciliation – Oracle EBS Property Manager SQL report: free SQL, parameters and tables used.'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Property Manager, Enginatics, R12 only, Reconciliation, xla_entity_types_vl, xla_event_types_vl'
permalink: /PN%20GL%20Reconciliation/
report_name: 'PN GL Reconciliation'
report_web_name: pn-gl-reconciliation
module: 'Property Manager'
module_url: /modules/property-manager/
---

# PN GL Reconciliation – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/pn-gl-reconciliation/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pn-gl-reconciliation) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pn-gl-reconciliation).
**Oracle EBS module:** [Property Manager](/modules/property-manager/ "Oracle EBS Property Manager reports") · [all Property Manager reports](/modules/property-manager/)  

## Overview
Application: Property Manager
Report: PN GL Reconciliation

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pn-gl-reconciliation) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Ledger, Operating Unit, Period, Representation, Regime, Lease Number, Lease Number From, Lease Number To, Lease Name, Lease Name From, Lease Name To, Show Amt in Ledger/Entered Currency, Incl Revenue/Expense Accounts, Incl Amt by Term/Option Type, Incl Amt by Stream Type, Incl Amt by SLA Account Class, Incl Amt by SLA Account Segment, Incl Manual GL Entries

## Oracle EBS Tables Used
[xla_entity_types_vl](https://www.enginatics.com/library/?pg=1&find=xla_entity_types_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pn-gl-reconciliation), [xla_event_types_vl](https://www.enginatics.com/library/?pg=1&find=xla_event_types_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pn-gl-reconciliation)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pn-gl-reconciliation), [R12 only](https://www.enginatics.com/library/?pg=1&category%5B%5D=R12%20only&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pn-gl-reconciliation)

## Related Reports
[AP Invoices and Lines](/AP%20Invoices%20and%20Lines/ "AP Invoices and Lines Oracle EBS SQL Report"), [WIP Value Summary](/WIP%20Value%20Summary/ "WIP Value Summary Oracle EBS SQL Report"), [GL Account Distribution Analysis](/GL%20Account%20Distribution%20Analysis/ "GL Account Distribution Analysis Oracle EBS SQL Report"), [INV Material Account Distribution Detail](/INV%20Material%20Account%20Distribution%20Detail/ "INV Material Account Distribution Detail Oracle EBS SQL Report"), [XLA Entity Types and Event Class Attributes](/XLA%20Entity%20Types%20and%20Event%20Class%20Attributes/ "XLA Entity Types and Event Class Attributes Oracle EBS SQL Report"), [GL Account Analysis (Drilldown) (with inventory and WIP)](/GL%20Account%20Analysis%20%28Drilldown%29%20%28with%20inventory%20and%20WIP%29/ "GL Account Analysis (Drilldown) (with inventory and WIP) Oracle EBS SQL Report"), [XLA Accounting Errors](/XLA%20Accounting%20Errors/ "XLA Accounting Errors Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/PN%20GL%20Reconciliation/PN%20GL%20Reconciliation.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pn-gl-reconciliation) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [Example](https://www.enginatics.com/example/pn-gl-reconciliation/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pn-gl-reconciliation) |
| Blitz Report™ XML Import | [PN_GL_Reconciliation.xml](https://www.enginatics.com/xml/pn-gl-reconciliation/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pn-gl-reconciliation) |
| SQL Source | [PN GL Reconciliation.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/PN%20GL%20Reconciliation/PN%20GL%20Reconciliation.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/pn-gl-reconciliation/](https://www.enginatics.com/reports/pn-gl-reconciliation/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pn-gl-reconciliation) |

## Case Study & Technical Analysis: PN GL Reconciliation Report

### Executive Summary

The PN GL Reconciliation report is a crucial financial closing and audit tool for organizations using Oracle Property Management (PN). It facilitates the vital process of reconciling lease-related subledger activity with the corresponding account balances in the General Ledger. This report provides a detailed breakdown of Property Management transactions, enabling finance teams to identify and investigate any discrepancies, ensure the accuracy of financial statements, and comply with accounting standards for lease assets and liabilities.

### Business Challenge

Reconciling subledger balances to the General Ledger is a fundamental aspect of financial reporting, but it can be particularly complex for specialized modules like Property Management. Key challenges include:

-   **Subledger-to-GL Discrepancies:** It is a common and serious issue for the detailed financial activity recorded in the Property Management subledger (e.g., rent revenue, lease expense) to become out of sync with the balances posted to the General Ledger.
-   **Lack of Detailed Reconciliation Tools:** Standard Oracle reports often lack the granularity or flexibility needed to easily compare PN subledger data with GL balances, especially when trying to pinpoint the source of variances.
-   **Impact of Lease Accounting Standards:** With new lease accounting standards (ASC 842, IFRS 16), the volume and complexity of lease-related financial entries have increased, making reconciliation even more critical and challenging.
-   **Manual Investigation Effort:** Investigating PN-to-GL discrepancies often involves labor-intensive manual data extraction and comparison across multiple systems, leading to delays in the financial close and increased audit risk.

### The Solution

This report provides an automated, detailed, and configurable reconciliation that transforms the PN financial close process.

-   **Automated Balance Comparison:** The report automatically compares financial activity originating from Property Management to the corresponding GL account balances, highlighting any differences.
-   **Granular Variance Identification:** It offers extensive options to break down amounts by term/option type, stream type, SLA account class, and even SLA account segments, allowing finance teams to pinpoint the exact source of any discrepancy.
-   **Inclusion of Manual GL Entries:** The option to include manual GL entries helps in identifying if out-of-balance situations are caused by journal entries made directly to PN-related accounts, bypassing the subledger.
-   **Accelerated Financial Close:** By providing a structured and detailed reconciliation, the report significantly reduces the time and effort required for month-end close, improving the timeliness and reliability of financial reporting.

### Technical Architecture (High Level)

The report queries core Oracle Property Management and Subledger Accounting (SLA) tables to provide a comprehensive reconciliation view.

-   **Primary Tables Involved:**
    -   `pn_leases_all` and `pn_payment_terms_all` (to identify lease contracts and their associated financial terms).
    -   `xla_ae_headers` and `xla_ae_lines` (Subledger Accounting tables that store the detailed accounting entries generated from Property Management transactions before they are posted to the GL).
    -   `gl_je_headers` and `gl_je_lines` (for General Ledger journal entry details).
    -   `xla_entity_types_vl` and `xla_event_types_vl` (for definitions of SLA entities and event types).
    -   `q_trx` and `q_trx_amt` (likely internal views or temporary tables used to process transaction and amount details for reconciliation).
-   **Logical Relationships:** The report links Property Management lease and payment term data to the corresponding accounting entries generated in SLA. It then compares these subledger entries against the actual postings in the General Ledger. The various "Incl Amt by" parameters determine how these amounts are aggregated and presented for comparison.

### Parameters & Filtering

The report offers a highly flexible set of parameters for granular reconciliation:

-   **Financial Context:** `Ledger`, `Operating Unit`, and `Period` are critical for defining the scope of the reconciliation.
-   **Lease Identification:** `Lease Number` and `Lease Name` (with `From`/`To` ranges) allow for specific lease-level reconciliation.
-   **Amount Breakdown Options:** A wide array of "Incl Amt by" parameters (`Term/Option Type`, `Stream Type`, `SLA Account Class`, `SLA Account Segment`) allows users to customize the report's detail level for targeted discrepancy analysis.
-   **Incl Manual GL Entries:** A crucial parameter to help pinpoint if manual adjustments in the GL are causing reconciliation issues.

### Performance & Optimization

As a detailed financial reconciliation report, it is optimized through period-driven filtering and efficient aggregation of subledger data.

-   **Period-Driven Processing:** The `Period` parameter is essential for performance. It allows the report to focus on a specific accounting period's activity, preventing the need to process all historical transaction data.
-   **Leveraging SLA Data:** By querying the Subledger Accounting tables (`xla_*`), the report benefits from Oracle's robust accounting engine, which pre-processes and structures transactional data for GL posting, allowing for more efficient reconciliation queries.
-   **Conditional Data Inclusion:** The various `Incl Amt by` parameters allow the report to execute more complex aggregation logic only when that specific level of detail is requested, preventing unnecessary processing.

### FAQ

**1. What are the most common reasons for a discrepancy between Property Management and the General Ledger?**
   Common reasons include: unposted transactions in PN, errors in Subledger Accounting (SLA) setups, manual journal entries made directly to PN-related GL accounts (bypassing the subledger), or data integrity issues. This report helps pinpoint where these issues might lie.

**2. How does the 'Regime' parameter impact the report?**
   The `Regime` parameter refers to the accounting standard or rule set (ee.g., "US GAAP," "IFRS") under which the accounting entries are generated. If your organization uses different accounting regimes, this parameter allows you to reconcile transactions processed under a specific set of rules.

**3. What is the benefit of including 'Manual GL Entries' in the report?**
   Including manual GL entries (those not originating from Property Management) is critical for reconciliation. If there's a discrepancy, and you see manual entries to a PN-related GL account, it immediately flags a potential issue where the GL was adjusted without the subledger being updated, or vice-versa.

---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pn-gl-reconciliation)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pn-gl-reconciliation)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pn-gl-reconciliation)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pn-gl-reconciliation)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pn-gl-reconciliation)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pn-gl-reconciliation)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pn-gl-reconciliation)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
