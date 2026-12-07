/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: PN Billing/Payment Term Upload
-- Description: Create, update or copy the billing and payment terms of Property Manager leases.
-- Lease Class selects revenue (billing) or expense (payment) leases, and Final Draft Status final or draft leases. A new row adds a term to the lease named in its Lease Name or Lease Number, of the lease class and approval status of these parameters.
-- Upload Mode Create, Update downloads the terms of the selected leases for update and allows new terms to be added. Create opens an empty sheet. Copy downloads the selected terms as new rows, to create copies of them, with their start, end and target dates moved by the Copy: Date Increment Type (Days, Months or Years) and Copy: Date Increment Units parameters.
-- The Revenue Class Template and the Expense Class Template show the columns of their lease class.
-- Excel Example Output: https://www.enginatics.com/example/pn-billing-payment-term-upload/
-- Library Link: https://www.enginatics.com/reports/pn-billing-payment-term-upload/
-- Run Report: https://demo.enginatics.com/

select
decode(:p_upload_mode,'Copy',xxen_upload.action_meaning(xxen_upload.action_create)) action_,
decode(:p_upload_mode,'Copy',xxen_upload.status_meaning(xxen_upload.status_new)) status_,
decode(:p_upload_mode,'Copy',xxen_util.description('U_EXCEL_MSG_VALIDATION_PENDING','XXEN_REPORT_TRANSLATIONS',0)) message_,
null request_id_,
null modified_columns_,
null row_id,
haouv.name operating_unit,
plv.lease_name,
plv.lease_number,
xxen_util.meaning(plv.status,'PN_LEASE_STATUS_TYPE',0) final_draft,
plv.lease_class,
plv.lease_type,
nvl(plv.customer_name,plv.supplier_name) lease_third_party_name,
nvl(
 plv.customer_number,
 (select asu.segment1 from ap_suppliers asu where plv.supplier_id=asu.vendor_id)
) lease_third_party_number,
plv.location_code_disp primary_location,
plv.property_name_disp property,
plv.user_responsible,
--
pptv.term_template,
pptv.payment_purpose purpose,
pptv.payment_term_type type,
pptv.frequency_type frequency,
pptv.estimated_amount,
pptv.actual_amount,
pptv.currency_code,
pptv.rate,
--
case when not(:p_upload_mode='Copy' and :p_date_incr_type is not null and :p_date_incr_unit is not null)
then pptv.start_date
else case upper(:p_date_incr_type)
     when 'DAYS' then pptv.start_date+:p_date_incr_unit
     when 'MONTHS' then add_months(pptv.start_date,:p_date_incr_unit)
     when 'YEARS' then add_months(pptv.start_date,:p_date_incr_unit*12)
     end
end start_date,
case when not(:p_upload_mode='Copy' and :p_date_incr_type is not null and :p_date_incr_unit is not null)
then pptv.end_date
else case upper(:p_date_incr_type)
     when 'DAYS' then pptv.end_date+:p_date_incr_unit
     when 'MONTHS' then add_months(pptv.end_date,:p_date_incr_unit)
     when 'YEARS' then add_months(pptv.end_date,:p_date_incr_unit*12)
     end
end end_date,
case when not(:p_upload_mode='Copy' and :p_date_incr_type is not null and :p_date_incr_unit is not null)
then pptv.target_date
else case upper(:p_date_incr_type)
     when 'DAYS' then pptv.target_date+:p_date_incr_unit
     when 'MONTHS' then add_months(pptv.target_date,:p_date_incr_unit)
     when 'YEARS' then add_months(pptv.target_date,:p_date_incr_unit*12)
     end
