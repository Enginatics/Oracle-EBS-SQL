---
layout: default
last_modified_at: 2026-12-07
title: 'PAY Payroll to GL Reconciliation | Oracle EBS SQL Report'
description: 'Payroll costs against the general ledger for the period close: for the costing processes dated between Costing Effective Date From and To, one row per…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Payroll, Enginatics, PAY, Reconciliation, fnd_id_flex_structures, fnd_id_flex_segments, pay_payroll_gl_flex_maps'
permalink: /PAY%20Payroll%20to%20GL%20Reconciliation/
report_name: 'PAY Payroll to GL Reconciliation'
report_web_name: pay-payroll-to-gl-reconciliation
module: 'Payroll'
module_url: /modules/payroll/
---

# PAY Payroll to GL Reconciliation – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/pay-payroll-to-gl-reconciliation/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation).
**Oracle EBS module:** [Payroll](/modules/payroll/ "Oracle EBS Payroll reports") · [all Payroll reports](/modules/payroll/)  

## Overview
Payroll costs against the general ledger for the period close: for the costing processes dated between Costing Effective Date From and To, one row per payroll run, costing date and GL account with the costed amounts, the amounts the Transfer to GL process transferred, the amounts of the Payroll journals and the status of the account.

GL Account is built from the cost allocation flexfield through the GL flexfield map of the payroll, as Transfer to GL builds it; a GL segment without a mapping stays empty. Journal lines of the ledger of the payroll and GL interface rows are matched by the references Transfer to GL writes (transfer process, payroll run and costing account), which Journal Import keeps on the journal line when it imports in detail. Payroll costs transferred through Subledger Accounting are not covered.

Status: Not costed (completed assignments of a payroll run that no costing process has processed, counted in Uncosted Assignments; a balance adjustment counts only when it is flagged as costed), Not transferred, Transfer difference (the transferred amount differs from the costs flagged for transfer), Not imported (still in the GL interface), Journal difference, Unposted, Reconciled, and Nothing to transfer (costs of element links without the Transfer to GL flag, shown in Costed No GL Transfer). Suspense Account marks costs on the suspense account of the payroll.

Not Transferred, Not in Journals and Unposted are net amounts, debit less credit, per account.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Business Group, Payroll, Consolidation Set, Costing Effective Date From, Costing Effective Date To, Ledger, Status, Differences Only, Suspense Account Only, Detail Level

## Oracle EBS Tables Used
[fnd_id_flex_structures](https://www.enginatics.com/library/?pg=1&find=fnd_id_flex_structures&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [fnd_id_flex_segments](https://www.enginatics.com/library/?pg=1&find=fnd_id_flex_segments&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [pay_payroll_gl_flex_maps](https://www.enginatics.com/library/?pg=1&find=pay_payroll_gl_flex_maps&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [pay_payroll_actions](https://www.enginatics.com/library/?pg=1&find=pay_payroll_actions&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [pay_assignment_actions](https://www.enginatics.com/library/?pg=1&find=pay_assignment_actions&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [pay_costs](https://www.enginatics.com/library/?pg=1&find=pay_costs&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [pay_run_results](https://www.enginatics.com/library/?pg=1&find=pay_run_results&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [pay_action_interlocks](https://www.enginatics.com/library/?pg=1&find=pay_action_interlocks&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [pay_gl_interface](https://www.enginatics.com/library/?pg=1&find=pay_gl_interface&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [gl_je_headers](https://www.enginatics.com/library/?pg=1&find=gl_je_headers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [gl_je_lines](https://www.enginatics.com/library/?pg=1&find=gl_je_lines&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [gl_periods](https://www.enginatics.com/library/?pg=1&find=gl_periods&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [pay_action_classifications](https://www.enginatics.com/library/?pg=1&find=pay_action_classifications&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [gl_interface](https://www.enginatics.com/library/?pg=1&find=gl_interface&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [gl_je_sources](https://www.enginatics.com/library/?pg=1&find=gl_je_sources&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [pay_element_entries_f](https://www.enginatics.com/library/?pg=1&find=pay_element_entries_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [hr_all_organization_units_vl](https://www.enginatics.com/library/?pg=1&find=hr_all_organization_units_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [pay_all_payrolls_f](https://www.enginatics.com/library/?pg=1&find=pay_all_payrolls_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [gl_ledgers](https://www.enginatics.com/library/?pg=1&find=gl_ledgers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [pay_consolidation_sets](https://www.enginatics.com/library/?pg=1&find=pay_consolidation_sets&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [per_time_periods](https://www.enginatics.com/library/?pg=1&find=per_time_periods&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [pay_cost_allocation_keyflex](https://www.enginatics.com/library/?pg=1&find=pay_cost_allocation_keyflex&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [pay_input_values_f](https://www.enginatics.com/library/?pg=1&find=pay_input_values_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [pay_element_types_f_vl](https://www.enginatics.com/library/?pg=1&find=pay_element_types_f_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [per_all_assignments_f](https://www.enginatics.com/library/?pg=1&find=per_all_assignments_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation), [per_all_people_f](https://www.enginatics.com/library/?pg=1&find=per_all_people_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation)

## Related Reports
[GL Account Analysis](/GL%20Account%20Analysis/ "GL Account Analysis Oracle EBS SQL Report"), [GL Account Distribution Analysis](/GL%20Account%20Distribution%20Analysis/ "GL Account Distribution Analysis Oracle EBS SQL Report"), [GL Account Analysis (Drilldown) (with inventory and WIP)](/GL%20Account%20Analysis%20%28Drilldown%29%20%28with%20inventory%20and%20WIP%29/ "GL Account Analysis (Drilldown) (with inventory and WIP) Oracle EBS SQL Report"), [CE Bank Statement and Reconciliation](/CE%20Bank%20Statement%20and%20Reconciliation/ "CE Bank Statement and Reconciliation Oracle EBS SQL Report"), [CE Cleared Transactions](/CE%20Cleared%20Transactions/ "CE Cleared Transactions Oracle EBS SQL Report"), [CE Transactions Available for Reconciliation](/CE%20Transactions%20Available%20for%20Reconciliation/ "CE Transactions Available for Reconciliation Oracle EBS SQL Report"), [CE Cash in Transit](/CE%20Cash%20in%20Transit/ "CE Cash in Transit Oracle EBS SQL Report"), [CE General Ledger Reconciliation](/CE%20General%20Ledger%20Reconciliation/ "CE General Ledger Reconciliation Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/PAY%20Payroll%20to%20GL%20Reconciliation/PAY%20Payroll%20to%20GL%20Reconciliation.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [PAY Payroll to GL Reconciliation 04-Dec-2026 121031.xlsx](https://www.enginatics.com/example/pay-payroll-to-gl-reconciliation/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation) |
| Blitz Report™ XML Import | [PAY_Payroll_to_GL_Reconciliation.xml](https://www.enginatics.com/xml/pay-payroll-to-gl-reconciliation/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation) |
| SQL Source | [PAY Payroll to GL Reconciliation.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/PAY%20Payroll%20to%20GL%20Reconciliation/PAY%20Payroll%20to%20GL%20Reconciliation.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/pay-payroll-to-gl-reconciliation/](https://www.enginatics.com/reports/pay-payroll-to-gl-reconciliation/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation) |


---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=pay-payroll-to-gl-reconciliation)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
