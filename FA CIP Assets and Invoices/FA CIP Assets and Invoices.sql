/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: FA CIP Assets and Invoices
-- Description: CIP (Construction in Progress) and capitalized assets with invoice details. The Asset Type parameter defaults to both; clear it to include expensed and group assets as well.
-- Shows asset master information (type, category, location, tag, cost) and the expense account segments of the asset assignment alongside the AP invoice lines that feed into the asset.
-- Run as-is for invoice-level detail, or use template Asset Summary for an asset-level pivot.
-- Expense Account Segment and Expense Account Segment Value restrict the assets to one value of a segment of their expense account, such as a business unit.
-- Invoice Creation Date From and To restrict the report to the invoice lines created in Fixed Assets in that period.
-- Covers the use cases of:
-- - Monthly CIP Report - Asset Details (CapEx)
-- - Monthly CIP Report - CIP Invoice Activity
-- Excel Example Output: https://www.enginatics.com/example/fa-cip-assets-and-invoices/
-- Library Link: https://www.enginatics.com/reports/fa-cip-assets-and-invoices/
-- Run Report: https://demo.enginatics.com/

select
gl.name ledger,
fbc.book_type_code book,
gl.currency_code currency,
fab.asset_number,
fat.description asset_description,
fl.meaning asset_type,
fakk.concatenated_segments asset_key,
fakk.concatenated_segments||' - '||fat.description asset_key_description,
fab.tag_number,
fcbk.concatenated_segments asset_category,
flk.concatenated_segments asset_location,
fb.cost asset_cost,
fb.date_placed_in_service,
fai.invoice_number,
fai.invoice_date,
fai.fixed_assets_cost invoice_cost,
fai.description invoice_description,
fai.po_number purchase_order,
aps.vendor_name,
&chart_of_accounts
fai.feeder_system_name,
fai.payables_batch_name,
&dff_columns
fai.creation_date invoice_creation_date,
fdh.last_update_date distribution_last_update
from
fa_book_controls fbc,
gl_ledgers gl,
fa_additions_b fab,
fa_lookups fl,
fa_asset_keywords_kfv fakk,
fa_additions_tl fat,
fa_books fb,
fa_distribution_history fdh,
gl_code_combinations gcc,
fa_categories_b_kfv fcbk,
fa_locations_kfv flk,
fa_asset_invoices fai,
ap_suppliers aps
where
fbc.set_of_books_id=gl.ledger_id and
fab.asset_type=fl.lookup_code and
fl.lookup_type='ASSET TYPE' and
fab.asset_id=fat.asset_id and
fat.language=userenv('lang') and
fab.asset_id=fb.asset_id and
fb.book_type_code=fbc.book_type_code and
fb.transaction_header_id_out is null and
fab.asset_id=fdh.asset_id and
fdh.book_type_code=fbc.book_type_code and
fdh.date_ineffective is null and
fdh.code_combination_id=gcc.code_combination_id and
fdh.location_id=flk.location_id and
fab.asset_key_ccid=fakk.code_combination_id(+) and
fab.asset_category_id=fcbk.category_id and
fab.asset_id=fai.asset_id(+) and
fai.date_ineffective(+) is null and
fai.po_vendor_id=aps.vendor_id(+) and
1=1
order by
fab.asset_number,
fai.invoice_number
