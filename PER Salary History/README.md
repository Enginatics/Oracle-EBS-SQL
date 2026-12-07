---
layout: default
last_modified_at: 2026-12-07
title: 'PER Salary History | Oracle EBS SQL Report'
description: 'Salary proposals of employee assignments, each with the proposal before it. One row per salary proposal. With Latest Salary Only, the report lists one row…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Human Resources, Enginatics, PER, Salary, History, hr_all_organization_units_vl, per_jobs_vl, hr_all_positions_f_tl'
permalink: /PER%20Salary%20History/
report_name: 'PER Salary History'
report_web_name: per-salary-history
module: 'Human Resources'
module_url: /modules/human-resources/
---

# PER Salary History – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/per-salary-history/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history).
**Oracle EBS module:** [Human Resources](/modules/human-resources/ "Oracle EBS Human Resources reports") · [all Human Resources reports](/modules/human-resources/)  

## Overview
Salary proposals of employee assignments, each with the proposal before it. One row per salary proposal.

With Latest Salary Only, the report lists one row per assignment: the approved salary in force at the Effective Date, with the assignment, supervisor and grade rate as at that date. Without it, every proposal is listed with the assignment as at its change date.

Annualized Salary is the salary multiplied by the annualization factor of the salary basis; a Period salary basis without a factor uses the number of payroll periods per year. The Grade Rate columns show the grade rate of the salary basis for the grade of the assignment, multiplied by the grade annualization factor. Grade Range Position places the annualized salary between the grade rate minimum (0) and maximum (100), Compa Ratio is its percentage of the mid value.

Currency is the input currency of the element of the salary basis. Change Amount and Change Percent compare the amounts as entered, also where the salary basis changed between the two proposals.

Supervisor Hierarchy uses the reporting lines at the Effective Date.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Business Group, Effective Date, Change Date From, Change Date To, Latest Salary Only, Approved, Proposal Reason, Organization, Employee, Payroll, Grade, Supervisor, Supervisor Hierarchy, Change Percent Over, Next Salary Review Date From, Next Salary Review Date To

## Oracle EBS Tables Used
[hr_all_organization_units_vl](https://www.enginatics.com/library/?pg=1&find=hr_all_organization_units_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history), [per_jobs_vl](https://www.enginatics.com/library/?pg=1&find=per_jobs_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history), [hr_all_positions_f_tl](https://www.enginatics.com/library/?pg=1&find=hr_all_positions_f_tl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history), [hr_locations_all_vl](https://www.enginatics.com/library/?pg=1&find=hr_locations_all_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history), [per_all_people_f](https://www.enginatics.com/library/?pg=1&find=per_all_people_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history), [pay_all_payrolls_f](https://www.enginatics.com/library/?pg=1&find=pay_all_payrolls_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history), [per_assignment_status_types_tl](https://www.enginatics.com/library/?pg=1&find=per_assignment_status_types_tl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history), [pay_input_values_f](https://www.enginatics.com/library/?pg=1&find=pay_input_values_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history), [pay_element_types_f](https://www.enginatics.com/library/?pg=1&find=pay_element_types_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history), [per_time_period_types](https://www.enginatics.com/library/?pg=1&find=per_time_period_types&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history), [per_pay_proposals](https://www.enginatics.com/library/?pg=1&find=per_pay_proposals&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history), [per_all_assignments_f](https://www.enginatics.com/library/?pg=1&find=per_all_assignments_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history), [per_grades_vl](https://www.enginatics.com/library/?pg=1&find=per_grades_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history), [per_pay_bases](https://www.enginatics.com/library/?pg=1&find=per_pay_bases&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history), [per_performance_reviews](https://www.enginatics.com/library/?pg=1&find=per_performance_reviews&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history), [pay_grade_rules_f](https://www.enginatics.com/library/?pg=1&find=pay_grade_rules_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history)

## Related Reports
[PER Accrual Balances](/PER%20Accrual%20Balances/ "PER Accrual Balances Oracle EBS SQL Report"), [PER Absences](/PER%20Absences/ "PER Absences Oracle EBS SQL Report"), [PER Employee Assignments](/PER%20Employee%20Assignments/ "PER Employee Assignments Oracle EBS SQL Report"), [PAY Gross to Net Summary](/PAY%20Gross%20to%20Net%20Summary/ "PAY Gross to Net Summary Oracle EBS SQL Report"), [PER New Hires](/PER%20New%20Hires/ "PER New Hires Oracle EBS SQL Report"), [GL Account Distribution Analysis](/GL%20Account%20Distribution%20Analysis/ "GL Account Distribution Analysis Oracle EBS SQL Report"), [PER Assignment History](/PER%20Assignment%20History/ "PER Assignment History Oracle EBS SQL Report"), [PER Position Upload](/PER%20Position%20Upload/ "PER Position Upload Oracle EBS SQL Report"), [GL Account Analysis](/GL%20Account%20Analysis/ "GL Account Analysis Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/PER%20Salary%20History/PER%20Salary%20History.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [PER Salary History 04-Dec-2026 121009.xlsx](https://www.enginatics.com/example/per-salary-history/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history) |
| Blitz Report™ XML Import | [PER_Salary_History.xml](https://www.enginatics.com/xml/per-salary-history/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history) |
| SQL Source | [PER Salary History.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/PER%20Salary%20History/PER%20Salary%20History.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/per-salary-history/](https://www.enginatics.com/reports/per-salary-history/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history) |


---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-salary-history)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
