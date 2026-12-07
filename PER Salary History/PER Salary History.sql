/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: PER Salary History
-- Description: Salary proposals of employee assignments, each with the proposal before it. One row per salary proposal.
-- With Latest Salary Only, the report lists one row per assignment: the approved salary in force at the Effective Date, with the assignment, supervisor and grade rate as at that date. Without it, every proposal is listed with the assignment as at its change date.
-- Annualized Salary is the salary multiplied by the annualization factor of the salary basis; a Period salary basis without a factor uses the number of payroll periods per year. The Grade Rate columns show the grade rate of the salary basis for the grade of the assignment, multiplied by the grade annualization factor. Grade Range Position places the annualized salary between the grade rate minimum (0) and maximum (100), Compa Ratio is its percentage of the mid value.
-- Currency is the input currency of the element of the salary basis. Change Amount and Change Percent compare the amounts as entered, also where the salary basis changed between the two proposals.
-- Supervisor Hierarchy uses the reporting lines at the Effective Date.
-- Excel Example Output: https://www.enginatics.com/example/per-salary-history/
-- Library Link: https://www.enginatics.com/reports/per-salary-history/
-- Run Report: https://demo.enginatics.com/

select
y.business_group,
y.employee_number,
y.employee_name,
y.assignment_number,
y.organization,
y.job,
y.position,
y.grade,
y.location,
y.supervisor,
y.payroll,
y.assignment_status,
y.salary_basis,
y.pay_basis,
y.currency,
y.change_date,
y.previous_salary,
y.salary,
y.change_amount,
y.change_percent,
y.salary*y.pay_factor annualized_salary,
y.change_amount*y.pay_factor annualized_change_amount,
y.proposal_reason,
y.approved,
y.multiple_components,
y.performance_rating,
y.performance_review_date,
y.next_performance_review_date,
y.next_salary_review_date,
y.last_change_date,
pgrf.minimum*y.grade_factor grade_rate_minimum,
pgrf.mid_value*y.grade_factor grade_rate_mid_value,
pgrf.maximum*y.grade_factor grade_rate_maximum,
round((y.salary*y.pay_factor-pgrf.minimum*y.grade_factor)/nullif((pgrf.maximum-pgrf.minimum)*y.grade_factor,0)*100,1) grade_range_position,
round(y.salary*y.pay_factor/nullif(pgrf.mid_value*y.grade_factor,0)*100,1) compa_ratio,
y.primary_assignment,
y.created_by,
y.creation_date
from
(
select
(select haouv.name from hr_all_organization_units_vl haouv where paaf.business_group_id=haouv.organization_id) business_group,
nvl(papf.employee_number,papf.npw_number) employee_number,
papf.full_name employee_name,
paaf.assignment_number,
haouv2.name organization,
(select pjv.name from per_jobs_vl pjv where paaf.job_id=pjv.job_id) job,
(select hapft.name from hr_all_positions_f_tl hapft where paaf.position_id=hapft.position_id and hapft.language=userenv('lang')) position,
pgv.name grade,
(select hlav.location_code from hr_locations_all_vl hlav where paaf.location_id=hlav.location_id) location,
(select papf2.full_name from per_all_people_f papf2 where paaf.supervisor_id=papf2.person_id and x.as_at_date between papf2.effective_start_date and papf2.effective_end_date) supervisor,
(select pap.payroll_name from pay_all_payrolls_f pap where paaf.payroll_id=pap.payroll_id and x.as_at_date between pap.effective_start_date and pap.effective_end_date) payroll,
(select pastt.user_status from per_assignment_status_types_tl pastt where paaf.assignment_status_type_id=pastt.assignment_status_type_id and pastt.language=userenv('lang')) assignment_status,
ppb.name salary_basis,
xxen_util.meaning(ppb.pay_basis,'PAY_BASIS',3) pay_basis,
(
select
petf.input_currency_code
from
pay_input_values_f pivf,
pay_element_types_f petf
where
ppb.input_value_id=pivf.input_value_id and
x.as_at_date between pivf.effective_start_date and pivf.effective_end_date and
pivf.element_type_id=petf.element_type_id and
x.as_at_date between petf.effective_start_date and petf.effective_end_date
) currency,
x.change_date,
x.previous_salary,
x.salary,
x.salary-x.previous_salary change_amount,
round((x.salary-x.previous_salary)/nullif(x.previous_salary,0)*100,2) change_percent,
decode(ppb.pay_annualization_factor,
0,1,
null,decode(ppb.pay_basis,'PERIOD',(select ptpt.number_per_fiscal_year from pay_all_payrolls_f pap, per_time_period_types ptpt where paaf.payroll_id=pap.payroll_id and x.as_at_date between pap.effective_start_date and pap.effective_end_date and pap.period_type=ptpt.period_type)),
ppb.pay_annualization_factor
) pay_factor,
xxen_util.meaning(x.proposal_reason,'PROPOSAL_REASON',3) proposal_reason,
xxen_util.yes(x.approved) approved,
xxen_util.yes(x.multiple_components) multiple_components,
xxen_util.meaning(ppr.performance_rating,'PERFORMANCE_RATING',3) performance_rating,
ppr.review_date performance_review_date,
ppr.next_perf_review_date next_performance_review_date,
x.next_sal_review_date next_salary_review_date,
x.last_change_date,
decode(ppb.grade_annualization_factor,0,1,ppb.grade_annualization_factor) grade_factor,
ppb.rate_id,
paaf.grade_id,
x.as_at_date,
xxen_util.yes(paaf.primary_flag) primary_assignment,
xxen_util.user_name(x.created_by) created_by,
xxen_util.client_time(x.creation_date) creation_date
from
(
select
nvl2(:latest_salary_only,:effective_date,ppp.change_date) as_at_date,
lag(ppp.proposed_salary_n) over (partition by ppp.assignment_id order by ppp.change_date) previous_salary,
lag(ppp.change_date) over (partition by ppp.assignment_id order by ppp.change_date) last_change_date,
max(case when ppp.approved='Y' and ppp.change_date<=:effective_date then ppp.change_date end) over (partition by ppp.assignment_id) latest_change_date,
ppp.proposed_salary_n salary,
ppp.assignment_id,
ppp.change_date,
ppp.proposal_reason,
ppp.approved,
ppp.multiple_components,
ppp.next_sal_review_date,
ppp.performance_review_id,
ppp.created_by,
ppp.creation_date
from
per_pay_proposals ppp
where
1=1
) x,
per_all_assignments_f paaf,
per_all_people_f papf,
hr_all_organization_units_vl haouv2,
per_grades_vl pgv,
per_pay_bases ppb,
per_performance_reviews ppr
where
2=2 and
(:latest_salary_only is null or x.change_date=x.latest_change_date) and
x.assignment_id=paaf.assignment_id and
x.as_at_date between paaf.effective_start_date and paaf.effective_end_date and
paaf.person_id=papf.person_id and
x.as_at_date between papf.effective_start_date and papf.effective_end_date and
paaf.organization_id=haouv2.organization_id and
paaf.grade_id=pgv.grade_id(+) and
paaf.pay_basis_id=ppb.pay_basis_id(+) and
x.performance_review_id=ppr.performance_review_id(+)
) y,
(
select
fnd_number.canonical_to_number(pgrf.minimum) minimum,
fnd_number.canonical_to_number(pgrf.mid_value) mid_value,
fnd_number.canonical_to_number(pgrf.maximum) maximum,
pgrf.rate_id,
pgrf.grade_or_spinal_point_id,
pgrf.effective_start_date,
pgrf.effective_end_date
from
pay_grade_rules_f pgrf
where
pgrf.rate_type='G'
) pgrf
where
3=3 and
y.rate_id=pgrf.rate_id(+) and
y.grade_id=pgrf.grade_or_spinal_point_id(+) and
y.as_at_date between pgrf.effective_start_date(+) and pgrf.effective_end_date(+)
order by
y.employee_name,
y.assignment_number,
y.change_date
