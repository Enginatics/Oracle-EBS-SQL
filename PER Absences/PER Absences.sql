/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: PER Absences
-- Description: Absences that overlap the reporting period, one row per absence. An absence without an actual start date is listed by its projected dates, and an absence without an end date counts as ongoing to Date To.
-- Organization, job, position, grade, location, supervisor and payroll are those of the primary assignment at the absence start.
-- Calendar Days in Period counts the days of the absence between Date From and Date To. Days in Period and Hours in Period are the recorded duration, apportioned by calendar days where the absence extends beyond the reporting period. They are blank for an absence without an end date.
-- Accrual Plan is the plan the assignment is enrolled in at the absence start whose absence element is that of the absence type.
-- Days Lost in Period adds the hours, divided by Working Hours per Day, to the days. Employee Absence Spells and Employee Days Lost total the listed absences of the employee, and Bradford Factor is the spells squared times the days lost. Restrict the absence category or type to the absences that should count, usually sickness.
-- Supervisor Hierarchy uses the reporting lines at Date To.
-- Excel Example Output: https://www.enginatics.com/example/per-absences/
-- Library Link: https://www.enginatics.com/reports/per-absences/
-- Run Report: https://demo.enginatics.com/

select
x.business_group,
x.employee_number,
x.employee_name,
x.assignment_number,
x.organization,
x.job,
x.position,
x.grade,
x.location,
x.supervisor,
x.payroll,
x.absence_type,
x.absence_category,
x.absence_reason,
x.start_date,
x.end_date,
x.start_time,
x.end_time,
x.projected_start_date,
x.projected_end_date,
x.absence_days,
x.absence_hours,
xxen_util.yes(x.open_absence) open_absence,
x.calendar_days_in_period,
x.days_in_period,
x.hours_in_period,
x.days_lost_in_period,
x.absence_month,
x.occurrence,
x.notification_date,
x.authorized_by,
x.replaced_by,
x.accrual_plan,
x.comments,
x.created_by,
x.creation_date,
count(*) over (partition by x.person_id) employee_absence_spells,
sum(x.days_lost_in_period) over (partition by x.person_id) employee_days_lost,
power(count(*) over (partition by x.person_id),2)*sum(x.days_lost_in_period) over (partition by x.person_id) bradford_factor
from
(
select
y.*,
round(y.absence_days*y.calendar_days_in_period/(y.absence_end-y.absence_start+1),2) days_in_period,
round(y.absence_hours*y.calendar_days_in_period/(y.absence_end-y.absence_start+1),2) hours_in_period,
round(nullif(nvl(y.absence_days,0)+nvl(y.absence_hours,0)/:working_hours_per_day,0)*y.calendar_days_in_period/(y.absence_end-y.absence_start+1),2) days_lost_in_period
from
(
select
haouv.name business_group,
papf.employee_number,
papf.full_name employee_name,
paaf.assignment_number,
haouv2.name organization,
(select pjv.name from per_jobs_vl pjv where paaf.job_id=pjv.job_id) job,
(select hapft.name from hr_all_positions_f_tl hapft where paaf.position_id=hapft.position_id and hapft.language=userenv('lang')) position,
(select pgv.name from per_grades_vl pgv where paaf.grade_id=pgv.grade_id) grade,
(select hlav.location_code from hr_locations_all_vl hlav where paaf.location_id=hlav.location_id) location,
(select papf2.full_name from per_all_people_f papf2 where paaf.supervisor_id=papf2.person_id and trunc(sysdate) between papf2.effective_start_date and papf2.effective_end_date) supervisor,
(select paypf.payroll_name from pay_all_payrolls_f paypf where paaf.payroll_id=paypf.payroll_id and paa.absence_start between paypf.effective_start_date and paypf.effective_end_date) payroll,
paatv.name absence_type,
xxen_util.meaning(paatv.absence_category,'ABSENCE_CATEGORY',3) absence_category,
(select xxen_util.meaning(paar.name,'ABSENCE_REASON',3) from per_abs_attendance_reasons paar where paa.abs_attendance_reason_id=paar.abs_attendance_reason_id) absence_reason,
paa.date_start start_date,
paa.date_end end_date,
paa.time_start start_time,
paa.time_end end_time,
paa.date_projected_start projected_start_date,
paa.date_projected_end projected_end_date,
paa.absence_days,
paa.absence_hours,
case when paa.date_start is not null and paa.date_end is null then 'Y' end open_absence,
least(nvl(paa.absence_end,:date_to),:date_to)-greatest(paa.absence_start,:date_from)+1 calendar_days_in_period,
to_char(greatest(paa.absence_start,:date_from),'yyyy-mm') absence_month,
paa.occurrence,
paa.date_notification notification_date,
(select papf2.full_name from per_all_people_f papf2 where paa.authorising_person_id=papf2.person_id and trunc(sysdate) between papf2.effective_start_date and papf2.effective_end_date) authorized_by,
(select papf2.full_name from per_all_people_f papf2 where paa.replacement_person_id=papf2.person_id and trunc(sysdate) between papf2.effective_start_date and papf2.effective_end_date) replaced_by,
(
select
listagg(pap.accrual_plan_name,', ') within group (order by pap.accrual_plan_name)
from
pay_accrual_plans pap,
pay_element_links_f pelf,
pay_element_entries_f peef
where
paatv.input_value_id=pap.pto_input_value_id and
pap.accrual_plan_element_type_id=pelf.element_type_id and
paa.absence_start between pelf.effective_start_date and pelf.effective_end_date and
pelf.element_link_id=peef.element_link_id and
paaf.assignment_id=peef.assignment_id and
paa.absence_start between peef.effective_start_date and peef.effective_end_date
) accrual_plan,
xxen_util.long_to_clob('per_absence_attendances','comments',paa.row_id) comments,
xxen_util.user_name(paa.created_by) created_by,
paa.creation_date,
paa.person_id,
paa.absence_start,
paa.absence_end
from
hr_all_organization_units_vl haouv,
(
select
paa.business_group_id,
paa.person_id,
paa.absence_attendance_type_id,
paa.abs_attendance_reason_id,
paa.authorising_person_id,
paa.replacement_person_id,
paa.date_start,
paa.date_end,
paa.time_start,
paa.time_end,
paa.date_projected_start,
paa.date_projected_end,
paa.absence_days,
paa.absence_hours,
paa.occurrence,
paa.date_notification,
paa.created_by,
paa.creation_date,
nvl(paa.date_start,paa.date_projected_start) absence_start,
decode(paa.date_start,null,paa.date_projected_end,paa.date_end) absence_end,
paa.rowid row_id
from
per_absence_attendances paa
) paa,
per_abs_attendance_types_vl paatv,
per_all_people_f papf,
(select paaf.* from per_all_assignments_f paaf where paaf.primary_flag='Y' and paaf.assignment_type in ('E','C')) paaf,
hr_all_organization_units_vl haouv2
where
1=1 and
haouv.organization_id=paa.business_group_id and
paa.absence_start<:date_to+1 and
(paa.absence_end>=:date_from or paa.absence_end is null) and
paa.absence_attendance_type_id=paatv.absence_attendance_type_id and
paa.person_id=papf.person_id and
trunc(sysdate) between papf.effective_start_date and papf.effective_end_date and
paa.person_id=paaf.person_id(+) and
paa.absence_start between paaf.effective_start_date(+) and paaf.effective_end_date(+) and
paaf.organization_id=haouv2.organization_id(+)
) y
) x
order by
x.business_group,
x.employee_name,
x.employee_number,
x.absence_start,
x.start_time
