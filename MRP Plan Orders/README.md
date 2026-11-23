---
layout: default
last_modified_at: 2026-11-23
title: 'MRP Plan Orders | Oracle EBS SQL Report'
description: 'MRP: Export Supply and Demand Orders from the Planners Workbench. – Oracle EBS Master Scheduling/MRP SQL report: free SQL, parameters and tables used.'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Master Scheduling/MRP, Enginatics, MRP, Plan, Orders, mtl_system_items_b, mtl_categories_kfv, hr_locations'
permalink: /MRP%20Plan%20Orders/
report_name: 'MRP Plan Orders'
report_web_name: mrp-plan-orders
module: 'Master Scheduling/MRP'
module_url: /modules/master-scheduling-mrp/
---

# MRP Plan Orders – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/mrp-plan-orders/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders).
**Oracle EBS module:** [Master Scheduling/MRP](/modules/master-scheduling-mrp/ "Oracle EBS Master Scheduling/MRP reports") · [all Master Scheduling/MRP reports](/modules/master-scheduling-mrp/)  

## Overview
MRP: Export Supply and Demand Orders from the Planners Workbench.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Organization Code, Plan, Source Organization Code, Category Set, Category, Item, Item Type, Supply/Demand, Planner, Buyer, Make/Buy, Order Type, Exclude Onhand Supply, Suggested Due Date From, Suggested Due Date To, Suggested Start Date From, Suggested Start Date To

## Oracle EBS Tables Used
[mtl_system_items_b](https://www.enginatics.com/library/?pg=1&find=mtl_system_items_b&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders), [mtl_categories_kfv](https://www.enginatics.com/library/?pg=1&find=mtl_categories_kfv&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders), [hr_locations](https://www.enginatics.com/library/?pg=1&find=hr_locations&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders), [mtl_system_items_vl](https://www.enginatics.com/library/?pg=1&find=mtl_system_items_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders), [mrp_orders_sc_v](https://www.enginatics.com/library/?pg=1&find=mrp_orders_sc_v&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders), [dual](https://www.enginatics.com/library/?pg=1&find=dual&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders), [mrp_workbench_display_options](https://www.enginatics.com/library/?pg=1&find=mrp_workbench_display_options&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders), [mrp_plans_sc_v](https://www.enginatics.com/library/?pg=1&find=mrp_plans_sc_v&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders), [xxen_report_org_access](https://www.enginatics.com/library/?pg=1&find=xxen_report_org_access&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders)

## Related Reports
[INV Item Upload](/INV%20Item%20Upload/ "INV Item Upload Oracle EBS SQL Report"), [INV Items](/INV%20Items/ "INV Items Oracle EBS SQL Report"), [INV Item Upload 11i](/INV%20Item%20Upload%2011i/ "INV Item Upload 11i Oracle EBS SQL Report"), [WIP Discrete Job Shortage](/WIP%20Discrete%20Job%20Shortage/ "WIP Discrete Job Shortage Oracle EBS SQL Report"), [MSC Horizontal Plan](/MSC%20Horizontal%20Plan/ "MSC Horizontal Plan Oracle EBS SQL Report"), [CST Supply Chain Indented Bills of Material Cost](/CST%20Supply%20Chain%20Indented%20Bills%20of%20Material%20Cost/ "CST Supply Chain Indented Bills of Material Cost Oracle EBS SQL Report"), [MRP Pegging](/MRP%20Pegging/ "MRP Pegging Oracle EBS SQL Report"), [WIP Required Components](/WIP%20Required%20Components/ "WIP Required Components Oracle EBS SQL Report"), [CAC Intercompany SO Price List vs. Item Cost Comparison](/CAC%20Intercompany%20SO%20Price%20List%20vs-%20Item%20Cost%20Comparison/ "CAC Intercompany SO Price List vs. Item Cost Comparison Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/MRP%20Plan%20Orders/MRP%20Plan%20Orders.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [MRP Plan Orders 02-Aug-2025 075019.xlsx](https://www.enginatics.com/example/mrp-plan-orders/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders) |
| Blitz Report™ XML Import | [MRP_Plan_Orders.xml](https://www.enginatics.com/xml/mrp-plan-orders/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders) |
| SQL Source | [MRP Plan Orders.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/MRP%20Plan%20Orders/MRP%20Plan%20Orders.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/mrp-plan-orders/](https://www.enginatics.com/reports/mrp-plan-orders/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders) |

## MRP Plan Orders - Case Study & Technical Analysis

### Executive Summary
The **MRP Plan Orders** report is a comprehensive export of the "Supply/Demand" window in the Planner's Workbench. It lists every single transaction (supply or demand) considered by the plan, providing a complete picture of the material situation for selected items.

### Business Challenge
Planners often need to analyze planning data outside of the Oracle forms.
-   **Mass Analysis:** "I want to see all planned orders for my 500 items in Excel so I can filter by date and supplier."
-   **Supplier Collaboration:** "I need to send a list of all upcoming requirements to my key supplier."
-   **Audit:** "I need to verify that the plan included the On-Hand inventory correctly."

### Solution
The **MRP Plan Orders** report dumps the detailed supply/demand list.

**Key Features:**
-   **Comprehensive Scope:** Includes On-Hand, Purchase Orders, Work Orders, Planned Orders, Sales Orders, and Forecasts.
-   **Actionable Data:** Shows "Action Messages" (e.g., "Release", "Reschedule In", "Cancel").
-   **Date Visibility:** Displays both the "Suggested Date" (when MRP wants it) and the "Old Date" (when it is currently scheduled).

### Technical Architecture
The report replicates the query behind the Planner's Workbench Supply/Demand view.

#### Key Tables and Views
-   **`MRP_ORDERS_SC_V`**: A complex view that unions all supply and demand sources (WIP, PO, OE, MRP) into a single structure.
-   **`MRP_RECOMMENDATIONS`**: Stores the new planned orders generated by the engine.
-   **`MRP_GROSS_REQUIREMENTS`**: Stores the demand side.

#### Core Logic
1.  **Aggregation:** The view combines data from disparate modules (Inventory, Purchasing, WIP, Order Management) and the MRP plan tables.
2.  **Filtering:** Applies filters for Plan Name, Organization, and Item.
3.  **Sorting:** Typically sorts by Due Date to show the chronological flow of inventory.

### Business Impact
-   **Operational Efficiency:** Allows planners to work in Excel, where they can easily sort, filter, and pivot the data.
-   **Supplier Management:** Provides a clean, formatted list of future requirements to share with vendors.
-   **Data Validation:** Serves as a primary tool for debugging why the plan generated specific results.

---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=mrp-plan-orders)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
