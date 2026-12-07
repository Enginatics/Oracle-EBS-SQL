---
layout: default
last_modified_at: 2026-12-07
title: 'PER Accrual Balances | Oracle EBS SQL Report'
description: 'Leave balances of the employees enrolled in an accrual plan at the Effective Date, one row per assignment and plan. The figures are those of Oracle''s…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Human Resources, Enginatics, PER, Accrual, Balances, dual, per_jobs_vl, hr_all_positions_f_tl'
permalink: /PER%20Accrual%20Balances/
report_name: 'PER Accrual Balances'
report_web_name: per-accrual-balances
module: 'Human Resources'
module_url: /modules/human-resources/
---

# PER Accrual Balances – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/per-accrual-balances/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances).
**Oracle EBS module:** [Human Resources](/modules/human-resources/ "Oracle EBS Human Resources reports") · [all Human Resources reports](/modules/human-resources/)  

## Overview
Leave balances of the employees enrolled in an accrual plan at the Effective Date, one row per assignment and plan.

The figures are those of Oracle's accrual calculation at the Effective Date, as the Accruals window shows them. Accrual Term Start Date is the start of the plan's current accrual term. Accrued is the time accrued in the term, Taken the absences recorded for the plan in the term, Carried Over the time brought forward from the previous term, and Other Contributions the total of the other elements in the plan's net calculation rules, such as time bought or sold. Net Balance is Accrued less Taken plus Carried Over plus Other Contributions.

Leave Liability is the net balance times the unit rate. For a plan in days the unit rate is the annualized salary divided by Working Days per Year. For a plan in hours it is the salary of an employee on an hourly salary basis, otherwise the annualized salary divided by the annual working hours of the assignment. The salary is the latest approved salary at the Effective Date.

The calculation runs the accrual formula of the plan for every row. An enrollment whose formula fails, for example because its payroll has no periods for the whole accrual term, is listed without figures and with the error in Calculation Message. Calculation Errors only lists these enrollments.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Business Group, Effective Date, Accrual Plan, Accrual Category, Organization, Employee, Payroll, Supervisor, Supervisor Hierarchy, Working Days per Year, Minimum Net Balance, Calculation Errors only

## Oracle EBS Tables Used
[dual](https://www.enginatics.com/library/?pg=1&find=dual&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances), [per_jobs_vl](https://www.enginatics.com/library/?pg=1&find=per_jobs_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances), [hr_all_positions_f_tl](https://www.enginatics.com/library/?pg=1&find=hr_all_positions_f_tl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances), [per_grades_vl](https://www.enginatics.com/library/?pg=1&find=per_grades_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances), [hr_locations_all_vl](https://www.enginatics.com/library/?pg=1&find=hr_locations_all_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances), [per_all_people_f](https://www.enginatics.com/library/?pg=1&find=per_all_people_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances), [pay_all_payrolls_f](https://www.enginatics.com/library/?pg=1&find=pay_all_payrolls_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances), [pay_element_entries_f](https://www.enginatics.com/library/?pg=1&find=pay_element_entries_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances), [pay_input_values_f](https://www.enginatics.com/library/?pg=1&find=pay_input_values_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances), [pay_element_types_f](https://www.enginatics.com/library/?pg=1&find=pay_element_types_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances), [per_pay_proposals](https://www.enginatics.com/library/?pg=1&find=per_pay_proposals&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances), [per_time_period_types](https://www.enginatics.com/library/?pg=1&find=per_time_period_types&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances), [hr_all_organization_units_vl](https://www.enginatics.com/library/?pg=1&find=hr_all_organization_units_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances), [pay_accrual_plans](https://www.enginatics.com/library/?pg=1&find=pay_accrual_plans&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances), [pay_element_links_f](https://www.enginatics.com/library/?pg=1&find=pay_element_links_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances), [per_all_assignments_f](https://www.enginatics.com/library/?pg=1&find=per_all_assignments_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances), [per_pay_bases](https://www.enginatics.com/library/?pg=1&find=per_pay_bases&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances)

## Related Reports
[PER Absences](/PER%20Absences/ "PER Absences Oracle EBS SQL Report"), [PER Salary History](/PER%20Salary%20History/ "PER Salary History Oracle EBS SQL Report"), [PER Payroll Element Link Upload](/PER%20Payroll%20Element%20Link%20Upload/ "PER Payroll Element Link Upload Oracle EBS SQL Report"), [PER Employee Assignments](/PER%20Employee%20Assignments/ "PER Employee Assignments Oracle EBS SQL Report"), [PAY Gross to Net Summary](/PAY%20Gross%20to%20Net%20Summary/ "PAY Gross to Net Summary Oracle EBS SQL Report"), [PAY Element Entries](/PAY%20Element%20Entries/ "PAY Element Entries Oracle EBS SQL Report"), [PAY Payroll to GL Reconciliation](/PAY%20Payroll%20to%20GL%20Reconciliation/ "PAY Payroll to GL Reconciliation Oracle EBS SQL Report"), [PER Assignment History](/PER%20Assignment%20History/ "PER Assignment History Oracle EBS SQL Report"), [PER Position Upload](/PER%20Position%20Upload/ "PER Position Upload Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/PER%20Accrual%20Balances/PER%20Accrual%20Balances.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [PER Accrual Balances 04-Dec-2026 120926.xlsx](https://www.enginatics.com/example/per-accrual-balances/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances) |
| Blitz Report™ XML Import | [PER_Accrual_Balances.xml](https://www.enginatics.com/xml/per-accrual-balances/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances) |
| SQL Source | [PER Accrual Balances.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/PER%20Accrual%20Balances/PER%20Accrual%20Balances.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/per-accrual-balances/](https://www.enginatics.com/reports/per-accrual-balances/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances) |


---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-accrual-balances)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
