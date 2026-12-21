---
layout: default
last_modified_at: 2026-12-21
title: 'FA Journal Entry Reserve Ledger | Oracle EBS SQL Report'
description: 'Imported Oracle standard journal entry reserve ledger report. The Asset Account column and the template ''Pivot: Account Reconciliation Reserve Ledger''…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Assets, Enginatics, R12 only, Journal, Entry, Reserve, Ledger, fds, fa_system_controls, gl_ledgers'
permalink: /FA%20Journal%20Entry%20Reserve%20Ledger/
report_name: 'FA Journal Entry Reserve Ledger'
report_web_name: fa-journal-entry-reserve-ledger
module: 'Assets'
module_url: /modules/assets/
---

# FA Journal Entry Reserve Ledger – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/fa-journal-entry-reserve-ledger/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger).
**Oracle EBS module:** [Assets](/modules/assets/ "Oracle EBS Assets reports") · [all Assets reports](/modules/assets/)  

## Overview
Imported Oracle standard journal entry reserve ledger report. The Asset Account column and the template 'Pivot: Account Reconciliation Reserve Ledger' cover the Account Reconciliation Reserve Ledger Report (FAS403), which shows the same reserve ledger grouped by asset account instead of depreciation expense account.
Source: Journal Entry Reserve Ledger Report (XML)
Short Name: FAS400_XML
DB package: XXEN_FA_FAS_XMLP

Asset Account Segments is the account of the distribution's latest asset cost line up to the period in Subledger Accounting, and Accounting Status the status of its accounting entry. An entry that is not Final, such as an Invalid one, was not transferred to the General Ledger. Where Create Accounting has not created an entry yet, Accounting Status shows the status of the accounting event, such as Unprocessed, and the account is blank. Both are blank for a distribution whose cost was never accounted in Subledger Accounting, such as an asset added before the upgrade to R12.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Book, Set of Books Currency, Period

## Oracle EBS Tables Used
[fds](https://www.enginatics.com/library/?pg=1&find=fds&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger), [fa_system_controls](https://www.enginatics.com/library/?pg=1&find=fa_system_controls&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger), [gl_ledgers](https://www.enginatics.com/library/?pg=1&find=gl_ledgers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger), [fa_adjustments](https://www.enginatics.com/library/?pg=1&find=fa_adjustments&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger), [fa_distribution_history](https://www.enginatics.com/library/?pg=1&find=fa_distribution_history&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger), [xla_distribution_links](https://www.enginatics.com/library/?pg=1&find=xla_distribution_links&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger), [xla_ae_headers](https://www.enginatics.com/library/?pg=1&find=xla_ae_headers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger), [xla_ae_lines](https://www.enginatics.com/library/?pg=1&find=xla_ae_lines&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger), [gl_code_combinations_kfv](https://www.enginatics.com/library/?pg=1&find=gl_code_combinations_kfv&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger), [fa_transaction_headers](https://www.enginatics.com/library/?pg=1&find=fa_transaction_headers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger), [xla_events](https://www.enginatics.com/library/?pg=1&find=xla_events&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger), [fa_book_controls](https://www.enginatics.com/library/?pg=1&find=fa_book_controls&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger), [fa_reserve_ledger_gt](https://www.enginatics.com/library/?pg=1&find=fa_reserve_ledger_gt&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger), [fa_additions](https://www.enginatics.com/library/?pg=1&find=fa_additions&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger), [fa_asset_keywords_kfv](https://www.enginatics.com/library/?pg=1&find=fa_asset_keywords_kfv&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger), [gl_code_combinations](https://www.enginatics.com/library/?pg=1&find=gl_code_combinations&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger), [R12 only](https://www.enginatics.com/library/?pg=1&category%5B%5D=R12%20only&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger)

## Related Reports
[FA Asset Additions](/FA%20Asset%20Additions/ "FA Asset Additions Oracle EBS SQL Report"), [GL Account Analysis (Drilldown) (with inventory and WIP)](/GL%20Account%20Analysis%20%28Drilldown%29%20%28with%20inventory%20and%20WIP%29/ "GL Account Analysis (Drilldown) (with inventory and WIP) Oracle EBS SQL Report"), [FA Asset Cost](/FA%20Asset%20Cost/ "FA Asset Cost Oracle EBS SQL Report"), [FA Asset Retirements](/FA%20Asset%20Retirements/ "FA Asset Retirements Oracle EBS SQL Report"), [FA Depreciation Reserve](/FA%20Depreciation%20Reserve/ "FA Depreciation Reserve Oracle EBS SQL Report"), [GL Account Analysis](/GL%20Account%20Analysis/ "GL Account Analysis Oracle EBS SQL Report"), [GL Account Distribution Analysis](/GL%20Account%20Distribution%20Analysis/ "GL Account Distribution Analysis Oracle EBS SQL Report"), [GL Account Analysis (Drilldown)](/GL%20Account%20Analysis%20%28Drilldown%29/ "GL Account Analysis (Drilldown) Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/FA%20Journal%20Entry%20Reserve%20Ledger/FA%20Journal%20Entry%20Reserve%20Ledger.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [FA Journal Entry Reserve Ledger 30-Aug-2021 053316.xlsx](https://www.enginatics.com/example/fa-journal-entry-reserve-ledger/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger) |
| Blitz Report™ XML Import | [FA_Journal_Entry_Reserve_Ledger.xml](https://www.enginatics.com/xml/fa-journal-entry-reserve-ledger/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger) |
| SQL Source | [FA Journal Entry Reserve Ledger.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/FA%20Journal%20Entry%20Reserve%20Ledger/FA%20Journal%20Entry%20Reserve%20Ledger.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/fa-journal-entry-reserve-ledger/](https://www.enginatics.com/reports/fa-journal-entry-reserve-ledger/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger) |

## Executive Summary
The **FA Journal Entry Reserve Ledger** is a specialized report used to reconcile depreciation expense and the depreciation reserve with the General Ledger. It lists the journal entries created by the depreciation run.

## Business Challenge
*   **Journal Verification:** Ensuring that the depreciation run created the correct journal entries.
*   **Account Balance Proof:** Proving the balance of the Accumulated Depreciation account at the journal line level.
*   **Audit Compliance:** Providing a detailed list of all system-generated depreciation journals.

## The Solution
This Blitz Report replicates the standard `FAS400_XML` report, providing:
*   **Journal Details:** Listing the specific accounts and amounts credited/debited during depreciation.
*   **Asset-Level Granularity:** Showing which assets contributed to each journal line.
*   **Tying to GL:** Serving as the bridge between the FA subledger and GL journal batches.

## Technical Architecture
The report queries `FA_RESERVE_LEDGER_GT`, which is populated during the reporting process to show the breakdown of depreciation by account. It links back to `FA_ADDITIONS` for asset details.

## Parameters & Filtering
*   **Book:** The asset book.
*   **Period:** The period for which depreciation was run.

## Performance & Optimization
*   **Period Specific:** This report is strictly period-based. It is designed to be run after the depreciation close for that period.
*   **Data Volume:** Can be large if there are many assets and complex account distributions.

## FAQ
*   **Q: Why doesn't this match my GL?**
    *   A: Check if the depreciation journals have been posted to GL. Also, check for manual journals in GL that wouldn't be in this report.
*   **Q: Is this the same as the "Journal Entry Reserve Ledger" PDF?**
    *   A: Yes, it is the Excel version of that standard Oracle report.

---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=fa-journal-entry-reserve-ledger)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
