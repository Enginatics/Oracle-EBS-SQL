/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: ONT Hold Definition Upload
-- Description: Creates and updates Order Management hold definitions and their authorizations - the Excel equivalent of the Holds window (Order Management > Setup > Orders > Holds).
-- The upload has one row per hold and authorization; a hold without authorizations has one row with a blank Responsibility. Download the holds, change the hold or authorization columns and upload, or add rows for new holds and new authorizations. Set Delete Authorization to Yes to delete the authorization of a row.
-- The form's rules apply: hold names are unique regardless of case, a workflow item needs a workflow activity of that item, changing the workflow item clears the activity, Progress Workflow on Release needs a workflow item, and Apply to Order and Line needs the order line workflow. The effective dates of seeded holds cannot be changed, and their workflow item and activity only when profile OM: Modify Seeded Holds is Yes. An authorization overlapping another of the same responsibility and action is rejected; authorization dates outside the hold's effective dates give a warning.
-- A hold without authorizations for an action can be applied or released by every responsibility; once it has an authorization for an action, only the authorized responsibilities can perform it. Holds are identified by their name, which cannot be changed here. Holds cannot be deleted, as in the form.
-- Excel Example Output: https://www.enginatics.com/example/ont-hold-definition-upload/
-- Library Link: https://www.enginatics.com/reports/ont-hold-definition-upload/
-- Run Report: https://demo.enginatics.com/

select
to_char(null) action_,
to_char(null) status_,
to_char(null) message_,
null modified_columns_,
ohd.name hold_name,
ohd.description hold_description,
xxen_util.meaning(ohd.type_code,'HOLD_TYPE',660) hold_type,
witv.display_name workflow_item,
xxen_util.meaning(ohd.activity_name,decode(ohd.item_type,'OEOH','HOLDABLE_HEADER_ACTIVITIES','OEOL','HOLDABLE_LINE_ACTIVITIES'),660) workflow_activity,
xxen_util.yes(ohd.hold_included_items_flag) hold_included_items,
xxen_util.yes(ohd.progress_wf_on_release_flag) progress_workflow,
xxen_util.yes(ohd.apply_to_order_and_line_flag) apply_to_order_and_line,
ohd.start_date_active effective_from,
ohd.end_date_active effective_to,
frv.responsibility_name||(
select
' ('||fa.application_short_name||')'
from
fnd_application fa
where
fa.application_id=frv.application_id and
frv.responsibility_name in (select frv2.responsibility_name from fnd_responsibility_vl frv2 where frv2.responsibility_id<>frv.responsibility_id)
) responsibility,
xxen_util.meaning(oha.authorized_action_code,'AUTHORIZED_ACTION',660) authorized_action,
oha.start_date_active authorization_from,
oha.end_date_active authorization_to,
null delete_authorization,
ohd.hold_id,
rowidtochar(oha.rowid) authorization_rowid,
null upload_row
from
oe_hold_definitions ohd,
wf_item_types_vl witv,
oe_hold_authorizations oha,
fnd_responsibility_vl frv
where
1=1 and
ohd.item_type=witv.name(+) and
ohd.hold_id=oha.hold_id(+) and
oha.responsibility_id=frv.responsibility_id(+) and
oha.application_id=frv.application_id(+)
