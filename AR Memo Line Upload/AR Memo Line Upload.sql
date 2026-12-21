/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: AR Memo Line Upload
-- Description: Creates and updates standard memo lines as the Memo Lines window (Receivables > Setup > Transactions > Memo Lines): type, tax classification, tax product category, unit list price, unit of measure, revenue account, invoicing and accounting rules, active dates and the descriptive flexfield.
-- Existing memo lines are changed on rows downloaded with Upload Mode Create, Update; a new row with the name of an existing memo line is rejected. Memo lines cannot be deleted, and the operating unit and type of an existing memo line cannot be changed, as in the form. Enter an End Date to inactivate a memo line.
-- Name and Description are maintained in the session language. A Unit of Measure can be entered for type Line only.
-- Excel Example Output: https://www.enginatics.com/example/ar-memo-line-upload/
-- Library Link: https://www.enginatics.com/reports/ar-memo-line-upload/
-- Run Report: https://demo.enginatics.com/

select
null action_,
null status_,
null message_,
null modified_columns_,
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
xxen_util.display_flexfield_context(222,'AR_MEMO_LINES',amlav.attribute_category) memo_line_attribute_category,
xxen_util.display_flexfield_value(222,'AR_MEMO_LINES',amlav.attribute_category,'ATTRIBUTE1',amlav.row_id,amlav.attribute1) memo_line_attribute1,
xxen_util.display_flexfield_value(222,'AR_MEMO_LINES',amlav.attribute_category,'ATTRIBUTE2',amlav.row_id,amlav.attribute2) memo_line_attribute2,
xxen_util.display_flexfield_value(222,'AR_MEMO_LINES',amlav.attribute_category,'ATTRIBUTE3',amlav.row_id,amlav.attribute3) memo_line_attribute3,
xxen_util.display_flexfield_value(222,'AR_MEMO_LINES',amlav.attribute_category,'ATTRIBUTE4',amlav.row_id,amlav.attribute4) memo_line_attribute4,
xxen_util.display_flexfield_value(222,'AR_MEMO_LINES',amlav.attribute_category,'ATTRIBUTE5',amlav.row_id,amlav.attribute5) memo_line_attribute5,
xxen_util.display_flexfield_value(222,'AR_MEMO_LINES',amlav.attribute_category,'ATTRIBUTE6',amlav.row_id,amlav.attribute6) memo_line_attribute6,
xxen_util.display_flexfield_value(222,'AR_MEMO_LINES',amlav.attribute_category,'ATTRIBUTE7',amlav.row_id,amlav.attribute7) memo_line_attribute7,
xxen_util.display_flexfield_value(222,'AR_MEMO_LINES',amlav.attribute_category,'ATTRIBUTE8',amlav.row_id,amlav.attribute8) memo_line_attribute8,
xxen_util.display_flexfield_value(222,'AR_MEMO_LINES',amlav.attribute_category,'ATTRIBUTE9',amlav.row_id,amlav.attribute9) memo_line_attribute9,
xxen_util.display_flexfield_value(222,'AR_MEMO_LINES',amlav.attribute_category,'ATTRIBUTE10',amlav.row_id,amlav.attribute10) memo_line_attribute10,
xxen_util.display_flexfield_value(222,'AR_MEMO_LINES',amlav.attribute_category,'ATTRIBUTE11',amlav.row_id,amlav.attribute11) memo_line_attribute11,
xxen_util.display_flexfield_value(222,'AR_MEMO_LINES',amlav.attribute_category,'ATTRIBUTE12',amlav.row_id,amlav.attribute12) memo_line_attribute12,
xxen_util.display_flexfield_value(222,'AR_MEMO_LINES',amlav.attribute_category,'ATTRIBUTE13',amlav.row_id,amlav.attribute13) memo_line_attribute13,
xxen_util.display_flexfield_value(222,'AR_MEMO_LINES',amlav.attribute_category,'ATTRIBUTE14',amlav.row_id,amlav.attribute14) memo_line_attribute14,
xxen_util.display_flexfield_value(222,'AR_MEMO_LINES',amlav.attribute_category,'ATTRIBUTE15',amlav.row_id,amlav.attribute15) memo_line_attribute15,
amlav.memo_line_id,
to_number(null) upload_row
from
ar_memo_lines_all_vl amlav,
hr_all_organization_units_vl haouv,
gl_code_combinations_kfv gcck
where
1=1 and
amlav.org_id in (select xroa.id from xxen_report_org_access xroa where xroa.access_type='OU') and
amlav.org_id=haouv.organization_id and
amlav.gl_id_rev=gcck.code_combination_id(+)
