---
layout: default
last_modified_at: 2026-12-28
title: 'MSC Pegging Hierarchy | Oracle EBS SQL Report'
description: 'ASCP Pegging Hierarchy. This report shows the pegging hierarchy from the Top Level Demand. The planned order QOH status columns show how far the supplies…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Advanced Supply Chain Planning, Enginatics, MSC, Pegging, Hierarchy, msc_boms, msc_safety_stocks, msc_supplies'
permalink: /MSC%20Pegging%20Hierarchy/
report_name: 'MSC Pegging Hierarchy'
report_web_name: msc-pegging-hierarchy
module: 'Advanced Supply Chain Planning'
module_url: /modules/advanced-supply-chain-planning/
---

# MSC Pegging Hierarchy – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/msc-pegging-hierarchy/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy).
**Oracle EBS module:** [Advanced Supply Chain Planning](/modules/advanced-supply-chain-planning/ "Oracle EBS Advanced Supply Chain Planning reports") · [all Advanced Supply Chain Planning reports](/modules/advanced-supply-chain-planning/)  

## Overview
ASCP Pegging Hierarchy. This report shows the pegging hierarchy from the Top Level Demand.

The planned order QOH status columns show how far the supplies pegged to a demand are on-hand quantity: Full when all of them are on hand, Partial when some are, None when none is. A planned order is rated by the supplies pegged to its component demands, down through the planned orders below it; a planned order with no demand pegged below it counts as not on hand. Supply Plan Ord Qoh Sts is the status of the planned order of the row, End Peg Plan Ord Qoh Sts that of the whole pegging tree of the end demand peg, and End Assembly Plan Ord Qoh Sts that of all pegging of the end assembly's demand order, repeated on each of its rows.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Planning Instance, Plan, Organization, Show Source Org. Pegging, Category Set, Category, End Assembly, Item, Project, Planner, Buyer, Make / Buy, Supply Type, Supplier, Supply Date From, Supply Date To, Exception, Demand Origination, Demand Order, Other Demand Origination, Exclude Other Demand, Demand Date From, Demand Date To, Pegging, Show End Pegs Only, Show Item Descriptive Attributes

