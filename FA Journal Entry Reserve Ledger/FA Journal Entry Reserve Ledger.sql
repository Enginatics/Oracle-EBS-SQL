/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: FA Journal Entry Reserve Ledger
-- Description: Imported Oracle standard journal entry reserve ledger report. The Asset Account column and the template 'Pivot: Account Reconciliation Reserve Ledger' cover the Account Reconciliation Reserve Ledger Report (FAS403), which shows the same reserve ledger grouped by asset account instead of depreciation expense account.
-- Source: Journal Entry Reserve Ledger Report (XML)
-- Short Name: FAS400XML
-- DB package: XXENFAFASXMLP
-- Asset Account Segments is the account of the distribution's latest asset cost line up to the period in Subledger Accounting, and Accounting Status the status of its accounting entry. An entry that is not Final, such as an Invalid one, was not transferred to the General Ledger. Where Create Accounting has not created an entry yet, Accounting Status shows the status of the accounting event, such as Unprocessed, and the account is blank. Both are blank for a distribution whose cost was never accounted in Subledger Accounting, such as an asset added before the upgrade to R12.
-- Excel Example Output: https://www.enginatics.com/example/fa-journal-entry-reserve-ledger/
-- Library Link: https://www.enginatics.com/reports/fa-journal-entry-reserve-ledger/
-- Run Report: https://demo.enginatics.com/

select
  x.company_name      company_name,
  x.ledger            ledger,
  x.book              book,
  x.currency          currency,
  x.period            period,
  x.bal_segment       balancing_segment,
  x.asset_account,
  x.exp_account       expense_account,
  x.rsv_account       reserve_account,
  x.cost_center,
  substr(x.asset_account_entry,1,instr(x.asset_account_entry,chr(1))-1) asset_account_segments,
  substr(x.asset_account_entry,instr(x.asset_account_entry,chr(1))+1) accounting_status,
  x.asset_number,
  x.tag_number,
  x.asset_desc        asset_description,
  x.asset_key,
  x.asset_key||' - '||x.asset_desc asset_key_description,
  x.start_date        date_placed_in_service,
  x.method            depreciation_method,
  x.d_life            "Life Yr.Mo",
  x.cost              cost,
  x.deprn_amount      depreciation_amount,
  x.ytd_deprn         ytd_depreciation,
  x.deprn_reserve     depreciation_reserve,
  x.percent           percent,
  x.transaction_type  transaction_type,
  x.company_name || ': ' || x.book || ' - ' || x.period || ' (' || x.currency || ')' comp_book_prd_curr_label
