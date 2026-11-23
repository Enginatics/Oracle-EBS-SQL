/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: Blitz Report Custom Reports Converter
-- Description: Lists Oracle EBS concurrent programs that are candidates for conversion to Blitz Report - RDF reports, BI Publisher reports, and other data-extract concurrent programs - with usage statistics. Select the programs to convert with the Convert Program column, then upload the file. The upload submits a host concurrent program that gathers each selected program's source artifacts (.rdf, .ldt, data definition, template, related packages and custom dependencies) into a single zip file for analysis by Enginatics.
-- With Select All Programs set to Yes, every listed row is downloaded with Convert Program set to Yes and already flagged for upload, so after filtering the list you only need to set Convert Program to No on the programs you do not want and upload the file.
-- With Include Custom Views set to Yes, the list additionally shows custom database views whose name starts with the Custom Object Prefix. Selecting a view gathers its definition and its custom dependency closure into the same zip - use this to extract the views that Discoverer-migrated or other custom reports are based on.
-- With Include Noetix Views set to Yes on an instance running NoetixViews, the NOETIXSYS query views are listed as program type Noetix View. Selecting one gathers the complete view definition closure - the view, its NOETIXSYS helper views and packages, and the security wrapper views - into a noetix subfolder of the zip, as input for migrating Noetix based reporting to Blitz Report. Excel4apps Reports Wand programs show as program type Excel4apps and gather their report SQL.
-- With Include WebADI Integrators set to Yes, the enabled WebADI integrators are listed as program type WebADI Integrator, with their interface tables or procedures as Executable. Selecting one gathers the complete integrator definition (interfaces, layouts, contents, mappings, importer, lists of values and security rules), its custom dependencies and the responsibilities that can use it, as input for converting the integrator to a Blitz Upload. Run counts and dates are not shown for integrators.
-- With Include Forms Personalizations set to Yes, every form that carries customer Forms Personalizations is listed as program type Forms Personalization. Selecting one gathers all its form and function level personalization rules as an FNDLOAD file (affrmcus.lct) and the custom objects they reference, for example to review the SQL of their conditions and actions for performance. Oracle-delivered personalizations (with a rule key) are not included.
-- Excel Example Output: https://www.enginatics.com/example/blitz-report-custom-reports-converter/
-- Library Link: https://www.enginatics.com/reports/blitz-report-custom-reports-converter/
-- Run Report: https://demo.enginatics.com/

