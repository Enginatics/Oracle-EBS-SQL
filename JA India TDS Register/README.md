---
layout: default
last_modified_at: 2026-12-07
title: 'JA India TDS Register | Oracle EBS SQL Report'
description: 'One row per invoice, TDS section and TDS event of Oracle Financials for India: the TDS deducted (taxable amount, rate, amount), the TDS invoice raised to…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Asia/Pacific Localizations, Enginatics, R12 only, India, TDS, Register, jai_ap_tds_inv_payments, jai_ap_tds_thhold_trxs, ap_invoices_all'
permalink: /JA%20India%20TDS%20Register/
report_name: 'JA India TDS Register'
report_web_name: ja-india-tds-register
module: 'Asia/Pacific Localizations'
module_url: /modules/asia-pacific-localizations/
---

# JA India TDS Register – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/ja-india-tds-register/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register).
**Oracle EBS module:** [Asia/Pacific Localizations](/modules/asia-pacific-localizations/ "Oracle EBS Asia/Pacific Localizations reports") · [all Asia/Pacific Localizations reports](/modules/asia-pacific-localizations/)  

## Overview
One row per invoice, TDS section and TDS event of Oracle Financials for India: the TDS deducted (taxable amount, rate, amount), the TDS invoice raised to the tax authority with its payment and challan, the matching document to the supplier and the Form 16A certificate number.

Financial Year (April to March) and Quarter follow the GL date of the TDS invoice, or of the invoice where there is none. The GL Date parameters select by the invoice's GL date.

Supplier PAN, PAN Effective From and TDS Vendor Type come from the supplier's withholding tax registration, of the site where it has one, else of the supplier. PAN Entered On is the date the registration line was created: registrations migrated from the previous India Localization carry the migration date as their effective from date.

The TDS payment and challan columns stay blank until the TDS invoice is paid to the authority and its challan is entered in the TDS payment details. Rolled Back marks a deduction that Oracle reversed.

Taxable Amount and TDS Amount are negative on the rows where Oracle returns TDS to the supplier (prepayment application, threshold rollback, invoice cancellation), so their sum over all rows is the TDS deducted.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Operating Unit, Supplier, Section, GL Date From, GL Date To

## Oracle EBS Tables Used
[jai_ap_tds_inv_payments](https://www.enginatics.com/library/?pg=1&find=jai_ap_tds_inv_payments&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register), [jai_ap_tds_thhold_trxs](https://www.enginatics.com/library/?pg=1&find=jai_ap_tds_thhold_trxs&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register), [ap_invoices_all](https://www.enginatics.com/library/?pg=1&find=ap_invoices_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register), [hr_operating_units](https://www.enginatics.com/library/?pg=1&find=hr_operating_units&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register), [ap_suppliers](https://www.enginatics.com/library/?pg=1&find=ap_suppliers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register), [ap_supplier_sites_all](https://www.enginatics.com/library/?pg=1&find=ap_supplier_sites_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register), [jai_tax_rates](https://www.enginatics.com/library/?pg=1&find=jai_tax_rates&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register), [ap_invoice_payments_all](https://www.enginatics.com/library/?pg=1&find=ap_invoice_payments_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register), [ap_checks_all](https://www.enginatics.com/library/?pg=1&find=ap_checks_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register), [jai_ap_tds_payments](https://www.enginatics.com/library/?pg=1&find=jai_ap_tds_payments&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register), [jai_party_regs](https://www.enginatics.com/library/?pg=1&find=jai_party_regs&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register), [jai_party_reg_lines](https://www.enginatics.com/library/?pg=1&find=jai_party_reg_lines&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register), [jai_regimes](https://www.enginatics.com/library/?pg=1&find=jai_regimes&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register), [jai_reporting_associations](https://www.enginatics.com/library/?pg=1&find=jai_reporting_associations&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register), [xxen_report_org_access](https://www.enginatics.com/library/?pg=1&find=xxen_report_org_access&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register), [R12 only](https://www.enginatics.com/library/?pg=1&category%5B%5D=R12%20only&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register)

## Related Reports
[JA India - TDS Certificates](/JA%20India%20-%20TDS%20Certificates/ "JA India - TDS Certificates Oracle EBS SQL Report"), [GL Account Distribution Analysis](/GL%20Account%20Distribution%20Analysis/ "GL Account Distribution Analysis Oracle EBS SQL Report"), [AP Invoice Payments](/AP%20Invoice%20Payments/ "AP Invoice Payments Oracle EBS SQL Report"), [AP Invoices and Lines](/AP%20Invoices%20and%20Lines/ "AP Invoices and Lines Oracle EBS SQL Report"), [GL Account Analysis (Drilldown) (with inventory and WIP)](/GL%20Account%20Analysis%20%28Drilldown%29%20%28with%20inventory%20and%20WIP%29/ "GL Account Analysis (Drilldown) (with inventory and WIP) Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/JA%20India%20TDS%20Register/JA%20India%20TDS%20Register.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [Example](https://www.enginatics.com/example/ja-india-tds-register/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register) |
| Blitz Report™ XML Import | [JA_India_TDS_Register.xml](https://www.enginatics.com/xml/ja-india-tds-register/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register) |
| SQL Source | [JA India TDS Register.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/JA%20India%20TDS%20Register/JA%20India%20TDS%20Register.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/ja-india-tds-register/](https://www.enginatics.com/reports/ja-india-tds-register/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register) |


---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=ja-india-tds-register)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
