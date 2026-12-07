---
layout: default
last_modified_at: 2026-12-07
title: 'PER Employee Assignments | Oracle EBS SQL Report'
description: 'Master data report showing the employee demographic information including name, gender SSN, birthdate, age, nationality, effective start date, and…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Human Resources, Enginatics, PER, Employee, Assignments, fnd_user, per_phones, per_all_people_f'
permalink: /PER%20Employee%20Assignments/
report_name: 'PER Employee Assignments'
report_web_name: per-employee-assignments
module: 'Human Resources'
module_url: /modules/human-resources/
---

# PER Employee Assignments – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/per-employee-assignments/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments).
**Oracle EBS module:** [Human Resources](/modules/human-resources/ "Oracle EBS Human Resources reports") · [all Human Resources reports](/modules/human-resources/)  

## Overview
Master data report showing the employee demographic information including name, gender SSN, birthdate, age, nationality, effective start date, and additional profile information.

Detail Level Costing adds one row per assignment cost allocation valid at the Effective Date, with the proportion, the total proportion of the assignment and the cost allocation flexfield. The individual cost segment columns are shown when a Business Group is selected. Assignments without assignment-level costing show blank costing columns.

Detail Levels Extra Information and Person Extra Information list one row per assignment or person extra information record. Select an Information Type to show its segments as columns.

Detail Level Payment Methods lists one row per personal payment method of the assignment valid at the Effective Date, with the bank account segments of the legislations of the selected business groups as columns. Third Party Payee names the person or organization a third party payment method pays.

Contacts, person extra information and contracts belong to the person. They are listed once, on the person's primary employee assignment, or on a row without assignment.

Contract Start Date and Contract End Date are the dates the contract became and ceased to be active, Contract Expected End Date is the start date plus the contract duration.

Latest Hire Date, the termination dates and Leaving Reason come from the person's latest period of service starting on or before the Effective Date. Headcount and FTE are the assignment budget values at the Effective Date and are blank where none are maintained. Age Band and Service Band follow the Age and Service Yrs columns.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Person Full Name, User Name, Person Type, Assignment Organization, Business Group, Supervisor, Supervisor Hierarchy, Active Workforce only, Without Supervisor, Probation Ending within Days, Effective Date, Flexfield Context, Detail Level, Information Type, Contact Relationship, Costing Total Not 100%

