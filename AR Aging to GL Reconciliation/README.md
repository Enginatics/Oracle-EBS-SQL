---
layout: default
last_modified_at: 2026-12-28
title: 'AR Aging to GL Reconciliation | Oracle EBS SQL Report'
description: 'Reconciles the receivable accounts at the end of a GL period three ways: the GL balance, the Receivables subledger accounting and the AR open balance as…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Receivables, Enginatics, R12 only, Aging, Reconciliation, gl_ledgers, xxen_report_org_access, ar_receivable_applications_all'
permalink: /AR%20Aging%20to%20GL%20Reconciliation/
report_name: 'AR Aging to GL Reconciliation'
report_web_name: ar-aging-to-gl-reconciliation
module: 'Receivables'
module_url: /modules/receivables/
---

# AR Aging to GL Reconciliation – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/ar-aging-to-gl-reconciliation/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation).
**Oracle EBS module:** [Receivables](/modules/receivables/ "Oracle EBS Receivables reports") · [all Receivables reports](/modules/receivables/)  

## Overview
Reconciles the receivable accounts at the end of a GL period three ways: the GL balance, the Receivables subledger accounting and the AR open balance as of the period end date, which equals the AR Aging total with Show On Account set to Age (open transactions, unapplied, on-account, unidentified and claim receipts; receipts at risk and bills receivable are not included).

AR to GL Reconciliation checks the activity of one period, whether its Receivables accounting reached GL. This report explains the balance: why the receivable accounts of the trial balance differ from the aging, per account and per customer.

The reconciliation is a roll-forward from the start of Period From to the end of Period. The opening balances are as of the day before Period From starts, and Opening Difference is the difference already present then. Set Period From to the first period of Receivables in the ledger to show every manual or other source journal since then in the columns.

GL Debit and GL Credit are the posted GL movement on the account. Receivables Journals, Manual Journals and Other Source Journals split it by journal source; other sources include revaluation.

Subledger Accounting is the final Receivables accounting dated in the range. Not Transferred to GL and Not Posted in GL are the part of it missing from the GL balance, the latter including journals still in the GL interface. Subledger Manual Entries change GL but not AR. Not Accounted is AR activity in the range without final accounting.

GL to Subledger Difference is the posted Receivables journals less the subledger accounting posted, for example a journal imported twice. AR to Subledger Difference is the AR movement the subledger accounting does not explain, for example a credit memo whose revenue line was accounted to the receivable account.

Closing Difference equals Opening Difference plus Manual Journals, Other Source Journals, Subledger Manual Entries and GL to Subledger Difference, less Not Transferred to GL, Not Posted in GL, Not Accounted and AR to Subledger Difference.

The accounts are all combinations of the natural accounts that carry open receivables at either date, or of the natural accounts of Account, or of the range Account From to Account To. The AR balances include every operating unit of the ledger: like the GL balances, they are secured by ledger access.

Show Customers gives a row per account and customer, with subledger accounting attributed as in the aging: transactions to the bill-to customer, unapplied cash to the receipt's customer. The GL columns stay on the account row. Template Customer Differences lists the customers whose AR movement differs from the subledger accounting, and Show Monthly Movement adds the subledger accounting per period.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Ledger, Period, Period From, Account, Account From, Account To, Show Customers, Customer, Differences Only, Show Monthly Movement

## Oracle EBS Tables Used
[gl_ledgers](https://www.enginatics.com/library/?pg=1&find=gl_ledgers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation), [xxen_report_org_access](https://www.enginatics.com/library/?pg=1&find=xxen_report_org_access&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation), [ar_receivable_applications_all](https://www.enginatics.com/library/?pg=1&find=ar_receivable_applications_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation), [ar_adjustments_all](https://www.enginatics.com/library/?pg=1&find=ar_adjustments_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation), [ar_payment_schedules_all](https://www.enginatics.com/library/?pg=1&find=ar_payment_schedules_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation), [ar_system_parameters_all](https://www.enginatics.com/library/?pg=1&find=ar_system_parameters_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation), [gl_je_sources_vl](https://www.enginatics.com/library/?pg=1&find=gl_je_sources_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation), [xla_transaction_entities](https://www.enginatics.com/library/?pg=1&find=xla_transaction_entities&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation), [R12 only](https://www.enginatics.com/library/?pg=1&category%5B%5D=R12%20only&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation)

## Related Reports
[GL Account Analysis](/GL%20Account%20Analysis/ "GL Account Analysis Oracle EBS SQL Report"), [GL Account Distribution Analysis](/GL%20Account%20Distribution%20Analysis/ "GL Account Distribution Analysis Oracle EBS SQL Report"), [GL Account Analysis (Drilldown) (with inventory and WIP)](/GL%20Account%20Analysis%20%28Drilldown%29%20%28with%20inventory%20and%20WIP%29/ "GL Account Analysis (Drilldown) (with inventory and WIP) Oracle EBS SQL Report"), [ONT Order to Cash Tracker](/ONT%20Order%20to%20Cash%20Tracker/ "ONT Order to Cash Tracker Oracle EBS SQL Report"), [AR Open Balances Revaluation](/AR%20Open%20Balances%20Revaluation/ "AR Open Balances Revaluation Oracle EBS SQL Report"), [AR Aging](/AR%20Aging/ "AR Aging Oracle EBS SQL Report"), [GL Account Analysis 11g](/GL%20Account%20Analysis%2011g/ "GL Account Analysis 11g Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/AR%20Aging%20to%20GL%20Reconciliation/AR%20Aging%20to%20GL%20Reconciliation.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [Example](https://www.enginatics.com/example/ar-aging-to-gl-reconciliation/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation) |
| Blitz Report™ XML Import | [AR_Aging_to_GL_Reconciliation.xml](https://www.enginatics.com/xml/ar-aging-to-gl-reconciliation/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation) |
| SQL Source | [AR Aging to GL Reconciliation.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/AR%20Aging%20to%20GL%20Reconciliation/AR%20Aging%20to%20GL%20Reconciliation.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/ar-aging-to-gl-reconciliation/](https://www.enginatics.com/reports/ar-aging-to-gl-reconciliation/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation) |


---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ar-aging-to-gl-reconciliation)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