## Oracle EBS Tables Used
[msc_boms](https://www.enginatics.com/library/?pg=1&find=msc_boms&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy), [msc_safety_stocks](https://www.enginatics.com/library/?pg=1&find=msc_safety_stocks&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy), [msc_supplies](https://www.enginatics.com/library/?pg=1&find=msc_supplies&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy), [msc_exception_details](https://www.enginatics.com/library/?pg=1&find=msc_exception_details&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy), [msc_full_pegging](https://www.enginatics.com/library/?pg=1&find=msc_full_pegging&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy), [msc_system_items](https://www.enginatics.com/library/?pg=1&find=msc_system_items&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy), [msc_plans](https://www.enginatics.com/library/?pg=1&find=msc_plans&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy), [msc_plan_organizations](https://www.enginatics.com/library/?pg=1&find=msc_plan_organizations&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy), [msc_item_categories](https://www.enginatics.com/library/?pg=1&find=msc_item_categories&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy), [msc_category_sets](https://www.enginatics.com/library/?pg=1&find=msc_category_sets&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy), [msc_demands](https://www.enginatics.com/library/?pg=1&find=msc_demands&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy)

## Related Reports
[MSC Plan Order Upload](/MSC%20Plan%20Order%20Upload/ "MSC Plan Order Upload Oracle EBS SQL Report"), [MSC Plan Orders](/MSC%20Plan%20Orders/ "MSC Plan Orders Oracle EBS SQL Report"), [MSC Horizontal Plan](/MSC%20Horizontal%20Plan/ "MSC Horizontal Plan Oracle EBS SQL Report"), [MSC Exceptions](/MSC%20Exceptions/ "MSC Exceptions Oracle EBS SQL Report"), [MSC Vertical Plan](/MSC%20Vertical%20Plan/ "MSC Vertical Plan Oracle EBS SQL Report"), [MRP Plan Orders](/MRP%20Plan%20Orders/ "MRP Plan Orders Oracle EBS SQL Report"), [CAC ICP PII Inventory and Intransit Value (Period-End)](/CAC%20ICP%20PII%20Inventory%20and%20Intransit%20Value%20%28Period-End%29/ "CAC ICP PII Inventory and Intransit Value (Period-End) Oracle EBS SQL Report"), [CAC ICP PII Inventory Pending Cost Adjustment](/CAC%20ICP%20PII%20Inventory%20Pending%20Cost%20Adjustment/ "CAC ICP PII Inventory Pending Cost Adjustment Oracle EBS SQL Report"), [CAC Inventory and Intransit Value (Period-End) - Discrete/OPM](/CAC%20Inventory%20and%20Intransit%20Value%20%28Period-End%29%20-%20Discrete-OPM/ "CAC Inventory and Intransit Value (Period-End) - Discrete/OPM Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/MSC%20Pegging%20Hierarchy/MSC%20Pegging%20Hierarchy.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [MSC Pegging Hierarchy - Pivot Full Hierarchy (Default) 26-Sep-2026 174700.xlsm](https://www.enginatics.com/example/msc-pegging-hierarchy/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy) |
| Blitz Report™ XML Import | [MSC_Pegging_Hierarchy.xml](https://www.enginatics.com/xml/msc-pegging-hierarchy/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy) |
| SQL Source | [MSC Pegging Hierarchy.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/MSC%20Pegging%20Hierarchy/MSC%20Pegging%20Hierarchy.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/msc-pegging-hierarchy/](https://www.enginatics.com/reports/msc-pegging-hierarchy/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy) |

## MSC Pegging Hierarchy - Case Study & Technical Analysis

### Executive Summary
The **MSC Pegging Hierarchy** report provides a deep-dive view into the complex supply chain relationships established by ASCP. It traces the lineage from a top-level demand (like a Sales Order) down through all levels of the Bill of Materials and distribution network to the ultimate supply source.

### Business Challenge
In a multi-org, multi-level supply chain, it's hard to know "why" a supply order exists.
-   **Traceability:** "This Purchase Order is for a raw material. Which specific customer order is it supporting?"
-   **Impact Analysis:** "If this shipment from the supplier is delayed, which finished goods in which distribution centers will be affected?"
-   **Allocation:** "We have limited supply. Which orders should we prioritize?"

### Solution
The **MSC Pegging Hierarchy** report visualizes the full pegging tree.

**Key Features:**
-   **End-to-End Trace:** Links Independent Demand (SO) -> Dependent Demand (WIP) -> Supply (PO/Work Order).
-   **Multi-Org:** Can trace pegging across different organizations (e.g., Factory -> Distribution Center).
-   **Details:** Shows dates, quantities, and order numbers at each level of the hierarchy.

### Technical Architecture
The report uses the `MSC_FULL_PEGGING` table, which stores the parent-child links generated by the planning engine.

#### Key Tables and Views
-   **`MSC_FULL_PEGGING`**: The core table storing the graph of transaction links.
-   **`MSC_DEMANDS`**: Details of the demand side.
-   **`MSC_SUPPLIES`**: Details of the supply side.
-   **`MSC_SYSTEM_ITEMS`**: Item attributes.

#### Core Logic
1.  **Root Selection:** Starts with a specific demand or supply transaction.
2.  **Recursive Traversal:** Uses a `CONNECT BY` query (or recursive CTE) to traverse the `MSC_FULL_PEGGING` table up or down the tree.
3.  **Enrichment:** Joins to the supply/demand tables to get human-readable details.

### Business Impact
-   **Customer Service:** Enables accurate "Available to Promise" (ATP) checks and proactive notification of delays.
-   **Inventory Management:** Helps identify "orphan" supply that can be cancelled.
-   **Supply Chain Visibility:** Provides a clear map of material flow across the enterprise.

---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=msc-pegging-hierarchy)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
