/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: DIS Workbook Changes
-- Description: Lists every worksheet of the Discoverer workbooks created or saved on or after Changed From, to find what still has to be converted to Blitz Report after a migration round. Enter as Changed From the date the workbooks were exported for that round.
-- Conversion Status is Changed after conversion when a Blitz Report template was converted from the worksheet, found by the Doc Id and Sheet in the template description, and Not converted otherwise. Discoverer records saves per workbook, so a change to one worksheet lists every worksheet of its workbook.
-- Worksheet names and SQL come from table amsdiscoverersql, which Discoverer fills on every save through the end user layer function eultrigger$postsavedocument, and from the converted templates. A workbook with neither is listed once without a worksheet.
-- Excel Example Output: https://www.enginatics.com/example/dis-workbook-changes/
-- Library Link: https://www.enginatics.com/reports/dis-workbook-changes/
-- Run Report: https://demo.enginatics.com/

select
y.workbook,
y.worksheet,
y.owner,
y.change_type,
y.conversion_status,
y.report_name blitz_report,
y.template_name blitz_template,
xxen_util.client_time(y.doc_created_date) created,
y.created_by,
xxen_util.client_time(y.doc_updated_date) last_updated,
y.last_updated_by,
eqs.runs_since_changed_from,
xxen_util.client_time(eqs.last_run) last_run,
y.doc_id workbook_id
&worksheet_sql
from
(
select
x.*,
ws.worksheet,
ws.report_name,
ws.template_name,
case when ws.template_name is null then 'Not converted' else 'Changed after conversion' end conversion_status
from
(
select
ed.doc_id,
ed.doc_name workbook,
xxen_util.dis_user_name(ed.doc_eu_id,:eul) owner,
xxen_util.dis_user_name(ed.doc_eu_id,:eul,'N') owner_user_name,
eeu.eu_username,
case when ed.doc_created_date>=:changed_from then 'Created' else 'Updated' end change_type,
ed.doc_created_date,
xxen_util.dis_user_name(ed.doc_created_by,null,:eul) created_by,
ed.doc_updated_date,
xxen_util.dis_user_name(ed.doc_updated_by,null,:eul) last_updated_by
from
&eul.eul5_documents ed,
&eul.eul5_eul_users eeu
where
1=1 and
(ed.doc_created_date>=:changed_from or ed.doc_updated_date>=:changed_from) and
ed.doc_eu_id=eeu.eu_id
) x,
(
select
z.doc_id,
z.worksheet,
max(z.report_name) report_name,
max(z.template_name) template_name
from
(
select
ed.doc_id,
ads.worksheet_name worksheet,
to_char(null) report_name,
to_char(null) template_name
from
&eul.eul5_documents ed,
&eul.eul5_eul_users eeu,
(select distinct ads.workbook_owner_name, ads.workbook_name, ads.worksheet_name from ams_discoverer_sql ads) ads
where
ed.doc_eu_id=eeu.eu_id and
eeu.eu_username=ads.workbook_owner_name and
ed.doc_name=ads.workbook_name
union all
select
ed.doc_id,
t.worksheet,
t.report_name,
t.template_name
from
&eul.eul5_documents ed,
(
select
to_number(regexp_substr(xrtv.description,chr(10)||'Doc Id: (\d+)',1,1,null,1)) doc_id,
regexp_substr(xrtv.description,'^Workbook: (.+)',1,1,null,1) workbook,
regexp_substr(xrtv.description,chr(10)||'Sheet: (.+)',1,1,null,1) worksheet,
regexp_substr(xrtv.report_description,chr(10)||'EUL: (\w+)',1,1,null,1) eul,
xrtv.report_name,
xrtv.template_name
from
xxen_report_templates_v xrtv
where
xrtv.description like 'Workbook: %'
) t
where
ed.doc_id=t.doc_id and
--the end user layer the template was converted from, or the workbook name where the layer is a copy under another name
(t.eul=:eul or t.workbook=ed.doc_name)
) z
group by
z.doc_id,
z.worksheet
) ws
where
x.doc_id=ws.doc_id(+)
) y,
(
select
eqs.qs_doc_name,
upper(eqs.qs_doc_owner) qs_doc_owner,
eqs.qs_doc_details,
count(case when eqs.qs_created_date>=:changed_from then 1 end) runs_since_changed_from,
max(eqs.qs_created_date) last_run
from
&eul.eul5_qpp_stats eqs
where
eqs.qs_doc_name in (select ed.doc_name from &eul.eul5_documents ed where ed.doc_created_date>=:changed_from or ed.doc_updated_date>=:changed_from)
group by
eqs.qs_doc_name,
upper(eqs.qs_doc_owner),
eqs.qs_doc_details
) eqs
where
2=2 and
y.workbook=eqs.qs_doc_name(+) and
y.owner_user_name=eqs.qs_doc_owner(+) and
y.worksheet=eqs.qs_doc_details(+)
order by
y.owner,
y.workbook,
y.worksheet
