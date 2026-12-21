/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: AR Memo Lines
-- Description: Standard memo lines of the operating units the responsibility has access to, as defined in the Memo Lines window (Receivables > Setup > Transactions > Memo Lines), with their tax, pricing, revenue account and rule setup.
-- Use AR Memo Line Upload to create and update memo lines from Excel.
-- Excel Example Output: https://www.enginatics.com/example/ar-memo-lines/
-- Library Link: https://www.enginatics.com/reports/ar-memo-lines/
-- Run Report: https://demo.enginatics.com/

select
haouv.name operating_unit,
amlav.name,
amlav.description,
rtrim(xxen_util.meaning(amlav.line_type,'STD_LINE_TYPE',222),' +') type,
amlav.tax_code tax_classification,
(select zfpcv.classification_name from ar_memo_lines_all_b amlab, zx_fc_product_categories_v zfpcv where amlav.row_id=amlab.rowid and amlab.tax_product_category=zfpcv.classification_code) tax_product_category,
amlav.unit_std_price unit_list_price,
(select muomv.unit_of_measure from mtl_units_of_measure_vl muomv where amlav.uom_code=muomv.uom_code) unit_of_measure,
gcck.concatenated_segments revenue_account,
nvl2(gcck.code_combination_id,fnd_flex_xml_publisher_apis.process_kff_combination_1('acct','SQLGL','GL#',gcck.chart_of_accounts_id,null,gcck.code_combination_id,'ALL','Y','FULL_DESCRIPTION'),null) account_description,
(select rr.name from ra_rules rr where amlav.invoicing_rule_id=rr.rule_id) invoicing_rule,
(select rr.name from ra_rules rr where amlav.accounting_rule_id=rr.rule_id) accounting_rule,
amlav.start_date,
amlav.end_date,
&dff_columns
xxen_util.user_name(amlav.created_by) created_by,
xxen_util.client_time(amlav.creation_date) creation_date,
xxen_util.user_name(amlav.last_updated_by) last_updated_by,
xxen_util.client_time(amlav.last_update_date) last_update_date,
amlav.memo_line_id
from
ar_memo_lines_all_vl amlav,
hr_all_organization_units_vl haouv,
gl_code_combinations_kfv gcck
where
1=1 and
amlav.org_id in (select xroa.id from xxen_report_org_access xroa where xroa.access_type='OU') and
amlav.org_id=haouv.organization_id and
amlav.gl_id_rev=gcck.code_combination_id(+)
order by
haouv.name,
amlav.name
