/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: AR Adjustment Upload
-- Description: Creates Receivables adjustments, and approves, rejects or changes adjustments pending approval, as the Adjustments window of the Transactions and Transactions Summary windows and Approve Adjustments do.
-- Download Adjustments lists existing adjustments. Download Open Transactions lists open transaction installments with empty adjustment columns: enter an activity, type and amount to create an adjustment, or type Invoice without an amount to adjust the remaining balance to zero. Adjustments for other transactions are entered on new rows with the transaction number.
-- An adjustment within your approval limits is approved; one outside your limits, or entered by a user without approval limits for the currency, is created Waiting Approval. On an adjustment pending approval or in More Research, change Approval Status to approve or reject it, or change the GL date, reason, comments or flexfield. Approved and rejected adjustments cannot be changed.
-- An adjustment with a line number is a line level adjustment of the transaction line.
-- Excel Example Output: https://www.enginatics.com/example/ar-adjustment-upload/
-- Library Link: https://www.enginatics.com/reports/ar-adjustment-upload/
-- Run Report: https://demo.enginatics.com/

select
null action_,
null status_,
null message_,
null modified_columns_,
haouv.name operating_unit,
rcta.trx_number transaction_number,
apsa.terms_sequence_number installment,
xxen_util.meaning(apsa.class,'INV/CM',222) transaction_class,
rctta.name transaction_type,
hp.party_name customer_name,
hca.account_number customer_number,
apsa.invoice_currency_code currency,
rcta.trx_date transaction_date,
apsa.due_date,
apsa.amount_due_remaining balance_due,
(select xxen_util.yes(max('Y')) from ar_adjustments_all aaa2 where rcta.customer_trx_id=aaa2.customer_trx_id and aaa2.status in ('W','M','U')) pending_adjustments,
aaa.adjustment_number,
arta.name activity_name,
xxen_util.meaning(aaa.type,'ADJUSTMENT_TYPE',222) adjustment_type,
aaa.amount,
aaa.gl_date,
aaa.apply_date adjustment_date,
gcck.concatenated_segments gl_account,
aaa.doc_sequence_value document_number,
rctla.line_number,
xxen_util.meaning(aaa.reason_code,'ADJUST_REASON',222) reason,
aaa.comments,
xxen_util.meaning(aaa.status,'APPROVAL_TYPE',222) approval_status,
fu.user_name created_by,
xxen_util.display_flexfield_context(222,'AR_ADJUSTMENTS',aaa.attribute_category) adj_attribute_category,
xxen_util.display_flexfield_value(222,'AR_ADJUSTMENTS',aaa.attribute_category,'ATTRIBUTE1',aaa.rowid,aaa.attribute1) adj_attribute1,
xxen_util.display_flexfield_value(222,'AR_ADJUSTMENTS',aaa.attribute_category,'ATTRIBUTE2',aaa.rowid,aaa.attribute2) adj_attribute2,
xxen_util.display_flexfield_value(222,'AR_ADJUSTMENTS',aaa.attribute_category,'ATTRIBUTE3',aaa.rowid,aaa.attribute3) adj_attribute3,
xxen_util.display_flexfield_value(222,'AR_ADJUSTMENTS',aaa.attribute_category,'ATTRIBUTE4',aaa.rowid,aaa.attribute4) adj_attribute4,
xxen_util.display_flexfield_value(222,'AR_ADJUSTMENTS',aaa.attribute_category,'ATTRIBUTE5',aaa.rowid,aaa.attribute5) adj_attribute5,
xxen_util.display_flexfield_value(222,'AR_ADJUSTMENTS',aaa.attribute_category,'ATTRIBUTE6',aaa.rowid,aaa.attribute6) adj_attribute6,
xxen_util.display_flexfield_value(222,'AR_ADJUSTMENTS',aaa.attribute_category,'ATTRIBUTE7',aaa.rowid,aaa.attribute7) adj_attribute7,
xxen_util.display_flexfield_value(222,'AR_ADJUSTMENTS',aaa.attribute_category,'ATTRIBUTE8',aaa.rowid,aaa.attribute8) adj_attribute8,
xxen_util.display_flexfield_value(222,'AR_ADJUSTMENTS',aaa.attribute_category,'ATTRIBUTE9',aaa.rowid,aaa.attribute9) adj_attribute9,
xxen_util.display_flexfield_value(222,'AR_ADJUSTMENTS',aaa.attribute_category,'ATTRIBUTE10',aaa.rowid,aaa.attribute10) adj_attribute10,
xxen_util.display_flexfield_value(222,'AR_ADJUSTMENTS',aaa.attribute_category,'ATTRIBUTE11',aaa.rowid,aaa.attribute11) adj_attribute11,
xxen_util.display_flexfield_value(222,'AR_ADJUSTMENTS',aaa.attribute_category,'ATTRIBUTE12',aaa.rowid,aaa.attribute12) adj_attribute12,
xxen_util.display_flexfield_value(222,'AR_ADJUSTMENTS',aaa.attribute_category,'ATTRIBUTE13',aaa.rowid,aaa.attribute13) adj_attribute13,
xxen_util.display_flexfield_value(222,'AR_ADJUSTMENTS',aaa.attribute_category,'ATTRIBUTE14',aaa.rowid,aaa.attribute14) adj_attribute14,
xxen_util.display_flexfield_value(222,'AR_ADJUSTMENTS',aaa.attribute_category,'ATTRIBUTE15',aaa.rowid,aaa.attribute15) adj_attribute15,
:p_allow_pending_adjustments allow_pending_adjustments,
aaa.payment_schedule_id,
aaa.adjustment_id,
null upload_row
from
ar_adjustments_all aaa,
ar_payment_schedules_all apsa,
ra_customer_trx_all rcta,
ra_cust_trx_types_all rctta,
hz_cust_accounts hca,
hz_parties hp,
ar_receivables_trx_all arta,
gl_code_combinations_kfv gcck,
ra_customer_trx_lines_all rctla,
fnd_user fu,
hr_all_organization_units_vl haouv
where
1=1 and
:p_download_adjustments='Y' and
aaa.org_id in (select xroa.id from xxen_report_org_access xroa where xroa.access_type='OU') and
aaa.payment_schedule_id=apsa.payment_schedule_id and
apsa.class in ('INV','DM','CM','CB','DEP','GUAR') and
aaa.customer_trx_id=rcta.customer_trx_id and
rcta.cust_trx_type_id=rctta.cust_trx_type_id and
rcta.org_id=rctta.org_id and
apsa.customer_id=hca.cust_account_id and
hca.party_id=hp.party_id and
aaa.receivables_trx_id=arta.receivables_trx_id(+) and
aaa.org_id=arta.org_id(+) and
aaa.code_combination_id=gcck.code_combination_id(+) and
aaa.customer_trx_line_id=rctla.customer_trx_line_id(+) and
aaa.created_by=fu.user_id(+) and
aaa.org_id=haouv.organization_id
union all
select
null action_,
null status_,
null message_,
null modified_columns_,
haouv.name operating_unit,
rcta.trx_number transaction_number,
apsa.terms_sequence_number installment,
xxen_util.meaning(apsa.class,'INV/CM',222) transaction_class,
rctta.name transaction_type,
hp.party_name customer_name,
hca.account_number customer_number,
apsa.invoice_currency_code currency,
rcta.trx_date transaction_date,
apsa.due_date,
apsa.amount_due_remaining balance_due,
(select xxen_util.yes(max('Y')) from ar_adjustments_all aaa2 where rcta.customer_trx_id=aaa2.customer_trx_id and aaa2.status in ('W','M','U')) pending_adjustments,
to_char(null) adjustment_number,
to_char(null) activity_name,
to_char(null) adjustment_type,
to_number(null) amount,
to_date(null) gl_date,
to_date(null) adjustment_date,
to_char(null) gl_account,
to_number(null) document_number,
to_number(null) line_number,
to_char(null) reason,
to_char(null) comments,
to_char(null) approval_status,
to_char(null) created_by,
to_char(null) adj_attribute_category,
to_char(null) adj_attribute1,
to_char(null) adj_attribute2,
to_char(null) adj_attribute3,
to_char(null) adj_attribute4,
to_char(null) adj_attribute5,
to_char(null) adj_attribute6,
to_char(null) adj_attribute7,
to_char(null) adj_attribute8,
to_char(null) adj_attribute9,
to_char(null) adj_attribute10,
to_char(null) adj_attribute11,
to_char(null) adj_attribute12,
to_char(null) adj_attribute13,
to_char(null) adj_attribute14,
to_char(null) adj_attribute15,
:p_allow_pending_adjustments allow_pending_adjustments,
apsa.payment_schedule_id,
to_number(null) adjustment_id,
null upload_row
from
ar_payment_schedules_all apsa,
ra_customer_trx_all rcta,
ra_cust_trx_types_all rctta,
hz_cust_accounts hca,
hz_parties hp,
hr_all_organization_units_vl haouv
where
2=2 and
:p_download_open_transactions='Y' and
apsa.status='OP' and
apsa.class in ('INV','DM','CM','CB','DEP','GUAR') and
apsa.org_id in (select xroa.id from xxen_report_org_access xroa where xroa.access_type='OU') and
apsa.customer_trx_id=rcta.customer_trx_id and
rcta.cust_trx_type_id=rctta.cust_trx_type_id and
rcta.org_id=rctta.org_id and
apsa.customer_id=hca.cust_account_id and
hca.party_id=hp.party_id and
apsa.org_id=haouv.organization_id