## Oracle EBS Tables Used
[fnd_user](https://www.enginatics.com/library/?pg=1&find=fnd_user&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments), [per_phones](https://www.enginatics.com/library/?pg=1&find=per_phones&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments), [per_all_people_f](https://www.enginatics.com/library/?pg=1&find=per_all_people_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments), [per_pay_bases](https://www.enginatics.com/library/?pg=1&find=per_pay_bases&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments), [per_assignment_budget_values_f](https://www.enginatics.com/library/?pg=1&find=per_assignment_budget_values_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments), [hr_all_organization_units_vl](https://www.enginatics.com/library/?pg=1&find=hr_all_organization_units_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments), [per_person_types_v](https://www.enginatics.com/library/?pg=1&find=per_person_types_v&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments), [per_all_assignments_f](https://www.enginatics.com/library/?pg=1&find=per_all_assignments_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments), [per_assignment_status_types_v](https://www.enginatics.com/library/?pg=1&find=per_assignment_status_types_v&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments), [per_jobs_vl](https://www.enginatics.com/library/?pg=1&find=per_jobs_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments), [per_all_positions](https://www.enginatics.com/library/?pg=1&find=per_all_positions&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments), [hr_all_positions_f_tl](https://www.enginatics.com/library/?pg=1&find=hr_all_positions_f_tl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments), [per_grades_vl](https://www.enginatics.com/library/?pg=1&find=per_grades_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments), [hr_locations_all](https://www.enginatics.com/library/?pg=1&find=hr_locations_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments), [gl_ledgers](https://www.enginatics.com/library/?pg=1&find=gl_ledgers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments), [per_addresses](https://www.enginatics.com/library/?pg=1&find=per_addresses&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments), [fnd_territories_vl](https://www.enginatics.com/library/?pg=1&find=fnd_territories_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments), [pay_all_payrolls_f](https://www.enginatics.com/library/?pg=1&find=pay_all_payrolls_f&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments), [per_periods_of_service](https://www.enginatics.com/library/?pg=1&find=per_periods_of_service&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments)

## Related Reports
[GL Account Distribution Analysis](/GL%20Account%20Distribution%20Analysis/ "GL Account Distribution Analysis Oracle EBS SQL Report"), [PER Salary History](/PER%20Salary%20History/ "PER Salary History Oracle EBS SQL Report"), [PER Person Assignment Upload](/PER%20Person%20Assignment%20Upload/ "PER Person Assignment Upload Oracle EBS SQL Report"), [PAY Hire to Retire Tracker](/PAY%20Hire%20to%20Retire%20Tracker/ "PAY Hire to Retire Tracker Oracle EBS SQL Report"), [GL Account Analysis](/GL%20Account%20Analysis/ "GL Account Analysis Oracle EBS SQL Report"), [PAY Element Entries](/PAY%20Element%20Entries/ "PAY Element Entries Oracle EBS SQL Report"), [PER Accrual Balances](/PER%20Accrual%20Balances/ "PER Accrual Balances Oracle EBS SQL Report"), [PAY Payroll to GL Reconciliation](/PAY%20Payroll%20to%20GL%20Reconciliation/ "PAY Payroll to GL Reconciliation Oracle EBS SQL Report"), [GL Account Analysis (Drilldown) (with inventory and WIP)](/GL%20Account%20Analysis%20%28Drilldown%29%20%28with%20inventory%20and%20WIP%29/ "GL Account Analysis (Drilldown) (with inventory and WIP) Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/PER%20Employee%20Assignments/PER%20Employee%20Assignments.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [PER Employee Assignments 03-Aug-2020 171732.xlsx](https://www.enginatics.com/example/per-employee-assignments/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments) |
| Blitz Report™ XML Import | [PER_Employee_Assignments.xml](https://www.enginatics.com/xml/per-employee-assignments/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments) |
| SQL Source | [PER Employee Assignments.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/PER%20Employee%20Assignments/PER%20Employee%20Assignments.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/per-employee-assignments/](https://www.enginatics.com/reports/per-employee-assignments/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments) |

## Case Study & Technical Analysis: PER Employee Assignments Report

### Executive Summary

The PER Employee Assignments report is a comprehensive master data report that provides a detailed, date-effective view of employee demographic and assignment information within Oracle Human Resources (HR). It consolidates critical employee profile data, including name, gender, birthdate, and nationality, alongside key assignment details such as organization, job, position, grade, location, and payroll. This report is an indispensable tool for HR professionals, payroll administrators, and managers for workforce analysis, compliance reporting, and maintaining accurate employee records.

### Business Challenge

Managing accurate and up-to-date employee information across a dynamic organization is a significant operational challenge. Human Resources and Payroll teams often struggle with:

-   **Fragmented Employee Data:** Core employee demographic data and their various assignment details (job, department, location, pay, etc.) are spread across multiple forms and tables in Oracle HR, making it difficult to get a single, holistic view.
-   **Historical Data Challenges:** Employee assignments change frequently due to promotions, transfers, or reorganizations. Retrieving accurate historical assignment information for a specific date (e.g., for an audit or a past event) is cumbersome with standard tools.
-   **Compliance and Reporting:** Generating accurate headcount reports, organizational charts, or diversity statistics for compliance and internal reporting purposes requires consolidated and easily accessible data.
-   **Manual Data Verification:** Verifying the accuracy of employee records for audits, benefit enrollments, or system integrations often involves manually cross-referencing information, which is inefficient and prone to errors.

### The Solution

This report provides a consolidated, date-effective, and easily auditable view of employee assignments, streamlining HR and payroll operations.

-   **Comprehensive Employee Profile:** It presents a single, detailed line for each employee assignment, combining core demographic information with all relevant assignment attributes. This offers an immediate and complete picture of an employee's status.
-   **Date-Effective Historical Analysis:** The crucial "Effective Date" parameter allows users to view employee assignments as they existed on any given date in the past or present. This is vital for historical analysis, legal compliance, and accurate retrospective reporting.
-   **Streamlined Workforce Reporting:** With flexible filtering options, HR can quickly generate reports for headcount analysis, organizational structure reviews, or specific employee populations, supporting strategic workforce planning.
-   **Improved Data Quality:** By providing an easy way to review all assignment details, the report helps HR professionals identify and correct data inconsistencies proactively, ensuring high data quality across the HR system.

### Technical Architecture (High Level)

The report queries core Oracle HR tables, focusing on date-effective employee and assignment data.

-   **Primary Tables Involved:**
    -   `per_all_people_f` (the central date-effective table for employee demographic data).
    -   `per_all_assignments_f` (the central date-effective table for employee assignment details).
    -   `hr_all_organization_units_vl` (for organization names and hierarchy).
    -   `per_jobs_vl` and `per_all_positions` (for job and position details).
    -   `per_assignment_status_types_v` (for assignment status descriptions).
    -   `fnd_user` (to link to Oracle users if applicable).
-   **Logical Relationships:** The report uses the `Effective Date` to select the correct records from the date-effective `per_all_people_f` and `per_all_assignments_f` tables. It then joins these to various lookup and definition tables to present the full, descriptive details of each employee's assignment at that point in time.

### Parameters & Filtering

The report offers flexible parameters for targeted workforce analysis:

-   **Employee Identification:** Filter by `Person Full Name`, `User Name`, or specific `Person Type` (e.g., 'Employee', 'Contingent Worker').
-   **Organizational Context:** `Assignment Organization` and `Business Group` allow for filtering by specific departments or legal entities.
-   **Effective Date:** The most critical parameter, allowing users to define the point in time for which they want to retrieve assignment data.
-   **Flexfield Context:** Enables the inclusion of Descriptive Flexfield (DFF) attributes relevant to the assignment or person.

### Performance & Optimization

As a master data report that deals with date-effective tables, it is optimized for efficient retrieval of historical information.

-   **Date-Effective Filtering:** The `Effective Date` parameter is crucial. Oracle's date-effective tables (`_F` tables) are designed and indexed to efficiently retrieve the correct record version for a given date, ensuring fast performance even when querying historical data.
-   **Primary Key Joins:** The queries use primary keys (e.g., `person_id`, `assignment_id`) to perform efficient joins across the various HR tables.

### FAQ

**1. What is a 'date-effective' table in Oracle HR and why is it important for this report?**
   A date-effective table (like `per_all_people_f` or `per_all_assignments_f`) stores historical changes to records. Instead of overwriting data, a new record is created with new effective start and end dates. This report leverages this structure, using the `Effective Date` parameter to retrieve the exact state of an employee's record at any given point in time.

**2. Can this report show an employee's salary information?**
   While the report shows `Payrolls`, it typically does not directly display sensitive salary information due to security considerations. Salary details are usually stored in separate, more restricted tables and require specific security setups to be reported. However, the framework could be extended to include this data with appropriate access controls.

**3. How can I use this report to create an organizational chart?**
   This report provides the foundational data for an organizational chart by listing employees and their reporting organizations/jobs. While it doesn't graphically render the chart, the hierarchical information (e.g., manager-employee relationships, department structures) can be exported to tools like Excel or specialized charting software to build an organizational chart.

---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=per-employee-assignments)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
