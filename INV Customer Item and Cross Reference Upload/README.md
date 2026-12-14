---
layout: default
last_modified_at: 2026-12-14
title: 'INV Customer Item and Cross Reference Upload | Oracle EBS SQL Report'
description: 'Creates and updates customer items and their cross references to inventory items, as the Customer Items and Customer Item Cross References forms do. A row…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Enginatics, R12 only, Upload, INV, Customer, Item, Cross, hz_cust_acct_sites_all, hr_all_organization_units_vl, mtl_customer_items'
permalink: /INV%20Customer%20Item%20and%20Cross%20Reference%20Upload/
report_name: 'INV Customer Item and Cross Reference Upload'
report_web_name: inv-customer-item-and-cross-reference-upload
---

# INV Customer Item and Cross Reference Upload – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/inv-customer-item-and-cross-reference-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload).

## Overview
Creates and updates customer items and their cross references to inventory items, as the Customer Items and Customer Item Cross References forms do.

A row holds one cross reference. The customer item columns repeat on each cross reference row of a customer item and are applied from the first of them. A row without Item and Rank maintains the customer item only.

As in the forms, the cross references are those of the item master organization of the inventory organization that the upload is run for, and the containers of a new customer item belong to it.

Customer, Definition Level, Address Category and Site Number identify a customer item and cannot be changed afterwards. Site Number is the address of a customer item defined at Address level.

Nothing can be deleted, as in the forms: clear Customer Item Active or Cross Reference Active instead. A customer item can only be inactivated once all its cross references are inactive, and the cross references of an inactive customer item cannot be changed.

A Model must exist before the rows that refer to it are uploaded.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Upload Mode, Customer Name, Customer Item, Definition Level, Commodity Code, Show Cross References, Item

## Oracle EBS Tables Used
[hz_cust_acct_sites_all](https://www.enginatics.com/library/?pg=1&find=hz_cust_acct_sites_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload), [hr_all_organization_units_vl](https://www.enginatics.com/library/?pg=1&find=hr_all_organization_units_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload), [mtl_customer_items](https://www.enginatics.com/library/?pg=1&find=mtl_customer_items&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload), [hz_party_sites](https://www.enginatics.com/library/?pg=1&find=hz_party_sites&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload), [mtl_parameters](https://www.enginatics.com/library/?pg=1&find=mtl_parameters&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload), [mtl_customer_item_xrefs](https://www.enginatics.com/library/?pg=1&find=mtl_customer_item_xrefs&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload), [hz_cust_accounts](https://www.enginatics.com/library/?pg=1&find=hz_cust_accounts&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload), [hz_parties](https://www.enginatics.com/library/?pg=1&find=hz_parties&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload), [hz_locations](https://www.enginatics.com/library/?pg=1&find=hz_locations&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload), [fnd_territories_vl](https://www.enginatics.com/library/?pg=1&find=fnd_territories_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload), [mtl_commodity_codes](https://www.enginatics.com/library/?pg=1&find=mtl_commodity_codes&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload), [mtl_system_items_vl](https://www.enginatics.com/library/?pg=1&find=mtl_system_items_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload), [R12 only](https://www.enginatics.com/library/?pg=1&category%5B%5D=R12%20only&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload), [Upload](https://www.enginatics.com/library/?pg=1&category%5B%5D=Upload&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload)

## Related Reports
[ONT Orders and Lines](/ONT%20Orders%20and%20Lines/ "ONT Orders and Lines Oracle EBS SQL Report"), [AR Transactions and Lines](/AR%20Transactions%20and%20Lines/ "AR Transactions and Lines Oracle EBS SQL Report"), [GL Account Distribution Analysis](/GL%20Account%20Distribution%20Analysis/ "GL Account Distribution Analysis Oracle EBS SQL Report"), [AR Transactions and Lines 11i](/AR%20Transactions%20and%20Lines%2011i/ "AR Transactions and Lines 11i Oracle EBS SQL Report"), [ONT Orders](/ONT%20Orders/ "ONT Orders Oracle EBS SQL Report"), [AR Transaction Upload](/AR%20Transaction%20Upload/ "AR Transaction Upload Oracle EBS SQL Report"), [QP Customer Pricing Engine Request](/QP%20Customer%20Pricing%20Engine%20Request/ "QP Customer Pricing Engine Request Oracle EBS SQL Report"), [PO Internal Requisitions and Sales Orders](/PO%20Internal%20Requisitions%20and%20Sales%20Orders/ "PO Internal Requisitions and Sales Orders Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/INV%20Customer%20Item%20and%20Cross%20Reference%20Upload/INV%20Customer%20Item%20and%20Cross%20Reference%20Upload.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [Example](https://www.enginatics.com/example/inv-customer-item-and-cross-reference-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload) |
| Blitz Report™ XML Import | [INV_Customer_Item_and_Cross_Reference_Upload.xml](https://www.enginatics.com/xml/inv-customer-item-and-cross-reference-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload) |
| SQL Source | [INV Customer Item and Cross Reference Upload.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/INV%20Customer%20Item%20and%20Cross%20Reference%20Upload/INV%20Customer%20Item%20and%20Cross%20Reference%20Upload.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/inv-customer-item-and-cross-reference-upload/](https://www.enginatics.com/reports/inv-customer-item-and-cross-reference-upload/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload) |


---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=inv-customer-item-and-cross-reference-upload)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
