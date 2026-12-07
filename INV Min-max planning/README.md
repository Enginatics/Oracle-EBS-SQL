---
layout: default
last_modified_at: 2026-12-07
title: 'INV Min-max planning | Oracle EBS SQL Report'
description: 'Oracle''s Min-max planning report: Oracle''s min-max calculation runs for one organization, at organization or subinventory level, and the report lists the…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Inventory, Enginatics, INV, Min-max, planning, per_people_x, inv_min_max_temp, mtl_parameters'
permalink: /INV%20Min-max%20planning/
report_name: 'INV Min-max planning'
report_web_name: inv-min-max-planning
module: 'Inventory'
module_url: /modules/inventory/
---

# INV Min-max planning – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/inv-min-max-planning/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-min-max-planning) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-min-max-planning).
**Oracle EBS module:** [Inventory](/modules/inventory/ "Oracle EBS Inventory reports") · [all Inventory reports](/modules/inventory/)  

## Overview
Oracle's Min-max planning report: Oracle's min-max calculation runs for one organization, at organization or subinventory level, and the report lists the planned items. It never restocks, so no requisitions, move orders or jobs are created.

Exclude Subinventories deducts each item's on-hand quantity in those subinventories from the organization level result and recalculates the available and reorder quantities. The deduction is the on-hand quantity as Oracle's subinventory level planning counts it, which includes consigned stock and stock in locators or lots that are not nettable. Supply and demand tied to those subinventories still count.

An item with several categories in the category set is listed once per category.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-min-max-planning) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Organization Code, Planning Level, Subinventory, Exclude Subinventories, Item Selection, Category Set, Category From, Category To, Item From, Item To, Planner From, Planner To, Buyer From, Buyer To, Lot Control, Demand Cutoff Date, Demand Cutoff Date Offset, Supply Cutoff Date, Supply Cutoff Date Offset, Net Unreserved Orders, Net Reserved Orders, Net WIP Demand, Include PO Supply, Include Move Order Supply, Include WIP Supply, Include Interface Supply, Include Nonnettable

## Oracle EBS Tables Used
[per_people_x](https://www.enginatics.com/library/?pg=1&find=per_people_x&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-min-max-planning), [inv_min_max_temp](https://www.enginatics.com/library/?pg=1&find=inv_min_max_temp&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-min-max-planning), [mtl_parameters](https://www.enginatics.com/library/?pg=1&find=mtl_parameters&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-min-max-planning), [mtl_system_items_vl](https://www.enginatics.com/library/?pg=1&find=mtl_system_items_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-min-max-planning), [xxen_report_org_access](https://www.enginatics.com/library/?pg=1&find=xxen_report_org_access&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-min-max-planning)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-min-max-planning)

## Related Reports
[AP Invoices and Lines](/AP%20Invoices%20and%20Lines/ "AP Invoices and Lines Oracle EBS SQL Report"), [GL Account Distribution Analysis](/GL%20Account%20Distribution%20Analysis/ "GL Account Distribution Analysis Oracle EBS SQL Report"), [PO Approved Supplier List Upload](/PO%20Approved%20Supplier%20List%20Upload/ "PO Approved Supplier List Upload Oracle EBS SQL Report"), [INV Items](/INV%20Items/ "INV Items Oracle EBS SQL Report"), [PO Approved Supplier List](/PO%20Approved%20Supplier%20List/ "PO Approved Supplier List Oracle EBS SQL Report"), [INV Item Upload](/INV%20Item%20Upload/ "INV Item Upload Oracle EBS SQL Report"), [PO Supplier Scheduling On-Time Delivery](/PO%20Supplier%20Scheduling%20On-Time%20Delivery/ "PO Supplier Scheduling On-Time Delivery Oracle EBS SQL Report"), [INV Item Upload 11i](/INV%20Item%20Upload%2011i/ "INV Item Upload 11i Oracle EBS SQL Report"), [CAC Manufacturing Variance](/CAC%20Manufacturing%20Variance/ "CAC Manufacturing Variance Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/INV%20Min-max%20planning/INV%20Min-max%20planning.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-min-max-planning) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [INV Min-max planning 20-Mar-2019 194838.xlsx](https://www.enginatics.com/example/inv-min-max-planning/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-min-max-planning) |
| Blitz Report™ XML Import | [INV_Min_max_planning.xml](https://www.enginatics.com/xml/inv-min-max-planning/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-min-max-planning) |
| SQL Source | [INV Min-max planning.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/INV%20Min-max%20planning/INV%20Min-max%20planning.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/inv-min-max-planning/](https://www.enginatics.com/reports/inv-min-max-planning/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-min-max-planning) |


---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-min-max-planning)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-min-max-planning)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-min-max-planning)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-min-max-planning)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-min-max-planning)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-min-max-planning)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-min-max-planning)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