from
(
select
  fsc.company_name,
  gl.name ledger,
  :p_book book,
  gl.currency_code currency,
  :p_period1 period,
  fnd_flex_xml_publisher_apis.process_kff_combination_1('acct_flex_bal_seg', 'SQLGL', 'GL#', gcc.chart_of_accounts_id, null, gcc.code_combination_id, 'GL_BALANCING', 'Y', 'VALUE') bal_segment,
  frlg.asset_cost_acct asset_account,
  decode(transaction_type,'B',frlg.reserve_acct, fnd_flex_xml_publisher_apis.process_kff_combination_1('acct_flex_acct_seg', 'SQLGL', 'GL#', gcc.chart_of_accounts_id, null, gcc.code_combination_id, 'GL_ACCOUNT', 'Y', 'VALUE') ) exp_account,
  frlg.deprn_reserve_acct rsv_account,
  fnd_flex_xml_publisher_apis.process_kff_combination_1('acct_flex_cost_seg', 'SQLGL', 'GL#', gcc.chart_of_accounts_id, null, gcc.code_combination_id, 'FA_COST_CTR', 'Y', 'VALUE') cost_center,
  max(frlg.asset_account_entry) asset_account_entry,
  fa.asset_number,
  fa.tag_number,
  fa.description asset_desc,
  fakk.concatenated_segments asset_key,
  frlg.date_placed_in_service start_date,
  frlg.method_code method,
  frlg.life life,
  frlg.rate adj_rate,
  fds.bonus_rate bonus_rate,
  frlg.capacity prod,
  sum(decode(frlg.transaction_type,'B',null,frlg.cost)) cost,
  sum(frlg.deprn_amount) deprn_amount,
  sum(frlg.ytd_deprn) ytd_deprn,
  sum(frlg.deprn_reserve) deprn_reserve,
  sum(decode(frlg.transaction_type,'B',null,nvl(frlg.percent,0))) percent,
  frlg.transaction_type t_type,
  case frlg.transaction_type
  when 'P' then 'Partial Unit Retirement'
  when 'F' then 'Full Retirement'
  when 'T' then 'Transfer Out'
  when 'N' then 'Non-depreciating Asset'
  when 'R' then 'Reclassification'
  when 'B' then 'Bonus Depreciation Amount'
  else frlg.transaction_type
  end transaction_type,
  fa_fas400_xmlp_pkg.d_lifeformula(frlg.life, frlg.rate, fds.bonus_rate, frlg.capacity) d_life
from
  fa_system_controls   fsc,
  gl_ledgers           gl,
  (
  select
  y.*,
  coalesce(
  (
  select
  max(gcck.concatenated_segments||chr(1)||xxen_util.meaning(xah.accounting_entry_status_code,'XLA_ACCOUNTING_ENTRY_STATUS',602)) keep (dense_rank last order by fadj.debit_credit_flag) --debit line last, as a reclassification credits the old account
  from
  fa_adjustments fadj,
  fa_distribution_history fdh,
  xla_distribution_links xdl,
  xla_ae_headers xah,
  xla_ae_lines xal,
  gl_code_combinations_kfv gcck
  where
  y.cost_thid=fadj.transaction_header_id and
  fadj.adjustment_type='COST' and
  fadj.distribution_id=fdh.distribution_id and
  y.dh_ccid=fdh.code_combination_id and
  xdl.application_id=140 and
  xdl.source_distribution_type='TRX' and
  fadj.transaction_header_id=xdl.source_distribution_id_num_1 and
  fadj.adjustment_line_id=xdl.source_distribution_id_num_2 and
  xdl.ae_header_id=xah.ae_header_id and
  xah.application_id=140 and
  :p_ca_set_of_books_id=xah.ledger_id and
  xdl.ae_header_id=xal.ae_header_id and
  xdl.ae_line_num=xal.ae_line_num and
  xal.application_id=140 and
  xal.code_combination_id=gcck.code_combination_id
  ),
  chr(1)||coalesce(
  (
  select
  xxen_util.meaning(max(xah.accounting_entry_status_code),'XLA_ACCOUNTING_ENTRY_STATUS',602)
  from
  fa_transaction_headers fth,
  xla_ae_headers xah
  where
  y.cost_thid=fth.transaction_header_id and
  fth.event_id=xah.event_id and
  :p_ca_set_of_books_id=xah.ledger_id and
  xah.application_id=140
  ),
  (
  select
  xxen_util.meaning(xe.event_status_code,'XLA_EVENT_STATUS',602)
  from
  fa_transaction_headers fth,
  xla_events xe
  where
  y.cost_thid=fth.transaction_header_id and
  fth.event_id=xe.event_id and
  xe.application_id=140
  )
  )
  ) asset_account_entry
  from
  (
  select
  frlg.*,
  (
  select
  max(fadj.transaction_header_id)
  from
  fa_book_controls fbc,
  fa_distribution_history fdh,
  fa_adjustments fadj
  where
  fbc.book_type_code=:p_book and
  frlg.asset_id=fdh.asset_id and
  fbc.distribution_source_book=fdh.book_type_code and
  frlg.dh_ccid=fdh.code_combination_id and
  fdh.distribution_id=fadj.distribution_id and
  fbc.book_type_code=fadj.book_type_code and
  frlg.period_counter>=fadj.period_counter_created and
  fadj.adjustment_type='COST'
  ) cost_thid
  from
  fa_reserve_ledger_gt frlg
  ) y
  ) frlg,
  fa_additions         fa,
  fa_asset_keywords_kfv fakk,
  gl_code_combinations gcc,
  &lp_fa_deprn_summary fds
where
  gl.ledger_id            = :p_ca_set_of_books_id and
  fa.asset_id             = frlg.asset_id and
  fa.asset_key_ccid        = fakk.code_combination_id (+) and
  gcc.code_combination_id = frlg.dh_ccid and
  fds.period_counter  (+) = frlg.period_counter and
  fds.book_type_code  (+) = :p_book and
  fds.asset_id        (+) = frlg.asset_id and
  1=1
group by
  fsc.company_name,
  gl.name,
  :p_book,
  gl.currency_code,
  :p_period1,
  fnd_flex_xml_publisher_apis.process_kff_combination_1('acct_flex_bal_seg', 'SQLGL', 'GL#', gcc.chart_of_accounts_id, null, gcc.code_combination_id, 'GL_BALANCING', 'Y', 'VALUE'),
  frlg.asset_cost_acct,
  decode(transaction_type,'B', frlg.reserve_acct,fnd_flex_xml_publisher_apis.process_kff_combination_1('acct_flex_acct_seg', 'SQLGL', 'GL#', gcc.chart_of_accounts_id, null, gcc.code_combination_id, 'GL_ACCOUNT', 'Y', 'VALUE')),
  frlg.deprn_reserve_acct,
  fnd_flex_xml_publisher_apis.process_kff_combination_1('acct_flex_cost_seg', 'SQLGL', 'GL#', gcc.chart_of_accounts_id, null, gcc.code_combination_id, 'FA_COST_CTR', 'Y', 'VALUE'),
  fa.asset_number,
  fa.tag_number,
  fa.description,
  fakk.concatenated_segments,
  frlg.date_placed_in_service,
  frlg.method_code,
  frlg.life,
  frlg.rate,
  frlg.capacity,
  fds.bonus_rate,
  frlg.transaction_type
) x
order by
  x.company_name,
  x.ledger,
  x.book,
  x.currency,
  x.period,
  x.bal_segment,
  x.asset_account,
  x.exp_account,
  x.rsv_account,
  x.cost_center,
  x.asset_number,
  x.tag_number,
  x.asset_desc,
  x.method,
  x.d_life,
  x.start_date
