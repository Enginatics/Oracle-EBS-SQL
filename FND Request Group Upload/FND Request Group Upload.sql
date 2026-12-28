/*************************************************************************/
/*                                                                       */
/*                          (c) Enginatics GmbH                          */
/*                          www.enginatics.com                           */
/*                                                                       */
/*************************************************************************/
-- Report Name: FND Request Group Upload
-- Description: Upload to add concurrent programs to existing request groups and to remove them, as in the Request Groups form.
-- Each row is one program of a request group. Upload Mode Create opens an empty sheet for new assignments. Create, Update downloads the programs of the request groups selected by the parameters; new rows can be added to the same file.
-- Group Application and Program Application default when the name exists in one application only. For a program name that exists in several applications, Program Application defaults when one of them has an enabled program.
-- A program that is disabled or not available in Submit Request cannot be added, only removed.
-- To remove a program, set Delete Record to Yes. Changing the program or request group of a downloaded row adds the new assignment and keeps the old one.
-- Request sets, applications and stage functions of a request group are not included.
-- Excel Example Output: https://www.enginatics.com/example/fnd-request-group-upload/
-- Library Link: https://www.enginatics.com/reports/fnd-request-group-upload/
-- Run Report: https://demo.enginatics.com/

select
null action_,
null status_,
null message_,
null modified_columns_,
frg.request_group_name request_group,
fav.application_name group_application,
fcpv.user_concurrent_program_name program,
fav2.application_name program_application,
null delete_record,
to_number(null) upload_row
from
fnd_request_groups frg,
fnd_application_vl fav,
fnd_request_group_units frgu,
fnd_concurrent_programs_vl fcpv,
fnd_application_vl fav2
where
1=1 and
frg.application_id=fav.application_id and
frg.application_id=frgu.application_id and
frg.request_group_id=frgu.request_group_id and
frgu.request_unit_type='P' and
frgu.unit_application_id=fcpv.application_id and
frgu.request_unit_id=fcpv.concurrent_program_id and
fcpv.application_id=fav2.application_id
