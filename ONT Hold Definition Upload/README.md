---
layout: default
last_modified_at: 2026-12-21
title: 'ONT Hold Definition Upload | Oracle EBS SQL Report'
description: 'Creates and updates Order Management hold definitions and their authorizations - the Excel equivalent of the Holds window (Order Management > Setup >…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Enginatics, R12 only, Upload, ONT, Hold, Definition, fnd_application, fnd_responsibility_vl, oe_hold_definitions'
permalink: /ONT%20Hold%20Definition%20Upload/
report_name: 'ONT Hold Definition Upload'
report_web_name: ont-hold-definition-upload
---

# ONT Hold Definition Upload – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/ont-hold-definition-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload).

## Overview
Creates and updates Order Management hold definitions and their authorizations - the Excel equivalent of the Holds window (Order Management > Setup > Orders > Holds).

The upload has one row per hold and authorization; a hold without authorizations has one row with a blank Responsibility. Download the holds, change the hold or authorization columns and upload, or add rows for new holds and new authorizations. Set Delete Authorization to Yes to delete the authorization of a row.

The form's rules apply: hold names are unique regardless of case, a workflow item needs a workflow activity of that item, changing the workflow item clears the activity, Progress Workflow on Release needs a workflow item, and Apply to Order and Line needs the order line workflow. The effective dates of seeded holds cannot be changed, and their workflow item and activity only when profile OM: Modify Seeded Holds is Yes. An authorization overlapping another of the same responsibility and action is rejected; authorization dates outside the hold's effective dates give a warning.

A hold without authorizations for an action can be applied or released by every responsibility; once it has an authorization for an action, only the authorized responsibilities can perform it. Holds are identified by their name, which cannot be changed here. Holds cannot be deleted, as in the form.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Upload Mode, Hold Name, Hold Type, Responsibility

## Oracle EBS Tables Used
[fnd_application](https://www.enginatics.com/library/?pg=1&find=fnd_application&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload), [fnd_responsibility_vl](https://www.enginatics.com/library/?pg=1&find=fnd_responsibility_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload), [oe_hold_definitions](https://www.enginatics.com/library/?pg=1&find=oe_hold_definitions&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload), [wf_item_types_vl](https://www.enginatics.com/library/?pg=1&find=wf_item_types_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload), [oe_hold_authorizations](https://www.enginatics.com/library/?pg=1&find=oe_hold_authorizations&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload), [R12 only](https://www.enginatics.com/library/?pg=1&category%5B%5D=R12%20only&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload), [Upload](https://www.enginatics.com/library/?pg=1&category%5B%5D=Upload&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload)

## Related Reports
[AR Customer Upload](/AR%20Customer%20Upload/ "AR Customer Upload Oracle EBS SQL Report"), [AR Customers and Sites](/AR%20Customers%20and%20Sites/ "AR Customers and Sites Oracle EBS SQL Report"), [INV Item Upload 11i](/INV%20Item%20Upload%2011i/ "INV Item Upload 11i Oracle EBS SQL Report"), [ONT Order Hold Upload](/ONT%20Order%20Hold%20Upload/ "ONT Order Hold Upload Oracle EBS SQL Report"), [INV Items](/INV%20Items/ "INV Items Oracle EBS SQL Report"), [ONT Order to Cash Tracker](/ONT%20Order%20to%20Cash%20Tracker/ "ONT Order to Cash Tracker Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/ONT%20Hold%20Definition%20Upload/ONT%20Hold%20Definition%20Upload.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [ONT Hold Definition Upload 16-Dec-2026 180128.xlsx](https://www.enginatics.com/example/ont-hold-definition-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload) |
| Blitz Report™ XML Import | [ONT_Hold_Definition_Upload.xml](https://www.enginatics.com/xml/ont-hold-definition-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload) |
| SQL Source | [ONT Hold Definition Upload.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/ONT%20Hold%20Definition%20Upload/ONT%20Hold%20Definition%20Upload.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/ont-hold-definition-upload/](https://www.enginatics.com/reports/ont-hold-definition-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload) |


---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ont-hold-definition-upload)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
