---
layout: default
last_modified_at: 2026-12-28
title: 'INV Cycle count hit/miss analysis | Oracle EBS SQL Report'
description: 'Imported Oracle standard Cycle count hit/miss analysis report Source: Cycle count hit/miss analysis (XML) Short Name: INVARHMAXML DB package…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Inventory, Enginatics, INV, Cycle, count, hit/miss, mfg_lookups, mtl_abc_classes, mtl_cycle_count_classes'
permalink: /INV%20Cycle%20count%20hit-miss%20analysis/
report_name: 'INV Cycle count hit/miss analysis'
report_web_name: inv-cycle-count-hit-miss-analysis
module: 'Inventory'
module_url: /modules/inventory/
---

# INV Cycle count hit/miss analysis – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/inv-cycle-count-hit-miss-analysis/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis).
**Oracle EBS module:** [Inventory](/modules/inventory/ "Oracle EBS Inventory reports") · [all Inventory reports](/modules/inventory/)  

## Overview
Imported Oracle standard Cycle count hit/miss analysis report
Source: Cycle count hit/miss analysis (XML)
Short Name: INVARHMA_XML
DB package: INV_INVARHMA_XMLP_PKG

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Organization Code, Cycle Count Name, Count Date From, Count Date To

## Oracle EBS Tables Used
[mfg_lookups](https://www.enginatics.com/library/?pg=1&find=mfg_lookups&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis), [mtl_abc_classes](https://www.enginatics.com/library/?pg=1&find=mtl_abc_classes&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis), [mtl_cycle_count_classes](https://www.enginatics.com/library/?pg=1&find=mtl_cycle_count_classes&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis), [mtl_item_locations_kfv](https://www.enginatics.com/library/?pg=1&find=mtl_item_locations_kfv&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis), [mtl_system_items_vl](https://www.enginatics.com/library/?pg=1&find=mtl_system_items_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis), [org_organization_definitions](https://www.enginatics.com/library/?pg=1&find=org_organization_definitions&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis), [gl_ledgers](https://www.enginatics.com/library/?pg=1&find=gl_ledgers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis), [mtl_cycle_count_headers](https://www.enginatics.com/library/?pg=1&find=mtl_cycle_count_headers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis), [xxen_report_org_access](https://www.enginatics.com/library/?pg=1&find=xxen_report_org_access&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis), [mtl_cycle_count_items](https://www.enginatics.com/library/?pg=1&find=mtl_cycle_count_items&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis), [mtl_cycle_count_entries](https://www.enginatics.com/library/?pg=1&find=mtl_cycle_count_entries&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis)

## Related Reports
[INV Cycle count open requests listing](/INV%20Cycle%20count%20open%20requests%20listing/ "INV Cycle count open requests listing Oracle EBS SQL Report"), [INV Cycle count unscheduled items](/INV%20Cycle%20count%20unscheduled%20items/ "INV Cycle count unscheduled items Oracle EBS SQL Report"), [INV Cycle count listing](/INV%20Cycle%20count%20listing/ "INV Cycle count listing Oracle EBS SQL Report"), [INV Cycle count entries and adjustments](/INV%20Cycle%20count%20entries%20and%20adjustments/ "INV Cycle count entries and adjustments Oracle EBS SQL Report"), [INV Cycle counts pending approval](/INV%20Cycle%20counts%20pending%20approval/ "INV Cycle counts pending approval Oracle EBS SQL Report"), [INV Items](/INV%20Items/ "INV Items Oracle EBS SQL Report"), [INV Item Upload](/INV%20Item%20Upload/ "INV Item Upload Oracle EBS SQL Report"), [INV Cycle count schedule requests](/INV%20Cycle%20count%20schedule%20requests/ "INV Cycle count schedule requests Oracle EBS SQL Report"), [INV Material Transactions](/INV%20Material%20Transactions/ "INV Material Transactions Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/INV%20Cycle%20count%20hit-miss%20analysis/INV%20Cycle%20count%20hit-miss%20analysis.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [INV Cycle count hit miss analysis 10-Mar-2026 205843.xlsx](https://www.enginatics.com/example/inv-cycle-count-hit-miss-analysis/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis) |
| Blitz Report™ XML Import | [INV_Cycle_count_hit_miss_analysis.xml](https://www.enginatics.com/xml/inv-cycle-count-hit-miss-analysis/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis) |
| SQL Source | [INV Cycle count hit-miss analysis.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/INV%20Cycle%20count%20hit-miss%20analysis/INV%20Cycle%20count%20hit-miss%20analysis.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/inv-cycle-count-hit-miss-analysis/](https://www.enginatics.com/reports/inv-cycle-count-hit-miss-analysis/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis) |

## INV Cycle count hit-miss analysis - Case Study & Technical Analysis

### Executive Summary
The **INV Cycle count hit/miss analysis** report is a performance metric report used to evaluate the accuracy of the inventory records. It classifies each count as a "Hit" (accurate within tolerance) or a "Miss" (inaccurate). This report is essential for measuring the effectiveness of the inventory management process and is often a key KPI for warehouse managers.

### Business Use Cases
*   **KPI Reporting**: Calculates the "Inventory Record Accuracy" percentage (Hits / Total Counts).
*   **Tolerance Tuning**: Helps determine if current tolerances are too strict (too many misses) or too loose (100% hits but poor operational reality).
*   **Root Cause Analysis**: By grouping misses by ABC class or Subinventory, managers can identify problem areas (e.g., "Why do we have so many misses in the Bulk Zone?").

### Technical Analysis

#### Core Tables
*   `MTL_CYCLE_COUNT_ENTRIES`: Stores the count results.
*   `MTL_CYCLE_COUNT_CLASSES`: Defines the hit/miss tolerances for each class.
*   `MTL_ABC_CLASSES`: The ABC classes (A, B, C).

#### Key Joins & Logic
*   **Hit/Miss Logic**: The system compares the `ADJUSTMENT_QUANTITY` (or value) against the tolerances defined in `MTL_CYCLE_COUNT_CLASSES`.
    *   If `ABS(Variance) <= Tolerance`, it's a **Hit**.
    *   Otherwise, it's a **Miss**.
*   **Aggregation**: The report typically aggregates these counts to show percentages by Class or Subinventory.

#### Key Parameters
*   **Cycle Count Name**: The specific count definition.
*   **Start/End Date**: The period to analyze.

---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-cycle-count-hit-miss-analysis)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
