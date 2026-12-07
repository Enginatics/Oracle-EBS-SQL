---
layout: default
last_modified_at: 2026-12-07
title: 'ASO Quotes and Lines | Oracle EBS SQL Report'
description: 'Oracle Quoting quotes with their lines, one row per quote line. A quote without lines shows on one row. Quotes entered in Order Management are listed by…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Order Capture, Enginatics, ASO, Quotes, Lines, hz_relationships, hz_parties, qp_list_headers_vl'
permalink: /ASO%20Quotes%20and%20Lines/
report_name: 'ASO Quotes and Lines'
report_web_name: aso-quotes-and-lines
module: 'Order Capture'
module_url: /modules/order-capture/
---

# ASO Quotes and Lines – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/aso-quotes-and-lines/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines).
**Oracle EBS module:** [Order Capture](/modules/order-capture/ "Oracle EBS Order Capture reports") · [all Order Capture reports](/modules/order-capture/)  

## Overview
Oracle Quoting quotes with their lines, one row per quote line. A quote without lines shows on one row.

Quotes entered in Order Management are listed by ONT Orders and Lines with Type Quote, not by this report.

Line is the line number as Oracle Quoting displays it: 1.0 for a model or standard line, 1.1, 1.2 for the options of the model, and a third number for a service attached to a quote line.

Line Amount is the quantity times the selling price. Total Quote Price on the header includes tax and shipping charges.

The Quote Headers template shows one row per quote.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Operating Unit, Quote Number, Customer Name, Account Number, Salesperson, Status, Open only, Latest Version only, Exclude iStore Carts, Creation Date From, Creation Date To, Expiration Date From, Expiration Date To, Item

## Oracle EBS Tables Used
[hz_relationships](https://www.enginatics.com/library/?pg=1&find=hz_relationships&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines), [hz_parties](https://www.enginatics.com/library/?pg=1&find=hz_parties&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines), [qp_list_headers_vl](https://www.enginatics.com/library/?pg=1&find=qp_list_headers_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines), [hz_party_sites](https://www.enginatics.com/library/?pg=1&find=hz_party_sites&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines), [hr_all_organization_units_vl](https://www.enginatics.com/library/?pg=1&find=hr_all_organization_units_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines), [aso_quote_headers_all](https://www.enginatics.com/library/?pg=1&find=aso_quote_headers_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines), [aso_quote_statuses_vl](https://www.enginatics.com/library/?pg=1&find=aso_quote_statuses_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines), [hz_cust_accounts](https://www.enginatics.com/library/?pg=1&find=hz_cust_accounts&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines), [jtf_rs_resource_extns_vl](https://www.enginatics.com/library/?pg=1&find=jtf_rs_resource_extns_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines), [oe_order_headers_all](https://www.enginatics.com/library/?pg=1&find=oe_order_headers_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines), [aso_shipments](https://www.enginatics.com/library/?pg=1&find=aso_shipments&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines), [aso_quote_line_details](https://www.enginatics.com/library/?pg=1&find=aso_quote_line_details&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines), [aso_quote_lines_all](https://www.enginatics.com/library/?pg=1&find=aso_quote_lines_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines), [mtl_system_items_vl](https://www.enginatics.com/library/?pg=1&find=mtl_system_items_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines), [xxen_report_org_access](https://www.enginatics.com/library/?pg=1&find=xxen_report_org_access&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines)

## Related Reports
[ONT Order Upload](/ONT%20Order%20Upload/ "ONT Order Upload Oracle EBS SQL Report"), [ONT Orders](/ONT%20Orders/ "ONT Orders Oracle EBS SQL Report"), [ONT Orders and Lines](/ONT%20Orders%20and%20Lines/ "ONT Orders and Lines Oracle EBS SQL Report"), [ASO Quote Upload](/ASO%20Quote%20Upload/ "ASO Quote Upload Oracle EBS SQL Report"), [AR Customer Upload](/AR%20Customer%20Upload/ "AR Customer Upload Oracle EBS SQL Report"), [AR Customers and Sites](/AR%20Customers%20and%20Sites/ "AR Customers and Sites Oracle EBS SQL Report"), [OZF Offers](/OZF%20Offers/ "OZF Offers Oracle EBS SQL Report"), [ONT Order to Cash Tracker](/ONT%20Order%20to%20Cash%20Tracker/ "ONT Order to Cash Tracker Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/ASO%20Quotes%20and%20Lines/ASO%20Quotes%20and%20Lines.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [ASO Quotes and Lines 26-Nov-2026 065503.xlsx](https://www.enginatics.com/example/aso-quotes-and-lines/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines) |
| Blitz Report™ XML Import | [ASO_Quotes_and_Lines.xml](https://www.enginatics.com/xml/aso-quotes-and-lines/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines) |
| SQL Source | [ASO Quotes and Lines.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/ASO%20Quotes%20and%20Lines/ASO%20Quotes%20and%20Lines.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/aso-quotes-and-lines/](https://www.enginatics.com/reports/aso-quotes-and-lines/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines) |


---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=aso-quotes-and-lines)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