end target_date,
--
pptv.schedule_day,
--
pla.location_code location,
xxen_util.meaning(pptv.area_type_code,'PN_AREA_TYPE_CODE',0) area_type,
pptv.area,
pptv.actual_amount*12 annual_amount,
case when pptv.area<>0 then round(pptv.actual_amount*12/pptv.area,2) end annual_area_amount,
--
nvl(pptv.customer_name,pptv.vendor_name) third_party_name,
nvl(pptv.customer_number,pptv.vendor_number) third_party_number,
nvl(pptv.customer_site_use,pptv.vendor_site) third_party_bill_site,
pptv.cust_ship_site_use third_party_ship_site,
pptv.cust_po_number third_party_po_number,
(select pha.segment1 from po_headers_all pha where pptv.po_header_id=pha.po_header_id) po_number,
--
case when plv.lease_class_code in ('THIRD_PARTY','SUB_LEASE','REC')
then (select rtv.name from ra_terms_vl rtv where pptv.ap_ar_term_id=rtv.term_id)
else (select atv.name from ap_terms_vl atv where pptv.ap_ar_term_id=atv.term_id)
end payment_terms,
-- billing
(select arm.name from ar_receipt_methods arm where pptv.receipt_method_id=arm.receipt_method_id) payment_method,
(select rctta.name from ra_cust_trx_types_all rctta where pptv.org_id=rctta.org_id and pptv.cust_trx_type_id=rctta.cust_trx_type_id) ar_invoice_type,
(select rsa.name from ra_salesreps_all rsa where pptv.org_id=rsa.org_id and pptv.salesrep_id=rsa.salesrep_id) salesperson,
(select rr.name from ra_rules rr where pptv.inv_rule_id=rr.rule_id) invoicing_rule,
(select rr.name from ra_rules rr where pptv.account_rule_id=rr.rule_id) accounting_rule,
-- payments
pptv.inv_group_name invoice_grouping_rule,
(select adsa.distribution_set_name from ap_distribution_sets_all adsa where pptv.distribution_set_id=adsa.distribution_set_id) distribution_set,
(select ppa.name from pa_projects_all ppa where pptv.project_id=ppa.project_id and pptv.org_id=ppa.org_id) project,
(select pt.task_name from pa_tasks pt where pptv.task_id=pt.task_id) task,
pptv.expenditure_type,
pptv.expenditure_item_date,
(select haouv_exp.name from hr_all_organization_units_vl haouv_exp where pptv.organization_id=haouv_exp.organization_id) expenditure_organization,
-- tax
xxen_util.meaning(decode(pptv.tax_included,'A','Y',pptv.tax_included),'YES_NO',0) tax_included,
pptv.tax_classification_code,
--
(
select
gcck.concatenated_segments
from
pn_distributions_v pdv,
gl_code_combinations_kfv gcck
where
pptv.payment_term_id=pdv.payment_term_id and
pdv.account_id=gcck.code_combination_id and
pdv.account_class in ('LIA','REC') and
pdv.percentage=100
) receivables_liability_account,
(
select
gcck.concatenated_segments
from
pn_distributions_v pdv,
gl_code_combinations_kfv gcck
where
pptv.payment_term_id=pdv.payment_term_id and
pdv.account_id=gcck.code_combination_id and
pdv.account_class in ('EXP','REV') and
pdv.percentage=100
) revenue_expense_account,
(
select
gcck.concatenated_segments
from
pn_distributions_v pdv,
gl_code_combinations_kfv gcck
where
pptv.payment_term_id=pdv.payment_term_id and
pdv.account_id=gcck.code_combination_id and
pdv.account_class in ('ACC','UNEARN') and
pdv.percentage=100
) accrual_account,
--
pptv.term_comments,
--
xxen_util.meaning(pptv.recoverable_flag,'YES_NO',0) recoverable,
xxen_util.meaning(pptv.normalize,'YES_NO',0) normalize,
xxen_util.meaning(pptv.rou_asset_flag,'YES_NO',0) rou_asset,
xxen_util.meaning(pptv.liability_flag,'YES_NO',0) liability,
xxen_util.meaning(pptv.rept_inception_flag,'YES_NO',0) report_from_inception,
xxen_util.meaning(pptv.intercompany_flag,'YES_NO',0) intercompany,
xxen_util.meaning(pptv.changed_flag,'YES_NO',0) changed,
xxen_util.meaning(pptv.include_in_var_rent,'PN_PAYMENT_BKPT_BASIS_TYPE',0) natural_breakpoint_basis,
xxen_util.meaning(pptv.source_module,'PN_TERM_SOURCE_MODULE',0) source,
--
pptv.attribute_category,
pptv.attribute1,
pptv.attribute2,
pptv.attribute3,
pptv.attribute4,
pptv.attribute5,
pptv.attribute6,
pptv.attribute7,
pptv.attribute8,
pptv.attribute9,
pptv.attribute10,
pptv.attribute11,
pptv.attribute12,
pptv.attribute13,
pptv.attribute14,
pptv.attribute15,
--
decode(:p_upload_mode,'Copy',to_number(null),pptv.payment_term_id) payment_term_id,
pptv.term_template_id,
pptv.lease_id,
pptv.lease_change_id,
nvl(pptv.customer_id,pptv.vendor_id) third_party_id,
nvl(pptv.customer_site_use_id,pptv.vendor_site_id) third_party_bill_to_site_id,
pptv.cust_ship_site_id third_party_ship_to_site_id,
to_number(to_char(pptv.start_date,'j')) start_date_j,
to_number(to_char(pptv.end_date,'j')) end_date_j,
to_number(null) upload_row
from
pn_leases_v plv,
pn_payment_terms_v pptv,
(
select
pla.location_id,
max(pla.location_code) keep (dense_rank last order by pla.active_start_date) location_code
from
pn_locations_all pla
group by
pla.location_id
) pla,
hr_all_organization_units_vl haouv
where
1=1 and
:p_upload_mode in (xxen_upload.action_meaning(xxen_upload.action_create)||', '||xxen_upload.action_meaning(xxen_upload.action_update),'Copy') and
plv.lease_id=pptv.lease_id and
plv.org_id=haouv.organization_id and
--
pptv.location_id=pla.location_id(+) and
plv.status=nvl(xxen_util.lookup_code(:p_final_draft_status,'PN_LEASE_STATUS_TYPE',0),'F') and
plv.lease_class=:p_lease_class
