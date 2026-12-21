/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: WIP Move Transactions
-- Description: WIP move transactions of discrete jobs, lot based jobs, repetitive schedules and flow schedules, one row per transaction, as shown in the View Move Transactions form.
-- The report covers the data of the Oracle standard Move Transaction Report (WIPTSMOV): from and to operation, department and intraoperation step, transaction and primary quantity, reason and reference, over-completion, scrap account and the employee who performed the move.
-- A repetitive move is shown once per repetitive schedule it was allocated to, with the schedule's first unit start date and the allocated quantity.
-- Quantity is in the unit of measure the transaction was entered in, Primary Quantity in the assembly's primary unit of measure. Transaction Day is the transaction date without the time, for daily totals.
-- Transactions still pending in the move transaction interface are not included.
-- Excel Example Output: https://www.enginatics.com/example/wip-move-transactions/
-- Library Link: https://www.enginatics.com/reports/wip-move-transactions/
-- Run Report: https://demo.enginatics.com/

select
mp.organization_code,
wmt.transaction_date,
trunc(wmt.transaction_date) transaction_day,
we.wip_entity_name job,
xxen_util.meaning(we.entity_type,'WIP_ENTITY',700) job_type,
wl.line_code line,
wrs.first_unit_start_date schedule_start_date,
wdj.scheduled_completion_date job_due_date,
wdj.scheduled_completion_date-wmt.transaction_date days_early_late,
msiv.concatenated_segments assembly,
msiv.description assembly_description,
msiv.planner_code,
wmt.fm_operation_seq_num from_operation_seq,
wmt.fm_operation_code from_operation_code,
bd_fm.department_code from_department,
xxen_util.meaning(wmt.fm_intraoperation_step_type,'WIP_INTRAOPERATION_STEP',700) from_step,
wmt.to_operation_seq_num to_operation_seq,
wmt.to_operation_code,
bd_to.department_code to_department,
xxen_util.meaning(wmt.to_intraoperation_step_type,'WIP_INTRAOPERATION_STEP',700) to_step,
nvl(wmta.transaction_quantity,wmt.transaction_quantity) quantity,
wmt.transaction_uom uom,
nvl(wmta.primary_quantity,wmt.primary_quantity) primary_quantity,
wmt.primary_uom,
xxen_util.yes(case when wmt.overcompletion_transaction_id is not null then 'Y' end) overcompletion,
wmt.overcompletion_transaction_qty overcompletion_quantity,
wmt.overcompletion_primary_qty,
xxen_util.concatenated_segments(wmt.scrap_account_id) scrap_account,
mtr.reason_name reason,
wmt.reference,
nvl(papf.npw_number,papf.employee_number) employee_number,
papf.full_name employee,
wmt.source_code,
xxen_util.user_name(wmt.created_by) created_by,
wmt.creation_date,
wmt.transaction_id
from
mtl_parameters mp,
wip_move_transactions wmt,
wip_move_txn_allocations wmta,
wip_repetitive_schedules wrs,
wip_entities we,
wip_discrete_jobs wdj,
wip_lines wl,
mtl_system_items_vl msiv,
bom_departments bd_fm,
bom_departments bd_to,
mtl_transaction_reasons mtr,
per_all_people_f papf
where
1=1 and
mp.organization_id in (select xroa.id from xxen_report_org_access xroa where xroa.access_type='INV') and
mp.organization_id=wmt.organization_id and
wmt.transaction_id=wmta.transaction_id(+) and
wmta.repetitive_schedule_id=wrs.repetitive_schedule_id(+) and
wmt.wip_entity_id=we.wip_entity_id and
wmt.wip_entity_id=wdj.wip_entity_id(+) and
wmt.line_id=wl.line_id(+) and
wmt.organization_id=wl.organization_id(+) and
wmt.organization_id=msiv.organization_id(+) and
wmt.primary_item_id=msiv.inventory_item_id(+) and
wmt.fm_department_id=bd_fm.department_id and
wmt.to_department_id=bd_to.department_id and
wmt.reason_id=mtr.reason_id(+) and
wmt.employee_id=papf.person_id(+) and
wmt.transaction_date>=papf.effective_start_date(+) and
wmt.transaction_date<papf.effective_end_date(+)+1
order by
mp.organization_code,
wmt.transaction_date,
wmt.transaction_id,
wrs.first_unit_start_date
