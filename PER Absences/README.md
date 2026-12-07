---
layout: default
last_modified_at: 2026-12-07
title: 'PER Absences | Oracle EBS SQL Report'
description: 'Absences that overlap the reporting period, one row per absence. An absence without an actual start date is listed by its projected dates, and an absence…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Human Resources, Enginatics, PER, Absences, per_jobs_vl, hr_all_positions_f_tl, per_grades_vl'
permalink: /PER%20Absences/
report_name: 'PER Absences'
report_web_name: per-absences
module: 'Human Resources'
module_url: /modules/human-resources/
---

# PER Absences – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/per-absences/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences).
**Oracle EBS module:** [Human Resources](/modules/human-resources/ "Oracle EBS Human Resources reports") · [all Human Resources reports](/modules/human-resources/)  

## Overview
Absences that overlap the reporting period, one row per absence. An absence without an actual start date is listed by its projected dates, and an absence without an end date counts as ongoing to Date To.

Organization, job, position, grade, location, supervisor and payroll are those of the primary assignment at the absence start.

Calendar Days in Period counts the days of the absence between Date From and Date To. Days in Period and Hours in Period are the recorded duration, apportioned by calendar days where the absence extends beyond the reporting period. They are blank for an absence without an end date.

Accrual Plan is the plan the assignment is enrolled in at the absence start whose absence element is that of the absence type.

Days Lost in Period adds the hours, divided by Working Hours per Day, to the days. Employee Absence Spells and Employee Days Lost total the listed absences of the employee, and Bradford Factor is the spells squared times the days lost. Restrict the absence category or type to the absences that should count, usually sickness.

Supervisor Hierarchy uses the reporting lines at Date To.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Business Group, Date From, Date To, Absence Type, Absence Category, Organization, Employee, Payroll, Supervisor, Supervisor Hierarchy, Open Absences Only, Working Hours per Day

## Oracle EBS Tables Used
[per_jobs_vl](https://www.enginatics.com/library/?pg=1&find=per_jobs_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences), [hr_all_positions_f_tl](https://www.enginatics.com/library/?pg=1&find=hr_all_positions_f_tl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences), [per_grades_vl](https://www.enginatics.com/library/?pg=1&find=per_grades_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences), [hr_locations_all_vl](https://www.enginatics.com/library/?pg=1&find=hr_locations_all_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences), [per_all_people_f](https://www.enginatics.com/library/?pg=1&find=per_all_people_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences), [pay_all_payrolls_f](https://www.enginatics.com/library/?pg=1&find=pay_all_payrolls_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences), [per_abs_attendance_reasons](https://www.enginatics.com/library/?pg=1&find=per_abs_attendance_reasons&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences), [pay_accrual_plans](https://www.enginatics.com/library/?pg=1&find=pay_accrual_plans&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences), [pay_element_links_f](https://www.enginatics.com/library/?pg=1&find=pay_element_links_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences), [pay_element_entries_f](https://www.enginatics.com/library/?pg=1&find=pay_element_entries_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences), [per_absence_attendances](https://www.enginatics.com/library/?pg=1&find=per_absence_attendances&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences), [hr_all_organization_units_vl](https://www.enginatics.com/library/?pg=1&find=hr_all_organization_units_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences), [per_abs_attendance_types_vl](https://www.enginatics.com/library/?pg=1&find=per_abs_attendance_types_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences), [per_all_assignments_f](https://www.enginatics.com/library/?pg=1&find=per_all_assignments_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences)

## Related Reports
[PER Accrual Balances](/PER%20Accrual%20Balances/ "PER Accrual Balances Oracle EBS SQL Report"), [PER Payroll Element Link Upload](/PER%20Payroll%20Element%20Link%20Upload/ "PER Payroll Element Link Upload Oracle EBS SQL Report"), [PER Salary History](/PER%20Salary%20History/ "PER Salary History Oracle EBS SQL Report"), [PER Assignment History](/PER%20Assignment%20History/ "PER Assignment History Oracle EBS SQL Report"), [PER New Hires](/PER%20New%20Hires/ "PER New Hires Oracle EBS SQL Report"), [PER Position Upload](/PER%20Position%20Upload/ "PER Position Upload Oracle EBS SQL Report"), [PER Employee Assignments](/PER%20Employee%20Assignments/ "PER Employee Assignments Oracle EBS SQL Report"), [PER Terminations and Separations](/PER%20Terminations%20and%20Separations/ "PER Terminations and Separations Oracle EBS SQL Report"), [GL Account Distribution Analysis](/GL%20Account%20Distribution%20Analysis/ "GL Account Distribution Analysis Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/PER%20Absences/PER%20Absences.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [PER Absences 04-Dec-2026 120905.xlsx](https://www.enginatics.com/example/per-absences/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences) |
| Blitz Report™ XML Import | [PER_Absences.xml](https://www.enginatics.com/xml/per-absences/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences) |
| SQL Source | [PER Absences.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/PER%20Absences/PER%20Absences.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/per-absences/](https://www.enginatics.com/reports/per-absences/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences) |


---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-absences)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
