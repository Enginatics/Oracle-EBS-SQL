/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: IBY Supplier Bank Account Changes
-- Description: Audit trail of supplier bank accounts for payment fraud control: one row per change in a date range to a supplier bank account or its assignment to a supplier, address or site, with who changed it and when, the supplier, operating unit and site, bank and branch, the masked account number and IBAN, and the change: account created, updated or end-dated, account assigned, assignment updated or end-dated, and open supplier change requests from iSupplier Portal or Supplier Management with the requested account and the request status.
-- An update shows the date and user of the last change of the account or assignment. Where Oracle AuditTrail audits column BANKACCOUNTNUM of table IBYEXTBANKACCOUNTS, every change of the account number is listed as well, with its masked old and new value. An assignment of priority 1 shows Primary as its new value. Oracle deletes a supplier change request when it is approved or rejected, so an approved request appears as the account created or updated.
-- Payables managers, internal auditors and fraud prevention teams use it to verify every bank account change with the supplier before the next payment run.
-- Excel Example Output: https://www.enginatics.com/example/iby-supplier-bank-account-changes/
-- Library Link: https://www.enginatics.com/reports/iby-supplier-bank-account-changes/
-- Run Report: https://demo.enginatics.com/

select
x.change_date,
x.changed_by,
aps.vendor_name supplier,
aps.segment1 supplier_number,
haouv.name operating_unit,
x.supplier_site,
nvl(cbbv.bank_name,x.bank_name) bank,
nvl(cbbv.bank_branch_name,x.branch_name) branch,
x.bank_account_name,
nvl(x.masked_bank_account_num,x.request_account_number) bank_account_number,
x.iban,
x.currency,
x.change,
x.attribute,
x.old_value,
nvl(x.new_value,x.request_account_number) new_value,
x.change_request_status
from
(
select
y.change_date,
y.changed_by,
coalesce(y.party_id,iepa.payee_party_id,(select max(iao.account_owner_party_id) keep (dense_rank first order by decode(iao.primary_flag,'Y',1,2)) from iby_account_owners iao where y.ext_bank_account_id=iao.ext_bank_account_id)) party_id,
iepa.org_id,
coalesce((select assa.vendor_site_code from ap_supplier_sites_all assa where iepa.supplier_site_id=assa.vendor_site_id),(select hps.party_site_name from hz_party_sites hps where iepa.party_site_id=hps.party_site_id)) supplier_site,
nvl(ieba.branch_id,iteba.branch_id) branch_id,
iteba.bank_name,
iteba.branch_name,
nvl(ieba.bank_account_name,iteba.bank_account_name) bank_account_name,
ieba.masked_bank_account_num,
lpad(substr(iteba.bank_account_num,-least(length(iteba.bank_account_num),4)),length(iteba.bank_account_num),'X') request_account_number,
nvl(ieba.masked_iban,lpad(substr(iteba.iban,-least(length(iteba.iban),4)),length(iteba.iban),'X')) iban,
nvl(ieba.currency_code,iteba.currency_code) currency,
y.change,
case when y.change='Account Assigned' then decode(iepa.supplier_site_id,null,decode(iepa.party_site_id,null,'Supplier','Address'),'Site') else y.attribute end attribute,
y.old_value,
y.new_value,
xxen_util.meaning(iteba.status,'POS_SUP_BANK_ACNT_REQ_STATUS',0) change_request_status
from
(
select
ieba.ext_bank_account_id,
null temp_ext_bank_acct_id,
null ext_payee_id,
null party_id,
ieba.creation_date change_date,
xxen_util.user_name(ieba.created_by) changed_by,
'Account Created' change,
null attribute,
null old_value,
null new_value
from
iby_ext_bank_accounts ieba
union all
select
ieba.ext_bank_account_id,
null temp_ext_bank_acct_id,
null ext_payee_id,
null party_id,
ieba.last_update_date change_date,
xxen_util.user_name(ieba.last_updated_by) changed_by,
case when ieba.end_date<=ieba.last_update_date then 'Account End-Dated' else 'Account Updated' end change,
null attribute,
null old_value,
null new_value
from
iby_ext_bank_accounts ieba
where
ieba.last_update_date>ieba.creation_date+1/1440
&audit_last_update
&audit_account_number
union all
select
ipiua.instrument_id ext_bank_account_id,
null temp_ext_bank_acct_id,
ipiua.ext_pmt_party_id ext_payee_id,
null party_id,
ipiua.creation_date change_date,
xxen_util.user_name(ipiua.created_by) changed_by,
'Account Assigned' change,
null attribute,
null old_value,
decode(ipiua.order_of_preference,1,'Primary') new_value
from
iby_pmt_instr_uses_all ipiua
where
ipiua.payment_flow='DISBURSEMENTS' and
ipiua.instrument_type='BANKACCOUNT' and
ipiua.payment_function='PAYABLES_DISB'
union all
select
ipiua.instrument_id ext_bank_account_id,
null temp_ext_bank_acct_id,
ipiua.ext_pmt_party_id ext_payee_id,
null party_id,
ipiua.last_update_date change_date,
xxen_util.user_name(ipiua.last_updated_by) changed_by,
case when ipiua.end_date<=ipiua.last_update_date then 'Assignment End-Dated' else 'Assignment Updated' end change,
null attribute,
null old_value,
null new_value
from
iby_pmt_instr_uses_all ipiua
where
ipiua.payment_flow='DISBURSEMENTS' and
ipiua.instrument_type='BANKACCOUNT' and
ipiua.payment_function='PAYABLES_DISB' and
ipiua.last_update_date>ipiua.creation_date+1/1440
union all
select
null ext_bank_account_id,
pagr.temp_ext_bank_acct_id,
null ext_payee_id,
psm.party_id,
pagr.creation_date change_date,
xxen_util.user_name(pagr.created_by) changed_by,
'Change Request' change,
decode(pagr.ext_bank_account_id,null,'New Account','Account Number') attribute,
(select ieba.masked_bank_account_num from iby_ext_bank_accounts ieba where pagr.ext_bank_account_id=ieba.ext_bank_account_id) old_value,
null new_value
from
pos_acnt_gen_req pagr,
pos_supplier_mappings psm
where
pagr.mapping_id=psm.mapping_id
) y,
iby_external_payees_all iepa,
iby_ext_bank_accounts ieba,
iby_temp_ext_bank_accts iteba
where
y.change_date>=:changed_from and
y.change_date<:changed_to+1 and
y.ext_payee_id=iepa.ext_payee_id(+) and
y.ext_bank_account_id=ieba.ext_bank_account_id(+) and
y.temp_ext_bank_acct_id=iteba.temp_ext_bank_acct_id(+)
) x,
ap_suppliers aps,
hr_all_organization_units_vl haouv,
ce_bank_branches_v cbbv
where
1=1 and
x.party_id=aps.party_id and
x.org_id=haouv.organization_id(+) and
x.branch_id=cbbv.branch_party_id(+)
order by
x.change_date,
aps.vendor_name,
bank_account_number