select
case when :select_all_programs='Y' then xxen_upload.action_meaning(xxen_upload.action_update) end action_,
case when :select_all_programs='Y' then xxen_upload.status_meaning(xxen_upload.status_new) end status_,
case when :select_all_programs='Y' then xxen_util.description('U_EXCEL_MSG_VALIDATION_PENDING','XXEN_REPORT_TRANSLATIONS',0) end message_,
cast(null as varchar2(240)) gather_status,
null modified_columns_,
xxen_util.yes(:select_all_programs) convert_program,
x.application,
x.program,
x.short_name,
x.program_type,
x.executable,
x.method,
x.execution_file_name,
x.output_format,
x.run_count,
x.distinct_users,
x.last_run_date,
x.first_run_date,
x.created_by,
x.creation_date,
x.concurrent_program_id,
x.application_id,
upper(:customer_abbreviation) customer_abbreviation,
upper(:custom_prefix) custom_prefix,
cast(null as number) request_id_,
rownum upload_row
from
(
select
fav.application_name application,
fcpv.user_concurrent_program_name program,
fcpv.concurrent_program_name short_name,
case
when fev.executable_name like 'XXE4A%' then 'Excel4apps'
when exists (select null from xdo_ds_definitions_b xddb where xddb.data_source_code=fcpv.concurrent_program_name and xddb.application_short_name=fav.application_short_name) then 'BI Publisher'
when fev.execution_method_code='P' then 'RDF'
else 'Data Extract'
end program_type,
fev.executable_name executable,
xxen_util.meaning(fev.execution_method_code,'CP_EXECUTION_METHOD_CODE',0) method,
fev.execution_file_name,
xxen_util.meaning(fcpv.output_file_type,'CP_OUTPUT_FILE_TYPE',0) output_format,
nvl(stats.run_count,0) run_count,
nvl(stats.distinct_users,0) distinct_users,
xxen_util.client_time(stats.last_run_date) last_run_date,
xxen_util.client_time(stats.first_run_date) first_run_date,
xxen_util.user_name(fcpv.created_by) created_by,
xxen_util.client_time(fcpv.creation_date) creation_date,
fcpv.concurrent_program_id,
fcpv.application_id
from
fnd_application_vl fav,
fnd_concurrent_programs_vl fcpv,
fnd_executables_vl fev,
(
select
fcr.concurrent_program_id,
fcr.program_application_id,
count(*) run_count,
count(distinct fcr.requested_by) distinct_users,
max(fcr.actual_start_date) last_run_date,
min(fcr.actual_start_date) first_run_date
from
fnd_concurrent_requests fcr
group by
fcr.concurrent_program_id,
fcr.program_application_id
) stats
where
3=3 and
fav.application_id=fcpv.application_id and
fcpv.executable_application_id=fev.application_id and
fcpv.executable_id=fev.executable_id and
fcpv.concurrent_program_id=stats.concurrent_program_id(+) and
fcpv.application_id=stats.program_application_id(+) and
nvl(fcpv.enabled_flag,'Y')='Y'
union all
select
dv.owner application,
dv.view_name program,
dv.view_name short_name,
'Custom View' program_type,
null executable,
'View' method,
null execution_file_name,
null output_format,
to_number(null) run_count,
to_number(null) distinct_users,
to_date(null) last_run_date,
to_date(null) first_run_date,
null created_by,
xxen_util.client_time(do.created) creation_date,
to_number(null) concurrent_program_id,
to_number(null) application_id
from
dba_views dv,
dba_objects do
where
2=2 and
:include_custom_views='Y' and
dv.owner=do.owner and
dv.view_name=do.object_name and
do.object_type='VIEW'
union all
select
'Noetix' application,
dv.view_name program,
dv.view_name short_name,
'Noetix View' program_type,
null executable,
'View' method,
null execution_file_name,
null output_format,
to_number(null) run_count,
to_number(null) distinct_users,
to_date(null) last_run_date,
to_date(null) first_run_date,
null created_by,
xxen_util.client_time(do.created) creation_date,
to_number(null) concurrent_program_id,
to_number(null) application_id
from
dba_views dv,
dba_objects do
where
:include_noetix_views='Y' and
dv.owner='NOETIX_SYS' and
dv.view_name not like 'XXK%' and
dv.view_name not like '%#' and
dv.view_name not like '%\_BASE' escape '\' and
dv.view_name not like 'N\_%' escape '\' and
dv.owner=do.owner and
dv.view_name=do.object_name and
do.object_type='VIEW'
union all
select
fav.application_name application,
biv.user_name program,
biv.integrator_code short_name,
'WebADI Integrator' program_type,
interfaces.interface_name executable,
null method,
null execution_file_name,
null output_format,
to_number(null) run_count,
to_number(null) distinct_users,
to_date(null) last_run_date,
to_date(null) first_run_date,
xxen_util.user_name(biv.created_by) created_by,
xxen_util.client_time(biv.creation_date) creation_date,
to_number(null) concurrent_program_id,
biv.application_id
from
fnd_application_vl fav,
bne_integrators_vl biv,
(
select
bib.integrator_app_id,
bib.integrator_code,
listagg(bib.interface_name,', ') within group (order by bib.upload_order,bib.interface_name) interface_name
from
bne_interfaces_b bib
group by
bib.integrator_app_id,
bib.integrator_code
) interfaces
where
4=4 and
:include_webadi_integrators='Y' and
fav.application_id=biv.application_id and
biv.application_id=interfaces.integrator_app_id(+) and
biv.integrator_code=interfaces.integrator_code(+) and
biv.enabled_flag='Y'
union all
select
fav.application_name application,
forms.user_form_name program,
forms.form_name short_name,
'Forms Personalization' program_type,
null executable,
null method,
null execution_file_name,
null output_format,
to_number(null) run_count,
to_number(null) distinct_users,
to_date(null) last_run_date,
to_date(null) first_run_date,
xxen_util.user_name(forms.created_by) created_by,
xxen_util.client_time(forms.creation_date) creation_date,
to_number(null) concurrent_program_id,
forms.application_id
from
fnd_application_vl fav,
(
select
ffv.form_name,
max(ffv.user_form_name) keep (dense_rank first order by ffv.form_id) user_form_name,
max(ffv.application_id) keep (dense_rank first order by ffv.form_id) application_id,
max(ffcr.created_by) keep (dense_rank first order by ffcr.creation_date) created_by,
min(ffcr.creation_date) creation_date
from
fnd_form_custom_rules ffcr,
fnd_form_vl ffv
where
ffcr.rule_key is null and
ffcr.form_name=ffv.form_name
group by
ffv.form_name
) forms
where
:include_forms_personalizations='Y' and
forms.application_id=fav.application_id
) x
where
1=1
