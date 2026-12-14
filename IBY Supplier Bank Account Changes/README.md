---
layout: default
last_modified_at: 2026-12-14
title: 'IBY Supplier Bank Account Changes | Oracle EBS SQL Report'
description: 'Audit trail of supplier bank accounts for payment fraud control: one row per change in a date range to a supplier bank account or its assignment to a…'
keywords: 'Oracle EBS, Oracle E-Business Suite, SQL report, Blitz Report, Payments, Enginatics, R12 only, IBY, Supplier, Bank, Account, iby_account_owners, ap_supplier_sites_all, hz_party_sites'
permalink: /IBY%20Supplier%20Bank%20Account%20Changes/
report_name: 'IBY Supplier Bank Account Changes'
report_web_name: iby-supplier-bank-account-changes
module: 'Payments'
module_url: /modules/payments/
---

# IBY Supplier Bank Account Changes – Oracle EBS SQL Report

**Oracle E-Business Suite** SQL report from the [Enginatics Library](https://www.enginatics.com/reports/iby-supplier-bank-account-changes/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes) powered by [Blitz Report™](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes).
**Oracle EBS module:** [Payments](/modules/payments/ "Oracle EBS Payments reports") · [all Payments reports](/modules/payments/)  

## Overview
Audit trail of supplier bank accounts for payment fraud control: one row per change in a date range to a supplier bank account or its assignment to a supplier, address or site, with who changed it and when, the supplier, operating unit and site, bank and branch, the masked account number and IBAN, and the change: account created, updated or end-dated, account assigned, assignment updated or end-dated, and open supplier change requests from iSupplier Portal or Supplier Management with the requested account and the request status.
An update shows the date and user of the last change of the account or assignment. Where Oracle AuditTrail audits column BANK_ACCOUNT_NUM of table IBY_EXT_BANK_ACCOUNTS, every change of the account number is listed as well, with its masked old and new value. An assignment of priority 1 shows Primary as its new value. Oracle deletes a supplier change request when it is approved or rejected, so an approved request appears as the account created or updated.
Payables managers, internal auditors and fraud prevention teams use it to verify every bank account change with the supplier before the next payment run.

> **Run this report in Excel in seconds:** [download Blitz Report™ free](https://www.enginatics.com/download/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes) (your first 30 reports are free) or try it in the [online demo](https://demo.enginatics.com/).

## Report Parameters
Changed From, Changed To, Supplier, Change

## Oracle EBS Tables Used
[iby_account_owners](https://www.enginatics.com/library/?pg=1&find=iby_account_owners&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes), [ap_supplier_sites_all](https://www.enginatics.com/library/?pg=1&find=ap_supplier_sites_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes), [hz_party_sites](https://www.enginatics.com/library/?pg=1&find=hz_party_sites&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes), [iby_ext_bank_accounts](https://www.enginatics.com/library/?pg=1&find=iby_ext_bank_accounts&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes), [iby_pmt_instr_uses_all](https://www.enginatics.com/library/?pg=1&find=iby_pmt_instr_uses_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes), [pos_acnt_gen_req](https://www.enginatics.com/library/?pg=1&find=pos_acnt_gen_req&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes), [pos_supplier_mappings](https://www.enginatics.com/library/?pg=1&find=pos_supplier_mappings&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes), [iby_external_payees_all](https://www.enginatics.com/library/?pg=1&find=iby_external_payees_all&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes), [iby_temp_ext_bank_accts](https://www.enginatics.com/library/?pg=1&find=iby_temp_ext_bank_accts&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes), [ap_suppliers](https://www.enginatics.com/library/?pg=1&find=ap_suppliers&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes), [hr_all_organization_units_vl](https://www.enginatics.com/library/?pg=1&find=hr_all_organization_units_vl&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes), [ce_bank_branches_v](https://www.enginatics.com/library/?pg=1&find=ce_bank_branches_v&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes)

## Report Categories
[Enginatics](https://www.enginatics.com/library/?pg=1&category%5B%5D=Enginatics&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes), [R12 only](https://www.enginatics.com/library/?pg=1&category%5B%5D=R12%20only&utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes)

## Related Reports
[AP Supplier Upload](/AP%20Supplier%20Upload/ "AP Supplier Upload Oracle EBS SQL Report"), [AP Suppliers](/AP%20Suppliers/ "AP Suppliers Oracle EBS SQL Report"), [AP Suppliers Revenue Summary](/AP%20Suppliers%20Revenue%20Summary/ "AP Suppliers Revenue Summary Oracle EBS SQL Report"), [AP Invoices and Lines](/AP%20Invoices%20and%20Lines/ "AP Invoices and Lines Oracle EBS SQL Report"), [AR Customers and Sites](/AR%20Customers%20and%20Sites/ "AR Customers and Sites Oracle EBS SQL Report"), [CE Bank Branches](/CE%20Bank%20Branches/ "CE Bank Branches Oracle EBS SQL Report"), [AP Accounted Invoice Aging](/AP%20Accounted%20Invoice%20Aging/ "AP Accounted Invoice Aging Oracle EBS SQL Report"), [AR Customer Upload](/AR%20Customer%20Upload/ "AR Customer Upload Oracle EBS SQL Report")

## Running This SQL Without Blitz Report
The [SQL source](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/IBY%20Supplier%20Bank%20Account%20Changes/IBY%20Supplier%20Bank%20Account%20Changes.sql) can be run in any SQL client. Some Oracle EBS SQL reports in this library use functions from the utility package [xxen_util](https://www.enginatics.com/xxen_util/true?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes) – install it first. Blitz Report™ adds parameters, Excel output with pivots, scheduling and security on top.

## Download & Import Options

| Resource | Link |
|---|---|
| Excel Example Output | [IBY Supplier Bank Account Changes 09-Dec-2026 124739.xlsx](https://www.enginatics.com/example/iby-supplier-bank-account-changes/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes) |
| Blitz Report™ XML Import | [IBY_Supplier_Bank_Account_Changes.xml](https://www.enginatics.com/xml/iby-supplier-bank-account-changes/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes) |
| SQL Source | [IBY Supplier Bank Account Changes.sql](https://github.com/Enginatics/Oracle-EBS-SQL/blob/master/IBY%20Supplier%20Bank%20Account%20Changes/IBY%20Supplier%20Bank%20Account%20Changes.sql) |
| Full Report on Enginatics | [www.enginatics.com/reports/iby-supplier-bank-account-changes/](https://www.enginatics.com/reports/iby-supplier-bank-account-changes/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes) |


---

## Useful Links

- [Blitz Report™ – World’s Fastest Oracle EBS Reporting Tool](https://www.enginatics.com/blitz-report/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes)
- [Oracle Discoverer Replacement – Import Worksheets into Blitz Report™](https://www.enginatics.com/blog/discoverer-replacement/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes)
- [Oracle EBS Reporting Toolkits by Blitz Report™](https://www.enginatics.com/blitz-report-toolkits/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes)
- [Blitz Report™ FAQ & Community Q&A](https://www.enginatics.com/discussion/questions-answers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes)
- [Supply Chain Hub by Blitz Report™](https://www.enginatics.com/supply-chain-hub/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes)
- [Blitz Report™ Customer Case Studies](https://www.enginatics.com/customers/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes)
- [Oracle EBS Reporting Blog](https://www.enginatics.com/blog/?utm_source=oraclereporting.com&utm_medium=referral&utm_campaign=oracle-ebs-sql&utm_content=iby-supplier-bank-account-changes)
- [Oracle EBS Reporting Resource Centre](https://oracleebsreporting.com/)

© Enginatics GmbH
