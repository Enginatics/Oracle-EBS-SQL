create or replace package apps.xxen_util is

/***********************************************************************************************/
/*                                                                                             */
/*       Blitz Report utility package with reusable functions for Oracle EBS.                  */
/*       While the Blitz Report software is licensed as detailed on our webpage                */
/*       www.enginatics.com this utility package is free for use, regardless if                */
/*       you are a Blitz Report customer or not.                                               */
/*                                                                                             */
/*                               (c) Enginatics GmbH                                           */
/*                                 www.enginatics.com                                          */
/*                                                                                             */
/*                             Copyright and legal notes:                                      */
/*                                                                                             */
/*       Permission is hereby granted, free of charge, to any person obtaining a copy          */
/*       of this software and associated documentation files (the "Software"), to deal         */
/*       in the Software without restriction, including without limitation the rights          */
/*       to use, copy, modify, merge, publish, distribute, sublicense, and/or sell             */
/*       copies of the Software, and to permit persons to whom the Software is                 */
/*       furnished to do so, subject to the following conditions                               */
/*                                                                                             */
/*       The above copyright notice and this permission notice shall be included in            */
/*       all copies or substantial portions of the Software.                                   */
/*                                                                                             */
/*       The software is provided 'As Is', without warranty of any kind, express or            */
/*       implied, including but not limited to the warranties of merchantability,              */
/*       fitness for a particular purpose and noninfringement. in no event shall the           */
/*       authors or copyright holders be liable for any claim, damages or other                */
/*       liability, whether in an action of contract, tort or otherwise, arising from,         */
/*       out of or in connection with the software or the use or other dealings in             */
/*       the software.                                                                         */
/*                                                                                             */
/***********************************************************************************************/

/***********************************************************************************************/
/*  Language code of the EBS base language, for example US.                                    */
/***********************************************************************************************/
function base_language return varchar2 deterministic;

/***********************************************************************************************/
/*  ISO code of the database instance's nls_language parameter, for example en-US.             */
/*  It reads the instance parameter, not the session language.                                 */
/***********************************************************************************************/
function nls_language_iso_code return varchar2;

/***********************************************************************************************/
/*  Returns trunc(sysdate), for SQL with a result_cache hint, which is not cached when it references sysdate directly.  */
/***********************************************************************************************/
function trunc_sysdate return date;

/***********************************************************************************************/
/*  Text of an FND message in the session language, falling back to the base language and then to the message name.  */
/*  p_application_short_name defaults to the Blitz Report application. Message tokens are not substituted.  */
/***********************************************************************************************/
function fnd_message(p_message_name in varchar2, p_application_short_name in varchar2 default null) return varchar2;

/***********************************************************************************************/
/*  Translated meaning of a lookup code in the session language, from fnd_lookup_values, or null when there is none.  */
/*  p_application_id is the lookup's view application id, for example 0 for FND, 222 for AR and 660 for OM lookups.  */
/*  p_code_if_null 'Y' returns the code itself when no meaning exists.                         */
/*  Results are cached, so it is cheap per row. Fixed Assets lookups are kept in fa_lookups and are not found.  */
/***********************************************************************************************/
function meaning(p_lookup_code in varchar2, p_lookup_type in varchar2, p_application_id in varchar2, p_code_if_null in varchar2 default null) return varchar2;

/***********************************************************************************************/
/*  Description of a lookup code in the session language, falling back to the base language.   */
/***********************************************************************************************/
function description(p_lookup_code in varchar2, p_lookup_type in varchar2, p_application_id in varchar2) return varchar2;

/***********************************************************************************************/
/*  Lookup code for a translated meaning in the session language, the reverse of meaning.      */
/*  p_meaning_if_null 'Y' returns the meaning itself when no code is found.                    */
/***********************************************************************************************/
function lookup_code(p_meaning in varchar2, p_lookup_type in varchar2, p_application_id in varchar2, p_meaning_if_null in varchar2 default null) return varchar2;

/***********************************************************************************************/
/*  Translated Yes for 'Y' and null for any other value, to show a flag column as Yes or blank.*/
/***********************************************************************************************/
function yes(p_lookup_code in varchar2) return varchar2;

/***********************************************************************************************/
/*  Escapes the regular expression metacharacters of a text with a backslash, for example ( to \(, so that regexp functions match it literally.  */
/***********************************************************************************************/
function regexp_escape(p_text in varchar2) return varchar2;

/***********************************************************************************************/
/*  Prepares a text for the Blitz Report webservice row format: removes control characters other than tab, line feed and carriage return,  */
/*  and replaces / with ~^, | with `^ and \ with @^.                                           */
/***********************************************************************************************/
function json_translate(p_text in varchar2) return varchar2;

/***********************************************************************************************/
/*  Escapes a text for use inside a JSON string (backslash, double quote and control characters), without adding the quotes. chr(0) is removed.  */
/***********************************************************************************************/
function json_escape(p_text in varchar2) return varchar2;

/***********************************************************************************************/
/*  Escapes a clob of any length for use inside a JSON string, as the varchar2 version does.   */
/***********************************************************************************************/
function json_escape(p_clob in clob) return clob;

/***********************************************************************************************/
/*  Returns 'Y' when p_column_value is one of the values in the semicolon separated list p_parameter_value, otherwise null.  */
/*  Use it in a dependent LOV query, xxen_util.contains(:$flex$.parameter,column)='Y', so that a multiple values parent parameter filters the list.  */
/*  The list may carry the <multiple_values> prefix. When it contains %, its values are matched with like.  */
/***********************************************************************************************/
function contains(p_parameter_value in varchar2, p_column_value in varchar2) return varchar2;

/***********************************************************************************************/
/*  Initcap of an upper case name of more than three characters without blanks, for example PROJECT to Project, to turn flexfield prompts into column headings.  */
/*  Any other text is returned unchanged.                                                      */
/***********************************************************************************************/
function init_cap(p_text in varchar2) return varchar2;

/***********************************************************************************************/
/*  Select statement with the columns profile_option_value and visible_option_value, derived from a profile option's SQL validation.  */
/*  p_translated_only 'Y' returns null when the validation shows the stored value unchanged.   */
/***********************************************************************************************/
function profile_option_value_sql(
p_application_id in number,
p_profile_option_id in number,
p_translated_only in varchar2 default null
) return varchar2 result_cache;

/***********************************************************************************************/
/*  User visible value of a stored profile option value, for example the responsibility name for a responsibility id.  */
/*  Returns the stored value when the option has no list or the value is not in it.            */
/***********************************************************************************************/
function display_profile_option_value(
p_application_id in number,
p_profile_option_id in number,
p_profile_option_value in varchar2
) return varchar2;

/***********************************************************************************************/
/*  Pipelined list of a profile option's valid values, from its SQL validation.                */
/*  Each row is the stored value and the visible value, separated by p_lov_delimter. A validation that cannot run outside the profile form returns no rows.  */
/***********************************************************************************************/
function profile_option_value_lov(
p_application_id in number,
p_profile_option_id in number,
p_lov_delimter in varchar2 default '~'
) return fnd_table_of_varchar2_4000 pipelined;

/***********************************************************************************************/
/*  Name of a descriptive flexfield context, or the code when the flexfield has no context of that code.  */
/***********************************************************************************************/
function display_flexfield_context(
p_application_id in number,
p_descriptive_flexfield_name in varchar2,
p_context_code in varchar2
) return varchar2;

/***********************************************************************************************/
/*  Display value of a descriptive flexfield segment, translating the stored value of a validated segment, for example an id, into what the user sees.  */
/*  Pass the stored value in p_value, or the row's rowid in p_rowid to read it from the flexfield's table. The rowid also supplies the parent and other segment values that dependent value sets need.  */
/*  p_display_mode null returns the value, 'D' the description and 'C' the value followed by ': ' and the description.  */
/*  p_business_group_id, p_organization_id and p_org_information_id feed value sets that reference them. On an error the stored value is returned.  */
/***********************************************************************************************/
function display_flexfield_value(
p_application_id in number,
p_descriptive_flexfield_name in varchar2,
p_context_code in varchar2,
p_column_name in varchar2,
p_rowid in rowid default null,
p_value in varchar2 default chr(0),
p_business_group_id in number default null,
p_organization_id in number default null,
p_org_information_id in number default null,
p_display_mode in varchar2 default null
) return varchar2;

/***********************************************************************************************/
/*  Stored value of a descriptive flexfield segment for its display value, the reverse of display_flexfield_value, for example to pass an uploaded value to an API.  */
/*  p_column_name is the segment column, for example ATTRIBUTE5. p_attribute1 to p_attribute30 carry the display values of all segments, which dependent value sets need.  */
/*  A date is returned in canonical format, a segment without a list returns its display value. p_recursion_path is for internal use.  */
/***********************************************************************************************/
function dff_attribute_value_to_id(
p_application_id in number,
p_descriptive_flexfield_name in varchar2,
p_context_code in varchar2,
p_column_name in varchar2,
p_attribute1 in varchar2 default null,
p_attribute2 in varchar2 default null,
p_attribute3 in varchar2 default null,
p_attribute4 in varchar2 default null,
p_attribute5 in varchar2 default null,
p_attribute6 in varchar2 default null,
p_attribute7 in varchar2 default null,
p_attribute8 in varchar2 default null,
p_attribute9 in varchar2 default null,
p_attribute10 in varchar2 default null,
p_attribute11 in varchar2 default null,
p_attribute12 in varchar2 default null,
p_attribute13 in varchar2 default null,
p_attribute14 in varchar2 default null,
p_attribute15 in varchar2 default null,
p_attribute16 in varchar2 default null,
p_attribute17 in varchar2 default null,
p_attribute18 in varchar2 default null,
p_attribute19 in varchar2 default null,
p_attribute20 in varchar2 default null,
p_attribute21 in varchar2 default null,
p_attribute22 in varchar2 default null,
p_attribute23 in varchar2 default null,
p_attribute24 in varchar2 default null,
p_attribute25 in varchar2 default null,
p_attribute26 in varchar2 default null,
p_attribute27 in varchar2 default null,
p_attribute28 in varchar2 default null,
p_attribute29 in varchar2 default null,
p_attribute30 in varchar2 default null,
p_recursion_path in varchar2 default null
) return varchar2;

/***********************************************************************************************/
/*  Pipelined list of values of a descriptive flexfield segment, for upload column LOVs. Each row is the value and the description, separated by p_lov_delimter.  */
/*  p_context_name takes the context name or code. p_attribute1 to p_attribute30 carry the display values of the segments, which dependent value sets need.  */
/*  A value in the segment's own attribute restricts the list to values starting with its first two characters.  */
/***********************************************************************************************/
function dff_attribute_lov(
p_application_id in number,
p_descriptive_flexfield_name in varchar2,
p_context_name in varchar2,
p_column_name in varchar2,
p_lov_delimter in varchar2 default '~',
p_attribute1 in varchar2 default null,
p_attribute2 in varchar2 default null,
p_attribute3 in varchar2 default null,
p_attribute4 in varchar2 default null,
p_attribute5 in varchar2 default null,
p_attribute6 in varchar2 default null,
p_attribute7 in varchar2 default null,
p_attribute8 in varchar2 default null,
p_attribute9 in varchar2 default null,
p_attribute10 in varchar2 default null,
p_attribute11 in varchar2 default null,
p_attribute12 in varchar2 default null,
p_attribute13 in varchar2 default null,
p_attribute14 in varchar2 default null,
p_attribute15 in varchar2 default null,
p_attribute16 in varchar2 default null,
p_attribute17 in varchar2 default null,
p_attribute18 in varchar2 default null,
p_attribute19 in varchar2 default null,
p_attribute20 in varchar2 default null,
p_attribute21 in varchar2 default null,
p_attribute22 in varchar2 default null,
p_attribute23 in varchar2 default null,
p_attribute24 in varchar2 default null,
p_attribute25 in varchar2 default null,
p_attribute26 in varchar2 default null,
p_attribute27 in varchar2 default null,
p_attribute28 in varchar2 default null,
p_attribute29 in varchar2 default null,
p_attribute30 in varchar2 default null
) return fnd_table_of_varchar2_4000 pipelined;

/***********************************************************************************************/
/*  Pipelined list of values of a key flexfield segment, for example an accounting flexfield segment, for report and upload LOVs.  */
/*  It covers every value set validation type, so a table validated segment returns its values from the validation table.  */
/*  Each row is id, value and description, separated by p_lov_delimter. p_enabled_only 'Y' lists enabled values only. Rows are not sorted.  */
/*  p_segment1 to p_segment30 carry the other segments' values, which dependent value sets need. A value in the requested segment's own position restricts the list to values starting with its first two characters.  */
/*  Values the current responsibility's flexfield value security excludes are left out.        */
/***********************************************************************************************/
function kff_segment_lov(
p_application_id in number,
p_id_flex_code in varchar2,
p_id_flex_num in number,
p_application_column_name in varchar2,
p_lov_delimter in varchar2 default '~',
p_enabled_only in varchar2 default 'Y',
p_segment1 in varchar2 default null,
p_segment2 in varchar2 default null,
p_segment3 in varchar2 default null,
p_segment4 in varchar2 default null,
p_segment5 in varchar2 default null,
p_segment6 in varchar2 default null,
p_segment7 in varchar2 default null,
p_segment8 in varchar2 default null,
p_segment9 in varchar2 default null,
p_segment10 in varchar2 default null,
p_segment11 in varchar2 default null,
p_segment12 in varchar2 default null,
p_segment13 in varchar2 default null,
p_segment14 in varchar2 default null,
p_segment15 in varchar2 default null,
p_segment16 in varchar2 default null,
p_segment17 in varchar2 default null,
p_segment18 in varchar2 default null,
p_segment19 in varchar2 default null,
p_segment20 in varchar2 default null,
p_segment21 in varchar2 default null,
p_segment22 in varchar2 default null,
p_segment23 in varchar2 default null,
p_segment24 in varchar2 default null,
p_segment25 in varchar2 default null,
p_segment26 in varchar2 default null,
p_segment27 in varchar2 default null,
p_segment28 in varchar2 default null,
p_segment29 in varchar2 default null,
p_segment30 in varchar2 default null
) return fnd_table_of_varchar2_4000 pipelined;

/***********************************************************************************************/
/*  Concatenated segments of a GL code combination.                                            */
/*  Cached per session; in a report over many code combinations joining gl_code_combinations_kfv is cheaper.  */
/***********************************************************************************************/
function concatenated_segments(p_code_combination_id in number) return varchar2;

/***********************************************************************************************/
/*  Description of a key flexfield segment value, by default of the accounting flexfield, in full length.  */
/*  p_column_name is the segment column, for example SEGMENT3, and p_id_flex_num the structure, for the accounting flexfield the chart of accounts id.  */
/*  A value of a dependent value set is found only with p_parent_segment_value. Returns null when the value does not exist.  */
/***********************************************************************************************/
function segment_description(
p_segment_value in varchar2,
p_column_name in varchar2,
p_id_flex_num in pls_integer,
p_parent_segment_value in varchar2 default null,
p_application_id in pls_integer default 101,
p_id_flex_code in varchar2 default 'GL#'
) return varchar2;

/***********************************************************************************************/
/*  Descriptions of all segments of a key flexfield combination, one line per segment in the form prompt: description.  */
/*  p_id is the combination id, for example code_combination_id, and p_id_flex_num the structure, for the accounting flexfield the chart of accounts id.  */
/***********************************************************************************************/
function segments_description(
p_id in number,
p_id_flex_num in pls_integer,
p_application_id in pls_integer default 101,
p_id_flex_code in varchar2 default 'GL#'
) return varchar2;

/***********************************************************************************************/
/*  Segment descriptions of a GL code combination, as the other version, with the chart of accounts looked up from the combination. Slower than passing it.  */
/***********************************************************************************************/
function segments_description(p_code_combination_id in number) return varchar2;

/***********************************************************************************************/
/*  Reverses the element order of a delimited path, for example /gordon/supervisor/project to /project/supervisor/gordon.  */
/*  Useful to show sys_connect_by_path in reverse order without changing the start of the connect by query.  */
/*  The text must start with the delimiter, as sys_connect_by_path returns it. Otherwise the first element is lost.  */
/***********************************************************************************************/
function reverse(p_text in varchar2, p_delimiter in varchar2) return varchar2;

/***********************************************************************************************/
/*  Converts a clob to a blob in AL32UTF8, or in the character set p_charset_id (see nls_charset_id). Returns null for an empty clob.  */
/***********************************************************************************************/
function clob_to_blob(p_clob in clob, p_charset_id in number default null) return blob;

/***********************************************************************************************/
/*  Converts a blob encoded in AL32UTF8, or in the character set p_charset_id, to a clob. A UTF-8 byte order mark is removed.  */
/*  Useful for example to read text files stored in the database, such as the SQL of BI Publisher data templates.  */
/***********************************************************************************************/
function blob_to_clob(p_blob in blob, p_charset_id in number default null) return clob;

/***********************************************************************************************/
/*  Returns 'Y' when a blob converts to the database character set without inconvertible characters, otherwise null.  */
/*  Use it to check that an uploaded file has the expected encoding, as blob_to_clob replaces such characters silently.  */
/***********************************************************************************************/
function blob_is_utf8(p_blob in blob, p_charset_id in number default null) return varchar2;

/***********************************************************************************************/
/*  Value of a LONG column as a clob, for the row p_row_id of table p_table_name.              */
/***********************************************************************************************/
function long_to_clob(p_table_name in varchar2, p_column_name in varchar2, p_row_id in rowid) return clob;

/***********************************************************************************************/
/*  Base64 encoding of a blob. On a Unix database server a line break follows about every 32767 characters, so each line fits a SQL*Plus line.  */
/***********************************************************************************************/
function blob_to_base64(p_blob in blob) return clob;

/***********************************************************************************************/
/*  Decodes base64 text to a blob. Line breaks in the text are ignored.                        */
/***********************************************************************************************/
function base64_to_blob(p_clob in clob) return blob;

/***********************************************************************************************/
/*  Length of a clob in bytes, counted in AL32UTF8 encoding.                                   */
/***********************************************************************************************/
function clob_lengthb(p_clob in clob) return number;

/***********************************************************************************************/
/*  Part of a clob of at most p_byte_length bytes, starting at character position p_char_position, up to 32767 bytes.  */
/*  Use dbms_lob.substr(xxen_util.clob_substrb(clob,4000,1)) to read a clob as a varchar2 of up to 4000 bytes in SQL without ORA-06502 on multibyte data.  */
/***********************************************************************************************/
function clob_substrb(p_clob in clob, p_byte_length in pls_integer, p_char_position in pls_integer default 1) return clob;

/***********************************************************************************************/
/*  Replaces the first occurrence of p_search in a clob. Search and replacement may be clobs of any length.  */
/***********************************************************************************************/
function replace_first_occurrence(p_source in clob, p_search in clob, p_replacement in clob) return clob;

/***********************************************************************************************/
/*  Replaces all occurrences of p_search in a clob.                                            */
/*  It repeats until the search text no longer occurs, so it never ends when the replacement contains the search text: use replace_first_occurrence for that.  */
/***********************************************************************************************/
function clob_replace(p_source in clob, p_search in clob, p_replacement in clob) return clob;

/***********************************************************************************************/
/*  Element number p_occurrence of a text delimited by p_separator, trimmed, or null when there are fewer elements.  */
/*  Faster than regexp_substr on long multiple value lists, especially on clobs.               */
/***********************************************************************************************/
function instring(p_text in clob, p_separator in varchar2, p_occurrence in pls_integer) return varchar2 deterministic;

/***********************************************************************************************/
/*  Generates p_rows rows in SQL, numbered from 1 in column_value, for example table(xxen_util.rowgen(n)) rowgen to split a delimited list.  */
/***********************************************************************************************/
function rowgen(p_rows in number) return fnd_table_of_number deterministic;

/***********************************************************************************************/
/*  Class of a dbms_sql column data type code: varchar2, number, date, clob or rowid.          */
/***********************************************************************************************/
function data_type_class(p_data_type in pls_integer) return varchar2;

/***********************************************************************************************/
/*  Columns of a SQL statement, which is parsed and described but not executed, for example select x.* from table(xxen_util.sql_columns('select * from hz_parties')) x.  */
/*  A statement that does not parse returns one row with column_name '---- error ----' and the error in data_type.  */
/*  By default the Number and Date binds of the current Blitz Report run are bound with dummy values; p_skip_binding 'Y' skips that.  */
/***********************************************************************************************/
function sql_columns(p_sql in clob, p_skip_binding in varchar2 default null) return xxen_sql_desc_tab;

/***********************************************************************************************/
/*  Removes empty and blank lines from a text, for example a SQL statement.                    */
/***********************************************************************************************/
function remove_empty_lines(p_clob in clob) return clob;

/***********************************************************************************************/
/*  Converts HTML formatted text to plain text: line and block element ends become line breaks, all other tags are removed and entities decoded.  */
/*  p_remove_empty_lines 'Y' removes all empty lines, otherwise only leading and trailing ones.*/
/***********************************************************************************************/
function html_to_text(p_html in clob, p_remove_empty_lines in varchar2 default null) return clob;

/***********************************************************************************************/
/*  Returns null for 0 and the number otherwise, the same as nullif(p_number,0), for example to avoid ORA-01476 divisor is equal to zero.  */
/***********************************************************************************************/
function zero_to_null(p_number in number) return number;

/***********************************************************************************************/
/*  Duration text for a number of seconds, for example 90061 to 1d 1h 1m 1s. Fractions of a second are truncated.  */
/***********************************************************************************************/
function time(p_seconds in number) return varchar2 deterministic;

/***********************************************************************************************/
/*  Type of an EBS database session, from v$session module and action: Concurrent Request, Concurrent Manager, Form, Oracle Application Framework,  */
/*  Workflow, Business Event, Blitz Report or Discoverer, for example Concurrent Request for the module e:per:cp:pay/pyuslv.  */
/***********************************************************************************************/
function module_type(p_module in varchar2, p_action in varchar2 default null) return varchar2 result_cache;

/***********************************************************************************************/
/*  Display name of what an EBS database session runs, from its v$session module, for example Payroll Worker Process for e:per:cp:pay/pyuslv.  */
/*  Covers concurrent programs and managers, forms, workflow item types, business events, Blitz Reports and Discoverer users. p_program is the v$session program, used as fallback.  */
/***********************************************************************************************/
function module_name(p_module in varchar2, p_program in varchar2 default null) return varchar2;

/***********************************************************************************************/
/*  Responsibility name of an EBS database session, from its v$session action, for example System Administrator for SYSADMIN/SYSTEM_ADMINISTRATOR.  */
/***********************************************************************************************/
function responsibility(p_module in varchar2, p_action in varchar2) return varchar2;

/***********************************************************************************************/
/*  User name followed by the user's description in brackets, for example CLAUDIA (Claudia Renner).  */
/*  The description is the employee name, else the user description, else the email address, and is shown unless profile Blitz Report Show User Description is No.  */
/***********************************************************************************************/
function user_name(p_user_name in varchar2) return varchar2;

/***********************************************************************************************/
/*  User name for a user id, with its description as user_name(p_user_name) shows it. p_show_description 'N' returns the user name only.  */
/***********************************************************************************************/
function user_name(p_user_id in pls_integer, p_show_description in varchar2 default null) return varchar2;

/***********************************************************************************************/
/*  User id for a user name, or null when the user does not exist.                             */
/***********************************************************************************************/
function user_id(p_user_name in varchar2) return pls_integer result_cache;

/***********************************************************************************************/
/*  User name of an EBS database session, from its v$session client_identifier.                */
/*  For a concurrent request or business event session whose client identifier is a request id, it returns the user who submitted the request.  */
/***********************************************************************************************/
function user_name(p_module in varchar2, p_action in varchar2, p_client_id in varchar2) return varchar2 result_cache;

/***********************************************************************************************/
/*  Returns 'Y' when a clob is well formed XML, otherwise the parser error stack.              */
/***********************************************************************************************/
function is_xml(p_clob in clob) return varchar2;

/***********************************************************************************************/
/*  Translated invoice status as the Payables Invoice Workbench shows it, for example Validated, Selected for Payment or Needs Revalidation.  */
/*  Pass the columns of ap_invoices_all. Faster than the version with the invoice id only.     */
/***********************************************************************************************/
function ap_invoice_status(
p_invoice_id in number,
p_invoice_amount in number,
p_payment_status_flag in varchar2,
p_invoice_type_lookup_code in varchar2,
p_validation_request_id in number
) return varchar2;

/***********************************************************************************************/
/*  Translated invoice status as the Payables Invoice Workbench shows it, read from ap_invoices_all for the invoice id.  */
/***********************************************************************************************/
function ap_invoice_status(p_invoice_id in number) return varchar2;

/***********************************************************************************************/
/*  Translated next step of a delivery detail, as the Shipping Transactions form shows it, for example Pick Release or Ship Confirm/Close Trip Stop.  */
/*  Pass the columns of wsh_delivery_details (client_id and replenishment_status are null on EBS 11i). Faster than the version with the delivery detail id only.  */
/***********************************************************************************************/
function wsh_next_step(
p_container_flag in wsh_delivery_details.container_flag%type,
p_released_status in wsh_delivery_details.released_status%type,
p_source_code in wsh_delivery_details.source_code%type,
p_inv_interfaced_flag in wsh_delivery_details.inv_interfaced_flag%type,
p_oe_interfaced_flag in wsh_delivery_details.oe_interfaced_flag%type,
p_client_id in number,
p_replenishment_status in varchar2,
p_move_order_line_id in wsh_delivery_details.move_order_line_id%type
) return varchar2;

/***********************************************************************************************/
/*  Translated next step of a delivery detail, as the Shipping Transactions form shows it, read from wsh_delivery_details for the delivery detail id.  */
/***********************************************************************************************/
function wsh_next_step(p_delivery_detail_id in number) return varchar2;

/***********************************************************************************************/
/*  Converts a server date to the user's client time zone, when profile Enable Timezone Conversions is Yes and the two time zones differ.  */
/***********************************************************************************************/
function client_time(p_date in date) return date deterministic;

/***********************************************************************************************/
/*  Converts a date in the user's client time zone to the server time zone, when profile Enable Timezone Conversions is Yes and the two time zones differ.  */
/***********************************************************************************************/
function server_time(p_date in date) return date deterministic;

/***********************************************************************************************/
/*  Converts a canonical date text (YYYY/MM/DD [HH24:MI:SS]) to the user's display date format.*/
/*  Text that is not a canonical date, such as the expression sysdate-30, is returned unchanged.  */
/***********************************************************************************************/
function canonical_to_displaydate(p_canonical_value in varchar2) return varchar2;

/***********************************************************************************************/
/*  Converts a canonical date text (YYYY/MM/DD [HH24:MI:SS]) to the user's display date and time format, for DateTime parameters.  */
/*  Text that is not a canonical date is returned unchanged.                                   */
/***********************************************************************************************/
function canonical_to_displaydt(p_canonical_value in varchar2) return varchar2;

/***********************************************************************************************/
/*  Application name for an application short name. AP, GL and FA are accepted for SQLAP, SQLGL and OFA.  */
/***********************************************************************************************/
function application_name(p_application_short_name in varchar2) return varchar2 result_cache;

/***********************************************************************************************/
/*  Short name Blitz Report shows for an application: AP, GL and FA for SQLAP, SQLGL and OFA, null for DUMMY. Used for report short names.  */
/***********************************************************************************************/
function application_short_name_trans(p_application_short_name in varchar2) return varchar2 deterministic;

/***********************************************************************************************/
/*  Application short name for an application name, with AP, GL and FA for SQLAP, SQLGL and OFA, and Blitz for Blitz Report.  */
/***********************************************************************************************/
function application_short_name(p_application_name in varchar2) return varchar2 result_cache;

/***********************************************************************************************/
/*  Discoverer migration: number of worksheet executions logged in an EUL's eul5_qpp_stats within the import history period.  */
/***********************************************************************************************/
function dis_eul_usage_count(p_eul varchar2) return number;

/***********************************************************************************************/
/*  Discoverer migration: business areas of a folder, comma separated.                         */
/***********************************************************************************************/
function dis_business_area(p_obj_id in number, p_eul in varchar2) return varchar2;

/***********************************************************************************************/
/*  Discoverer migration: display name of a folder type, Standard, Complex view or Custom SQL. */
/***********************************************************************************************/
function dis_folder_type(p_obj_type in varchar2) return varchar2 deterministic;

/***********************************************************************************************/
/*  Discoverer migration: display name of an expression type, Condition, Calculated Item, Item or Join Predicate.  */
/***********************************************************************************************/
function dis_item_type(p_exp_type in varchar2) return varchar2 deterministic;

/***********************************************************************************************/
/*  Discoverer migration: the default EUL, from profile Blitz Report Discoverer Default EUL, else the EUL with the most executions.  */
/***********************************************************************************************/
function dis_default_eul return varchar2;

/***********************************************************************************************/
/*  Discoverer migration: EUL user name for an EUL user id.                                    */
/***********************************************************************************************/
function dis_user(p_user_id in number, p_eul in varchar2) return varchar2 result_cache;

/***********************************************************************************************/
/*  Discoverer migration: the EBS user name or responsibility name for a Discoverer user name. */
/***********************************************************************************************/
function dis_user_name(p_username in varchar2, p_show_description in varchar2 default null, p_eul in varchar2 default null) return varchar2;

/***********************************************************************************************/
/*  Discoverer migration: the EBS user name or responsibility name for an EUL user id.         */
/***********************************************************************************************/
function dis_user_name(p_user_id in number, p_eul in varchar2, p_show_description in varchar2 default null) return varchar2 result_cache;

/***********************************************************************************************/
/*  Discoverer migration: type of a Discoverer user name, User, Responsibility or Database.    */
/***********************************************************************************************/
function dis_user_type(p_username in varchar2) return varchar2 result_cache;

/***********************************************************************************************/
/*  Discoverer migration: type of an EUL user id, User, Responsibility or Database.            */
/***********************************************************************************************/
function dis_user_type(p_user_id in number, p_eul in varchar2) return varchar2 result_cache;

/***********************************************************************************************/
/*  Discoverer migration: SQL text of a custom SQL or complex folder.                          */
/***********************************************************************************************/
function dis_folder_sql(p_object_id in number, p_eul in varchar2) return clob;

/***********************************************************************************************/
/*  Discoverer migration: SQL text of a custom SQL or complex folder, as an inline view without the outer select and apps. prefixes.  */
/***********************************************************************************************/
function dis_folder_sql2(p_object_id in number, p_eul in varchar2) return clob;

/***********************************************************************************************/
/*  Discoverer migration: SQL text of a custom SQL or complex folder, as select * from the folder's inline view.  */
/***********************************************************************************************/
function dis_folder_sql3(p_object_id in number, p_eul in varchar2) return clob;

/***********************************************************************************************/
/*  Discoverer migration: LOV query for a Discoverer item, to create a Blitz Report LOV.       */
/***********************************************************************************************/
function dis_lov_query(p_exp_id in pls_integer, p_eul in varchar2) return clob;

/***********************************************************************************************/
/*  Discoverer migration: SQL of a worksheet, from the logging table ams_discoverer_sql.       */
/***********************************************************************************************/
function dis_worksheet_sql(p_workbook_owner_name in varchar2, p_workbook_name in varchar2, p_worksheet_name in varchar2) return clob;

/***********************************************************************************************/
/*  Discoverer migration: 'Y' when an EUL has execution statistics in eul5_qpp_stats from which folders can be imported.  */
/***********************************************************************************************/
function dis_folder_exists(p_eul in varchar2) return varchar2;

/***********************************************************************************************/
/*  Discoverer migration: ids of the items an eul5_qpp_stats record used, comma separated.     */
/***********************************************************************************************/
function dis_qs_exp_ids(p_qs_id in number, p_eul in varchar2, p_type in varchar2 default null) return clob;

/***********************************************************************************************/
/*  Discoverer migration: object type of a folder.                                             */
/***********************************************************************************************/
function dis_obj_type(p_obj_id in varchar2, p_eul in varchar2) return varchar2 result_cache;

/***********************************************************************************************/
/*  Discoverer migration: object id of a folder for its identifier.                            */
/***********************************************************************************************/
function dis_obj_id(p_object_key in varchar2, p_eul in varchar2) return number result_cache;

/***********************************************************************************************/
/*  Discoverer migration: expression id of a folder item.                                      */
/***********************************************************************************************/
function dis_exp_id(p_object_key in varchar2, p_item_name in varchar2, p_eul in varchar2) return pls_integer result_cache;

/***********************************************************************************************/
/*  Discoverer migration: data type of a folder item, Number, Date or Char.                    */
/***********************************************************************************************/
function dis_exp_data_type(p_object_key in varchar2, p_item_name in varchar2, p_eul in varchar2) return varchar2 result_cache;

/***********************************************************************************************/
/*  Default MRP plan of an organization: the plan named in profile MRP_DEFAULT_PLAN when it plans the organization, otherwise the first by name.  */
/*  Only completed MRP plans that are not disabled are considered.                             */
/***********************************************************************************************/
function compile_designator(p_org_id in pls_integer) return varchar2;

/***********************************************************************************************/
/*  Date p_offset_days working days from p_date in manufacturing calendar p_calendar_code (bom_calendar_dates).  */
/*  A start date that is not a working day counts from the next working day for a positive offset and from the previous one for a negative offset.  */
/*  With offset 0 it returns the date itself, or the next working day.                         */
/***********************************************************************************************/
function calendar_date_offset(p_date in date, p_calendar_code in varchar2, p_offset_days in number default 0, p_calendar_exception_set_id in number default -1) return date;

/***********************************************************************************************/
/*  Next value of a sequence. Use it in the insert branch of a merge, where seq.nextval would use up a value for every updated row too.  */
/*  The name is concatenated into dynamic PL/SQL, so pass a sequence name only, never user input.  */
/***********************************************************************************************/
function sequence_nextval(p_sequence_name in varchar2) return number;

/***********************************************************************************************/
/*  BCP 47 code for an Oracle language code, for example en-GB for GB or zh-Hans for ZHS.      */
/***********************************************************************************************/
function bcp47_language(p_language_code in varchar2) return varchar result_cache;

/***********************************************************************************************/
/*  Location information, such as country or city, of an IP address from a geolocation web service, cached per address.  */
/*  The service is called with p_service_url followed by the IP address. For an XML response p_path is the XPath of the value, for JSON the name of a top level field.  */
/*  p_wallet_path is the Oracle wallet with the service's root certificate for an https URL. The database needs a network ACL for the service.  */
/***********************************************************************************************/
function geolocation(p_service_url in varchar2, p_ip_address in varchar2, p_path in varchar2, p_wallet_path in varchar2 default null) return varchar2 result_cache;

/***********************************************************************************************/
/*  Value of a parameter of the Blitz Report run executing in the session, from a concurrent request or the Excel add-in, for PL/SQL the run calls,  */
/*  for example xxen_util.parameter_value('Operating Unit'), with the English parameter name, or by bind name with p_parameter_bind.  */
/*  Multiple values are returned as <multiple_values>A;B.  */
/***********************************************************************************************/
function parameter_value(p_parameter_name in varchar2 default null, p_parameter_bind in varchar2 default null) return varchar2;

/***********************************************************************************************/
/*  Id of the original order line a split line derives from, following split_from_line_id up to the first line. A line that was never split returns its own id.  */
/*  A function is needed because the optimizer does not execute this connect by correctly inside a larger query.  */
/***********************************************************************************************/
function orig_order_line_id(p_split_from_line_id in number) return number;

/***********************************************************************************************/
/*  Default ledger name for the current user: the single primary ledger of the responsibility's data access set, or with several, the one of the default operating unit.  */
/*  Returns null when no single ledger qualifies. On EBS 11i it is the set of books of profile GL Set of Books ID.  */
/***********************************************************************************************/
function default_ledger return varchar2;

/***********************************************************************************************/
/*  Default operating unit name for the current user: the only operating unit the session's MOAC access (restricted to profile MO: Default Operating Unit when set) contains.  */
/*  Returns null when there are several or none, or MOAC is not initialized.                   */
/***********************************************************************************************/
function default_operating_unit return varchar2;

/***********************************************************************************************/
/*  Value of a parameter in the user's latest run of its report in the current responsibility within the last 60 days, for parameter defaults.  */
/***********************************************************************************************/
function previous_parameter_value(p_parameter_id in pls_integer) return varchar2;

/***********************************************************************************************/
/*  Select list text with one column per descriptive flexfield segment of a table, for a lexical parameter in report SQL, preceded by the context column.  */
/*  A segment prompt used in several contexts becomes one column, headed by the prompt. p_table_name is the flexfield's application table and p_table_alias its alias in the SQL.  */
/*  p_descr_flex_context_code restricts it to one context, p_column_name_prefix prefixes the headings, p_hide_column_name 'Y' omits the aliases (for a group by) and p_prefix replaces each expression.  */
/*  p_display_mode null shows values, 'C' value and description, 'S' an additional description column. p_row_id is the rowid column if not rowid.  */
/*  p_regional_localization 'Y' returns the global descriptive flexfield of the default operating unit's country (or p_org_id's) instead.  */
/*  Every column ends with a comma, so place the lexical before another column of the outermost select.  */
/***********************************************************************************************/
function dff_columns(
p_table_name in varchar2,
p_table_alias in varchar2 default null,
p_descr_flex_context_code in varchar2 default null,
p_column_name_prefix in varchar2 default null,
p_prefix in varchar2 default null,
p_hide_column_name in varchar2 default null,
p_row_id in varchar2 default null,
p_regional_localization in varchar2 default null,
p_org_id in number default null,
p_display_mode in varchar2 default null,
p_scalar_subquery in varchar2 default 'Y'
) return clob;

/***********************************************************************************************/
/*  Select list text with one column per category segment of category set p_category_set_name, followed by the category description, for a lexical parameter in report SQL.  */
/*  The arguments name the item table alias and its item and organization id columns. An item with several categories in the set shows its first.  */
/*  Every column ends with a comma, so place the lexical before another column of the outermost select.  */
/***********************************************************************************************/
function item_category_columns(p_category_set_name in varchar2, p_table_alias in varchar2 default 'msiv', p_item_id_column in varchar2 default 'inventory_item_id', p_org_id_column in varchar2 default 'organization_id', p_column_name_prefix in varchar2 default null) return clob;

/***********************************************************************************************/
/*  Waits for a concurrent request to complete and returns Success when it completed Normal or Warning, otherwise Error.  */
/*  x_status returns the request status and x_message its completion message. It waits without a time limit.  */
/***********************************************************************************************/
function wait_for_request(p_conc_request_id in number, x_status out varchar2, x_message out varchar2) return varchar2;

/***********************************************************************************************/
/*  Functional currency of a ledger.                                                           */
/***********************************************************************************************/
function functional_currency_code(p_ledger_name in varchar2) return varchar2;

/***********************************************************************************************/
/*  Latest period of a ledger that has been opened, whether it is still open or closed since.  */
/***********************************************************************************************/
function latest_open_period(p_ledger_name in varchar2) return varchar2;

/***********************************************************************************************/
/*  Blitz FSG: display name 'prompt (number)' of an accounting segment of a ledger's chart of accounts, by display name, else by segment number.  */
/***********************************************************************************************/
function segment_name(p_ledger_name in varchar2, p_segment_prop_value in varchar2, p_segment_num in number) return varchar2;

/***********************************************************************************************/
/*  Ledger id for a ledger name. On EBS 11i the set of books id.                               */
/***********************************************************************************************/
function ledger_id(p_ledger_name in varchar2) return number result_cache;

/***********************************************************************************************/
/*  Chart of accounts id of a ledger.                                                          */
/***********************************************************************************************/
function coa_id(p_ledger_name in varchar2) return number result_cache;

/***********************************************************************************************/
/*  Returns 'Y' when the current responsibility has flexfield value security rules, otherwise null.  */
/*  Profile Blitz Report Disable GL Flex Value Security set to Yes always returns null.        */
/***********************************************************************************************/
function has_flex_value_security return varchar2;

/***********************************************************************************************/
/*  Flexfield value security: returns 'Y' when the responsibility may access a value of a value set, null when its security rules exclude it.  */
/*  It applies the rules as the EBS flexfield engine does, hierarchical security included, on EBS 11i and R12. Results are cached per session.  */
/*  Call it only for segments with Security Enabled: a value set shared with an unsecured segment is not secured there.  */
/***********************************************************************************************/
function flex_value_accessible(p_resp_appl_id in number, p_resp_id in number, p_flex_value_set_id in number, p_flex_value in varchar2) return varchar2;

/***********************************************************************************************/
/*  Flexfield value security for a whole GL code combination: returns 'Y' when every security enabled segment value is accessible, otherwise null.  */
/*  Use it in place of gl_security_pkg. Results are cached per session.                        */
/***********************************************************************************************/
function flex_ccid_accessible(p_resp_appl_id in number, p_resp_id in number, p_code_combination_id in number) return varchar2;

/***********************************************************************************************/
/*  returns 'Y' if Purchasing document security needs to be applied for a document type:       */
/*  REQUISITION, PO (standard, planned, blanket and contract) or RELEASE                       */
/***********************************************************************************************/
function has_po_document_security(p_document_type in varchar2) return varchar2;

/***********************************************************************************************/
/*  Purchasing document security predicate for a report's document header alias, as the       */
/*  Purchasing summary forms apply it (po_document_checks_pvt.po_security_check)               */
/***********************************************************************************************/
function po_document_security(p_document_type in varchar2, p_alias in varchar2) return varchar2;

/***********************************************************************************************/
/*  Escapes a text for XML: replaces ampersand, less than, greater than and double quote by entities and control characters by blanks, and cuts the result to 4000 bytes.  */
/*  A value written as ="text" is unwrapped first.                                             */
/***********************************************************************************************/
function xml_escape(p_text in varchar2) return varchar2;

/***********************************************************************************************/
/*  Replaces the XML entities for ampersand, less than, greater than and double quote by the characters.  */
/***********************************************************************************************/
function xml_unescape(p_text in varchar2) return varchar2;

/***********************************************************************************************/
/*  Replaces the XML entities for ampersand, less than, greater than and double quote by the characters, in a clob.  */
/***********************************************************************************************/
function xml_unescape_clob(p_text in clob) return clob;

/***********************************************************************************************/
/*  Escapes a text for XML element content: replaces ampersand, less than and greater than by entities and control characters other than tab, line feed and carriage return by blanks.  */
/*  A value written as ="text" is unwrapped first.                                             */
/***********************************************************************************************/
function xml_attribute_value(p_vchr in varchar2) return varchar2;

/***********************************************************************************************/
/*  Removes the order by clause from the end of a SQL statement.                               */
/*  Only the first order by of the text is considered, so a statement with an earlier one, such as in an analytic function, is returned unchanged.  */
/***********************************************************************************************/
function remove_order_by(p_text in clob) return clob;

/***********************************************************************************************/
/*  True when the database holds Oracle EBS (the APPLSYS schema exists).                       */
/***********************************************************************************************/
function is_ebs_database return boolean;

/***********************************************************************************************/
/*  Returns 'Y' when India Localization (JAI) is installed and its party registration API is available, otherwise null.  */
/***********************************************************************************************/
function jai_installed return varchar2 result_cache;

/***********************************************************************************************/
/*  Returns null when the uploads can process their India GST columns, otherwise why these must be blank: India Localization  */
/*  is not installed, or the installation dropped package xxen_jai_gst_upload because India Localization's patch level is too old.  */
/***********************************************************************************************/
function jai_gst_message return varchar2;

/***********************************************************************************************/
/*  Temporary URL to view a concurrent request's output (p_file_type 'O') or log file ('L') without logging in.  */
/***********************************************************************************************/
function concurrent_request_file_url(p_file_type in varchar2, p_request_id in number) return varchar2;

/***********************************************************************************************/
/*  Excel column letters for a column number, for example 3 to C.                              */
/***********************************************************************************************/
function colname(p_col in pls_integer) return varchar2;

/***********************************************************************************************/
/*  Excel column number for upper case column letters, for example C to 3.                     */
/***********************************************************************************************/
function colnum(p_column_name in varchar2) return pls_integer;

/***********************************************************************************************/
/*  Excel serial date number of a date, as text with a period as decimal separator, for example 45658 for 01-Jan-2025.  */
/***********************************************************************************************/
function date_to_excel_date(p_date in date) return varchar2 deterministic;

/***********************************************************************************************/
/*  Date for an Excel serial date number, passed as text with a period as decimal separator.   */
/***********************************************************************************************/
function excel_date_to_date(p_excel_date in varchar2) return date deterministic;

/***********************************************************************************************/
/*  MIME type for a file name by its extension, application/octet-stream when the extension is not known.  */
/***********************************************************************************************/
function file_content_type(p_file_name in varchar2) return varchar2;

/***********************************************************************************************/
/*  DDL of a database object, rebuilt from the dba_ data dictionary views: packages and other source, views, tables, sequences, synonyms,  */
/*  indexes, materialized views and database links. Returns null for other object types and on error.  */
/***********************************************************************************************/
function object_ddl(p_object_type in varchar2, p_object_name in varchar2, p_owner in varchar2) return clob;

end xxen_util;
/

create or replace package body apps.xxen_util is

/***********************************************************************************************/
/*                                                                                             */
/*       Blitz Report utility package with reusable functions for Oracle EBS.                  */
/*       While the Blitz Report software is licensed as detailed on our webpage                */
/*       www.enginatics.com this utility package is free for use, regardless if                */
/*       you are a Blitz Report customer or not.                                               */
/*                                                                                             */
/*                               (c) Enginatics GmbH                                           */
/*                                 www.enginatics.com                                          */
/*                                                                                             */
/*                             Copyright and legal notes:                                      */
/*                                                                                             */
/*       Permission is hereby granted, free of charge, to any person obtaining a copy          */
/*       of this software and associated documentation files (the "Software"), to deal         */
/*       in the Software without restriction, including without limitation the rights          */
/*       to use, copy, modify, merge, publish, distribute, sublicense, and/or sell             */
/*       copies of the Software, and to permit persons to whom the Software is                 */
/*       furnished to do so, subject to the following conditions                               */
/*                                                                                             */
/*       The above copyright notice and this permission notice shall be included in            */
/*       all copies or substantial portions of the Software.                                   */
/*                                                                                             */
/*       The software is provided 'As Is', without warranty of any kind, express or            */
/*       implied, including but not limited to the warranties of merchantability,              */
/*       fitness for a particular purpose and noninfringement. in no event shall the           */
/*       authors or copyright holders be liable for any claim, damages or other                */
/*       liability, whether in an action of contract, tort or otherwise, arising from,         */
/*       out of or in connection with the software or the use or other dealings in             */
/*       the software.                                                                         */
/*                                                                                             */
/***********************************************************************************************/

type g_dff_bind_rec_type is record (flex varchar2(100), bind varchar2(100), column_name varchar2(30), data_type varchar2(1));
type g_dff_bind_tbl_type is table of g_dff_bind_rec_type index by pls_integer;
type g_flag_tbl_type is table of varchar2(1) index by varchar2(4011);
g_security_resp varchar2(33):='-'; --responsibility the flex value security caches belong to
g_value_set_security g_flag_tbl_type;
g_value_access g_flag_tbl_type;
g_ccid_access g_flag_tbl_type;
type g_segments_tbl_type is table of varchar2(800) index by varchar2(40);
g_concatenated_segments g_segments_tbl_type;
c_security_cache_size constant pls_integer:=200000; --about 22 MB of session memory per cache, which then stops adding entries
--control characters that json requires as \u00XX escapes, apart from the ones with a short escape
c_json_controls constant varchar2(26):=chr(1)||chr(2)||chr(3)||chr(4)||chr(5)||chr(6)||chr(7)||chr(11)||chr(14)||chr(15)||chr(16)||chr(17)||chr(18)||chr(19)||chr(20)||chr(21)||chr(22)||chr(23)||chr(24)||chr(25)||chr(26)||chr(27)||chr(28)||chr(29)||chr(30)||chr(31);
--every character json_escape changes, behind an x that utl_raw.translate keeps while it removes the others
c_json_escaped constant raw(35):=utl_raw.cast_to_raw('x'||chr(0)||'\"'||chr(8)||chr(9)||chr(10)||chr(12)||chr(13)||c_json_controls);
c_json_kept constant raw(1):=utl_raw.cast_to_raw('x');

function value_set_security(p_resp_appl_id in number, p_resp_id in number, p_flex_value_set_id in number) return varchar2;


function base_language return varchar2 deterministic is
begin
  for c in (select fl.language_code from fnd_languages fl where fl.installed_flag='B') loop
    return c.language_code;
  end loop;
end base_language;


function nls_language_iso_code return varchar2 is
begin
  for c in (
  select
  lower(fl.iso_language)||'-'||upper(fl.iso_territory) nls_language_iso_code
  from
  v$parameter vp,
  fnd_languages fl
  where
  vp.name='nls_language' and
  upper(vp.value)=fl.nls_language
  ) loop
    return c.nls_language_iso_code;
  end loop;
end nls_language_iso_code;


function trunc_sysdate return date is
begin
  return trunc(sysdate);
end trunc_sysdate;


function fnd_message(p_message_name in varchar2, p_application_short_name in varchar2 default null) return varchar2 is
function fnd_message_(p_message_name in varchar2, p_userenv_lang in varchar2, p_application_short_name in varchar2) return varchar2 result_cache is
l_message varchar2(4000);
begin
  for c in (
  select distinct
  min(fnm.message_text) keep (dense_rank first order by decode(fnm.language_code,base_language,2,1)) over () message_text
  from
  fnd_application fa,
  fnd_new_messages fnm
  where
  fa.application_short_name=p_application_short_name and
  fa.application_id=fnm.application_id and
  fnm.message_name=p_message_name and
  fnm.language_code in (base_language,p_userenv_lang)
  ) loop
    l_message:=c.message_text;
  end loop;
  return nvl(l_message,p_message_name);
end fnd_message_;
begin
  return fnd_message_(p_message_name, userenv('lang'), coalesce(p_application_short_name,xxen_api.application_short_name));
end fnd_message;


function meaning(p_lookup_code in varchar2, p_lookup_type in varchar2, p_application_id in varchar2, p_code_if_null in varchar2 default null) return varchar2 is
function meaning(p_lookup_code in varchar2, p_lookup_type in varchar2, p_application_id in varchar2, p_userenv_lang in varchar2, p_code_if_null in varchar2) return varchar2 result_cache is
l_meaning varchar2(80);
begin
  for c in (
  select
  flv.meaning
  from
  fnd_lookup_values flv
  where
  flv.lookup_code=p_lookup_code and
  flv.lookup_type=p_lookup_type and
  flv.view_application_id=p_application_id and
  flv.language=p_userenv_lang and
  flv.security_group_id=0
  ) loop
    l_meaning:=c.meaning;
  end loop;
  return nvl(l_meaning,case when p_code_if_null='Y' then p_lookup_code end);
end meaning;
begin
  return meaning(p_lookup_code, p_lookup_type, p_application_id, userenv('lang'), p_code_if_null);
end meaning;


function description(p_lookup_code in varchar2, p_lookup_type in varchar2, p_application_id in varchar2) return varchar2 is
function description(p_lookup_code in varchar2, p_lookup_type in varchar2, p_application_id in varchar2, p_userenv_lang in varchar2) return varchar2 result_cache is
l_description varchar2(240);
begin
  for c in (
  select distinct
  min(flv.description) keep (dense_rank first order by decode(flv.source_lang,base_language,2,1)) over () description
  from
  fnd_lookup_values flv
  where
  flv.lookup_code=p_lookup_code and
  flv.lookup_type=p_lookup_type and
  flv.view_application_id=p_application_id and
  flv.language in (base_language,p_userenv_lang) and
  flv.source_lang in (base_language,p_userenv_lang) and
  flv.security_group_id=0
  ) loop
    l_description:=c.description;
  end loop;
  return l_description;
end description;
begin
  return description(p_lookup_code, p_lookup_type, p_application_id, userenv('lang'));
end description;


function lookup_code(p_meaning in varchar2, p_lookup_type in varchar2, p_application_id in varchar2, p_meaning_if_null in varchar2 default null) return varchar2 is
function lookup_code(p_meaning in varchar2, p_lookup_type in varchar2, p_application_id in varchar2, p_userenv_lang in varchar2, p_meaning_if_null in varchar2) return varchar2 result_cache is
l_lookup_code varchar2(80);
begin
  for c in (
  select
  flv.lookup_code
  from
  fnd_lookup_values flv
  where
  flv.meaning=p_meaning and
  flv.lookup_type=p_lookup_type and
  flv.view_application_id=p_application_id and
  flv.language=p_userenv_lang and
  flv.security_group_id=0
  ) loop
    l_lookup_code:=c.lookup_code;
  end loop;
  return nvl(l_lookup_code,case when p_meaning_if_null='Y' then p_meaning end);
end lookup_code;

begin
  return lookup_code(p_meaning, p_lookup_type, p_application_id, userenv('lang'), p_meaning_if_null);
end lookup_code;


function yes(p_lookup_code in varchar2) return varchar2 is
begin
  if p_lookup_code='Y' then
    return(meaning('Y','YES_NO',0));
  end if;
  return null;
end yes;


function regexp_escape(p_text in varchar2) return varchar2 is
begin
return
replace(
replace(
replace(
replace(
replace(
replace(
replace(
replace(
replace(
replace(
replace(
replace(
replace(
replace(
replace(p_text,
chr(0)),
'\','\\'),
'^','\^'),
'.','\.'),
'$','\$'),
'|','\|'),
'(','\('),
')','\)'),
'[','\['),
']','\]'),
'*','\*'),
'+','\+'),
'?','\?'),
'{','\{'),
'}','\}');
end regexp_escape;


function json_translate(p_text in varchar2) return varchar2 is
begin
  return replace(replace(replace(translate(p_text,'~'||chr(0)||chr(1)||chr(2)||chr(3)||chr(4)||chr(5)||chr(6)||chr(7)||chr(8)||chr(11)||chr(12)||chr(14)||chr(15)||chr(16)||chr(17)||chr(18)||chr(19)||chr(20)||chr(21)||chr(22)||chr(23)||chr(24)||chr(25)||chr(26)||chr(27)||chr(28)||chr(29)||chr(30)||chr(31)||chr(127),'~'),'/','~^'),'|','`^'),'\','@^');
end json_translate;


--the characters to escape are a byte each in every database character set, so the bytes utl_raw.translate removes count them (a character set whose multibyte
--characters can contain such a byte counts more, which only takes the full path), and as each short escape adds a byte, a smaller growth comes from chr(0) and the control characters
function json_escape(p_text in varchar2) return varchar2 is
l_count pls_integer;
l_result varchar2(32767);
l_character varchar2(1);
begin
  if p_text is null then
    return null;
  end if;
  l_count:=lengthb(p_text)-nvl(utl_raw.length(utl_raw.translate(utl_raw.cast_to_raw(p_text),c_json_escaped,c_json_kept)),0);
  if l_count=0 then
    return p_text;
  end if;
  l_result:=replace(replace(replace(replace(replace(replace(replace(p_text,'\','\\'),'"','\"'),chr(8),'\b'),chr(9),'\t'),chr(10),'\n'),chr(12),'\f'),chr(13),'\r');
  if lengthb(l_result)-lengthb(p_text)<l_count then
    l_result:=replace(l_result,chr(0));
    for i in 1..length(c_json_controls) loop
      l_character:=substr(c_json_controls,i,1);
      if instrb(l_result,l_character)>0 then
        l_result:=replace(l_result,l_character,'\u00'||to_char(ascii(l_character),'fm0X'));
      end if;
    end loop;
  end if;
  return l_result;
end json_escape;


function json_escape(p_clob in clob) return clob is
--a piece of 10000 characters fits a varchar2, and escaped too unless it holds many control characters, which take six bytes each
c_piece_size constant pls_integer:=10000;
l_result clob;
l_offset pls_integer:=1;
l_length pls_integer;
l_amount pls_integer;
l_piece varchar2(32767);
l_units pls_integer;
l_single_byte boolean;

--a piece of single byte characters has as many characters as bytes, so its escaped text needs no count
procedure append(p_text in varchar2) is
begin
  if p_text is not null then
    dbms_lob.writeappend(l_result,case when l_single_byte then lengthb(p_text) else length2(p_text) end,p_text);
  end if;
end append;

begin
  if p_clob is null then
    return null;
  end if;
  l_length:=dbms_lob.getlength(p_clob);
  if l_length=0 then
    return empty_clob();
  end if;
  dbms_lob.createtemporary(l_result,true);
  while l_offset<=l_length loop
    l_amount:=least(c_piece_size,l_length-l_offset+1);
    l_piece:=dbms_lob.substr(p_clob,l_amount,l_offset);
    l_units:=nvl(length2(l_piece),l_amount);
    l_single_byte:=lengthb(l_piece)=l_units;
    begin
      append(json_escape(l_piece));
    exception
      when value_error then
        append(json_escape(substr(l_piece,1,5000)));
        append(json_escape(substr(l_piece,5001)));
    end;
    l_offset:=l_offset+l_units; --clob positions count a supplementary character twice, and a piece is cut before one that does not fit completely
  end loop;
  return l_result;
end json_escape;


function contains(p_parameter_value in varchar2, p_column_value in varchar2) return varchar2 is
l_value varchar2(1);
begin
  if p_parameter_value like '%\%%' escape '\' then
    for c in (select regexp_substr(case when p_parameter_value like '<multiple_values>%' then substr(p_parameter_value,18) else p_parameter_value end,'[^;]+',1,level) value from dual connect by level<=regexp_count(p_parameter_value,'[^;]+')) loop
      if p_column_value like c.value then
        l_value:='Y';
      end if;
    end loop;
  else
    l_value:=case when regexp_like(case when p_parameter_value like '<multiple_values>%' then substr(p_parameter_value,18) else p_parameter_value end,'(^|;)\s*'||regexp_escape(p_column_value)||'\s*(;|$)') then 'Y' end;
  end if;
  return l_value;
end contains;


function init_cap(p_text in varchar2) return varchar2 is
begin
  return case when upper(p_text)=p_text and length(p_text)>3 and p_text=regexp_replace(upper(p_text),'[^[:alpha:]_#$0-9]') then initcap(p_text) else p_text end;
end init_cap;


function profile_option_value_sql(
p_application_id in number,
p_profile_option_id in number,
p_translated_only in varchar2 default null
) return varchar2 result_cache is
begin
  for c in (
  select
  case
  when w.visible_value_column_0<>w.value_column_0 then 'select x.profile_option_value, x.visible_option_value from ('||w.sql_text___||') x'
  when p_translated_only is null then 'select x.profile_option_value, x.profile_option_value visible_option_value from ('||w.sql_text__||') x'
  end sql_text
  from
  (
  select
  nvl2(v.visible_value_column_alias,
  regexp_replace(v.sql_text__,'\s'||xxen_util.regexp_escape(v.visible_value_column_alias)||'(\s|,)',' visible_option_value\1',1,1),
  regexp_replace(v.sql_text__,'(\s|,)'||xxen_util.regexp_escape(v.visible_value_column)||'(\s|,)','\1'||v.visible_value_column||' visible_option_value'||'\2',1,1)
  ) sql_text___,
  v.*
  from
  (
  select
  nvl2(u.value_column_alias,
  regexp_replace(u.sql_text_,'\s'||xxen_util.regexp_escape(u.value_column_alias)||'(\s|,)',' profile_option_value\1',1,1),
  regexp_replace(u.sql_text_,'(\s|,)'||xxen_util.regexp_escape(u.value_column)||'(\s|,)','\1'||u.value_column||' profile_option_value'||'\2',1,1)
  ) sql_text__,
  u.*
  from
  (
  select
  case when z.profile_option_name like '______\_TIMEZONE_ID' escape '\' then 'upgrade_tz_id' else nvl(regexp_substr(z.value_column,'(.+)\s+\w+',1,1,'n',1),z.value_column) end value_column_0,
  case when z.profile_option_name like '______\_TIMEZONE_ID' escape '\' then '''(GMT ''||rtrim(tz_offset(timezone_code),chr(0))||'') ''||name' else nvl(regexp_substr(z.visible_value_column,'(.+)\s+\w+',1,1,'n',1),z.visible_value_column) end visible_value_column_0,
  case when z.profile_option_name like '______\_TIMEZONE_ID' escape '\' then null else regexp_substr(z.value_column,'\w+\s+(.+)',1,1,'n',1) end value_column_alias,
  case when z.profile_option_name like '______\_TIMEZONE_ID' escape '\' then null else regexp_substr(z.visible_value_column,'\w+\s+(.+)',1,1,'n',1) end visible_value_column_alias,
  z.*
  from
  (
  select
  case when y.profile_option_name like '______\_TIMEZONE_ID' escape '\' then 'upgrade_tz_id' else regexp_substr(
  case
  when y.into_clause1 like '%profile_option%_value%' then y.column1
  when y.into_clause2 like '%profile_option%_value%' then y.column2
  when y.into_clause3 like '%profile_option%_value%' then y.column3
  when y.into_clause4 like '%profile_option%_value%' then y.column4
  end,'^\s*(.+?)\s*$',1,1,null,1) end value_column,
  case when y.profile_option_name like '______\_TIMEZONE_ID' escape '\' then '''(GMT ''||rtrim(tz_offset(timezone_code),chr(0))||'') ''||name' else regexp_substr(
  case
  when y.into_clause1 like '%visible_option_value%' then y.column1
  when y.into_clause2 like '%visible_option_value%' then y.column2
  when y.into_clause3 like '%visible_option_value%' then y.column3
  end,'^\s*(.+?)\s*$',1,1,null,1) end visible_value_column,
  y.*
  from
  (
  select
  regexp_count(x.column_clause,'[^,]*\(.*?\)[^,]*|[^,]+') column_clause_count,
  regexp_count(x.into_clause,'[^,]+') into_clause_count,
  lower(regexp_substr(x.into_clause,'[^,]+',1,1)) into_clause1,
  lower(regexp_substr(x.into_clause,'[^,]+',1,2)) into_clause2,
  lower(regexp_substr(x.into_clause,'[^,]+',1,3)) into_clause3,
  lower(regexp_substr(x.into_clause,'[^,]+',1,4)) into_clause4,
  regexp_substr(x.column_clause,'[^,]*\(.*?\)[^,]*|[^,]+',1,1) column1,
  regexp_substr(x.column_clause,'[^,]*\(.*?\)[^,]*|[^,]+',1,2) column2,
  regexp_substr(x.column_clause,'[^,]*\(.*?\)[^,]*|[^,]+',1,3) column3,
  regexp_substr(x.column_clause,'[^,]*\(.*?\)[^,]*|[^,]+',1,4) column4,
  x.*
  from
  (
  select
  regexp_substr(fpo.sql_text,'select\s+(distinct\s+)?(.+)\s+into\s+',1,1,'in',2) column_clause,
  regexp_substr(fpo.sql_text,'into\s{1}(.+?)\s+from\s+',1,1,'in',1) into_clause,
  regexp_replace(fpo.sql_text,'\s+into\s+.+?\s+from\s+',' from ',1,1,'in') sql_text_,
  fpo.*
  from
  (
  select
  regexp_replace(regexp_replace(regexp_replace(replace(trim(trim('"' from regexp_substr(regexp_replace(fpo.sql_validation,'\\"[^\]*\\"'),'"[^"]+"'))),'\''',''''),'\s*\|\|\s*','||'),
  ':\$PROFILES\$\.(USER_ID|ORG_ID|RESP_APPL_ID|RESP_ID|PER_BUSINESS_GROUP_ID|PER_SECURITY_PROFILE_ID)(:null)?','fnd_global.\1',1,0,'i'),':\$PROFILES\$\.(\w+)(:null)?','fnd_profile.value(''\1'')',1,0,'i') sql_text,
  fpo.sql_validation,
  fpo.profile_option_name
  from
  fnd_profile_options fpo
  where
  fpo.application_id=p_application_id and
  fpo.profile_option_id=p_profile_option_id and
  fpo.sql_validation is not null
  ) fpo
  ) x
  ) y
  ) z
  ) u
  ) v
  ) w
  where
  w.value_column_0 is not null and
  not regexp_like(w.sql_text_,':(visible|profile)_option_value','i') --format checks of an entered value, not a list
  ) loop
    return c.sql_text;
  end loop;
  return null;
end profile_option_value_sql;


function display_profile_option_value(
p_application_id in number,
p_profile_option_id in number,
p_profile_option_value in varchar2
) return varchar2 is
l_sql_text varchar2(4000):=profile_option_value_sql(p_application_id,p_profile_option_id,'Y');
l_display_option_value varchar2(4000);
begin
  if l_sql_text is not null then
    execute immediate 'select x.visible_option_value from ('||l_sql_text||') x where x.profile_option_value=:profile_option_value' into l_display_option_value using p_profile_option_value;
  end if;
  return nvl(l_display_option_value,p_profile_option_value);
exception
  when others then
    return p_profile_option_value;
end display_profile_option_value;


function profile_option_value_lov(
p_application_id in number,
p_profile_option_id in number,
p_lov_delimter in varchar2 default '~'
) return fnd_table_of_varchar2_4000 pipelined is
l_sql_text varchar2(4000):=profile_option_value_sql(p_application_id,p_profile_option_id);
l_cursor sys_refcursor;
l_profile_option_value varchar2(4000);
l_visible_option_value varchar2(4000);
begin
  if l_sql_text is not null then
    open l_cursor for 'select distinct x.profile_option_value, x.visible_option_value from ('||l_sql_text||') x where x.profile_option_value is not null order by x.visible_option_value';
    loop
      fetch l_cursor into l_profile_option_value, l_visible_option_value;
      exit when l_cursor%notfound;
      pipe row(substrb(l_profile_option_value||p_lov_delimter||nvl(l_visible_option_value,l_profile_option_value),1,4000));
    end loop;
    close l_cursor;
  end if;
  return;
exception
  when others then --a validation that does not execute outside the profile form's context offers no list
    if l_cursor%isopen then
      close l_cursor;
    end if;
    return;
end profile_option_value_lov;


procedure value_set_lov_sql(
p_flex_value_set_id in number,
p_enabled_only in varchar2 default null,
p_flex_value_as_value in varchar2 default null,
p_business_group_id in number default null,
p_organization_id in number default null,
p_org_information_id in number default null,
x_sql_text out varchar2
) is
l_sql_text varchar2(32767);
l_additional_where_clause varchar2(32767);
begin
  for c in (
  select /*+ result_cache*/
  ffvs.flex_value_set_name,
  ffvs.validation_type,
  ffvt.value_column_name,
  ffvt.meaning_column_name,
  ffvt.id_column_name,
  ffvt.application_table_name,
  ffvt.additional_where_clause,
  ffvs.parent_flex_value_set_id
  from
  fnd_flex_value_sets ffvs,
  fnd_flex_validation_tables ffvt
  where
  ffvs.flex_value_set_id = p_flex_value_set_id and
  decode(ffvs.validation_type,'F',ffvs.flex_value_set_id)=ffvt.flex_value_set_id(+)
  ) loop
    if c.validation_type in ('D','I','X','Y') then
      --key flexfields store and enter the flex value itself, descriptive flexfields the translated meaning
      l_sql_text:='select ffvv.flex_value id,'||case when p_flex_value_as_value='Y' then 'ffvv.flex_value' else 'ffvv.flex_value_meaning' end||' value,ffvv.description description from fnd_flex_values_vl ffvv where ffvv.flex_value_set_id= :p_flex_value_set_id';
      if c.validation_type in ('D','Y') and c.parent_flex_value_set_id is not null then
        if p_flex_value_as_value='Y' then
          --a key flexfield segment holds the parent flex value itself, and a dependent value can be assigned to a parent range
          l_sql_text:=l_sql_text||' and (:p_parent_flex_value_low is null or :p_parent_flex_value_low between ffvv.parent_flex_value_low and nvl(ffvv.parent_flex_value_high,ffvv.parent_flex_value_low))';
        else
          l_sql_text:=l_sql_text||' and ffvv.parent_flex_value_low = (select ffvv2.flex_value from fnd_flex_values_vl ffvv2 where ffvv2.flex_value_set_id = :p_parent_flex_value_set_id and ffvv2.flex_value_meaning = :p_parent_flex_value_low)';
        end if;
      end if ;
      if p_enabled_only = 'Y' then
        l_sql_text:=l_sql_text||' and ffvv.enabled_flag = ''Y'' and trunc(sysdate) between nvl(ffvv.start_date_active,trunc(sysdate)) and nvl(ffvv.end_date_active,trunc(sysdate))';
      end if;
    elsif c.validation_type='F' and c.application_table_name is not null then
      if c.flex_value_set_name='PER_BUDGET_MEASUREMENT_TYPE' then
        l_additional_where_clause:='where lookup_type=''BUDGET_MEASUREMENT_TYPE''';
      else
        l_additional_where_clause:=ltrim(rtrim(c.additional_where_clause,' '||chr(9)||chr(10)||chr(13)),' '||chr(9)||chr(10)||chr(13));
      end if;
      if p_business_group_id is not null then
        l_additional_where_clause:=regexp_replace(l_additional_where_clause,':\$PROFILES\$\.per_business_group_id(:null)*',':p_business_group_id',1,0,'i');
      end if;
      if p_organization_id is not null then
        l_additional_where_clause:=regexp_replace(l_additional_where_clause,':\$PROFILES\$\.per_organization_id(:null)*',':p_organization_id',1,0,'i');
      end if;
      if p_org_information_id is not null then
        l_additional_where_clause:=regexp_replace(l_additional_where_clause,':\$PROFILES\$\.per_org_information_id(:null)*',':p_org_information_id',1,0,'i');
      end if;
      if upper(l_additional_where_clause) like '%:$PROFILES$.%' then
        l_additional_where_clause:=regexp_replace(l_additional_where_clause,':\$PROFILES\$\.(PER_BUSINESS_GROUP_ID|USER_ID|ORG_ID|RESP_APPL_ID|RESP_ID|PER_SECURITY_PROFILE_ID)(:null)?','fnd_global.\1',1,0,'i');
        l_additional_where_clause:=regexp_replace(l_additional_where_clause,':\$PROFILES\$\.(\w+)(:null)?','fnd_profile.value(''\1'')',1,0,'i');
      end if;
      if lower(l_additional_where_clause) not like 'where%' and lower(l_additional_where_clause) not like 'order by%' then
        l_additional_where_clause:='where '||l_additional_where_clause;
      end if;
      l_sql_text:='select '||nvl(c.id_column_name,c.value_column_name)|| ' id, '||c.value_column_name||' value, '||case when c.meaning_column_name is not null then c.meaning_column_name else 'null' end||' description from '||c.application_table_name||' '||l_additional_where_clause;
    end if;
  end loop;
  x_sql_text:=l_sql_text;
exception
  when others then
    fnd_log.string(log_level=>fnd_log.level_unexpected,module=>'apps.xxen_util.value_set_lov_sql',message=>'Unexpected Error: '||sqlerrm);
end value_set_lov_sql;


function unresolved_flex_tokens(p_sql_text in varchar2) return boolean is
begin
  --forms style :block.field binds or leftover $FLEX$./$PROFILES$. tokens, e.g. colon-less ones some value sets use, cannot be bound, so callers fall back instead of raising ORA-00911 at parse
  return regexp_like(p_sql_text,'(:\w+\.\w+)|\$(FLEX|PROFILES)\$\.','i');
end unresolved_flex_tokens;


procedure dff_lov_sql(
p_application_id in number,
p_descriptive_flexfield_name in varchar2,
p_context_code in varchar2,
p_flex_value_set_id in number,
p_enabled_only in varchar2 default null,
p_business_group_id in number default null,
p_organization_id in number default null,
p_org_information_id in number default null,
x_sql_text out varchar2,
x_dff_bind_tbl out g_dff_bind_tbl_type
) is
l_sql_text varchar2(32767);
begin
  value_set_lov_sql(
  p_flex_value_set_id=>p_flex_value_set_id,
  p_enabled_only=>p_enabled_only,
  p_business_group_id=>p_business_group_id,
  p_organization_id=>p_organization_id,
  p_org_information_id=>p_org_information_id,
  x_sql_text=>l_sql_text
  );

  if upper(l_sql_text) like '%:$FLEX$.%' then
    --fill dynamic FLEX bind table
    select
    y.flex,
    y.bind,
    z.application_column_name,
    z.id_column_type
    bulk collect into x_dff_bind_tbl
    from
    (
    select
    decode(instr(x.flex,':',9,1),0,substr(x.flex,9),substr(x.flex,9,instr(x.flex,':',9,1)-9)) bind,
    x.*
    from
    (
    select distinct
    dbms_lob.substr(regexp_substr(l_sql_text,':\$FLEX\$\.\w+(:null)*',1,level,'i')) flex
    from dual connect by level<=regexp_count(l_sql_text,':\$FLEX\$\.\w+(:null)*',1,'i')
    ) x
    ) y,
    (
    select
    fdfcu.end_user_column_name,
    ffvs.flex_value_set_name,
    fdfcu.application_column_name,
    nvl(nvl2(ffvt.id_column_name,ffvt.id_column_type,ffvs.format_type),'C') id_column_type
    from
    fnd_descr_flex_column_usages fdfcu,
    fnd_flex_value_sets ffvs,
    fnd_flex_validation_tables ffvt
    where
    fdfcu.application_id=p_application_id and
    fdfcu.descriptive_flexfield_name=p_descriptive_flexfield_name and
    fdfcu.descriptive_flex_context_code in ('Global Data Elements',p_context_code) and
    fdfcu.enabled_flag = 'Y' and
    fdfcu.flex_value_set_id=ffvs.flex_value_set_id(+) and
    fdfcu.flex_value_set_id=ffvt.flex_value_set_id(+)
    ) z
    where
    y.bind=z.flex_value_set_name or y.bind=z.end_user_column_name
    order by
    length(y.bind) desc,
    y.bind;

    --replace :$FLEX$. with bind string
    for i in x_dff_bind_tbl.first..x_dff_bind_tbl.last loop
      l_sql_text:=replace(l_sql_text,x_dff_bind_tbl(i).flex,':'||substrb(x_dff_bind_tbl(i).bind,1,30));
    end loop;
  end if;
  if not unresolved_flex_tokens(l_sql_text) then
    x_sql_text:=l_sql_text;
  end if;
exception
  when others then
    fnd_log.string(log_level=>fnd_log.level_unexpected,module=>'apps.xxen_util.dff_lov_sql',message=>'Unexpected Error: '||sqlerrm);
end dff_lov_sql;


procedure kff_lov_sql(
p_application_id in number,
p_id_flex_code in varchar2,
p_id_flex_num in number,
p_flex_value_set_id in number,
p_enabled_only in varchar2 default null,
x_sql_text out varchar2,
x_kff_bind_tbl out g_dff_bind_tbl_type
) is
l_sql_text varchar2(32767);
begin
  value_set_lov_sql(
  p_flex_value_set_id=>p_flex_value_set_id,
  p_enabled_only=>p_enabled_only,
  p_flex_value_as_value=>'Y',
  x_sql_text=>l_sql_text
  );

  if upper(l_sql_text) like '%:$FLEX$.%' then
    --fill dynamic FLEX bind table from the sibling segments of the same key flexfield structure
    select
    y.flex,
    y.bind,
    z.application_column_name,
    z.id_column_type
    bulk collect into x_kff_bind_tbl
    from
    (
    select
    decode(instr(x.flex,':',9,1),0,substr(x.flex,9),substr(x.flex,9,instr(x.flex,':',9,1)-9)) bind,
    x.*
    from
    (
    select distinct
    dbms_lob.substr(regexp_substr(l_sql_text,':\$FLEX\$\.\w+(:null)*',1,level,'i')) flex
    from dual connect by level<=regexp_count(l_sql_text,':\$FLEX\$\.\w+(:null)*',1,'i')
    ) x
    ) y,
    (
    select
    fifs.segment_name,
    ffvs.flex_value_set_name,
    fifs.application_column_name,
    nvl(nvl2(ffvt.id_column_name,ffvt.id_column_type,ffvs.format_type),'C') id_column_type
    from
    fnd_id_flex_segments fifs,
    fnd_flex_value_sets ffvs,
    fnd_flex_validation_tables ffvt
    where
    fifs.application_id=p_application_id and
    fifs.id_flex_code=p_id_flex_code and
    fifs.id_flex_num=p_id_flex_num and
    fifs.enabled_flag='Y' and
    fifs.flex_value_set_id=ffvs.flex_value_set_id(+) and
    fifs.flex_value_set_id=ffvt.flex_value_set_id(+)
    ) z
    where
    y.bind=z.flex_value_set_name or y.bind=z.segment_name
    order by
    length(y.bind) desc,
    y.bind;

    --replace :$FLEX$. with bind string
    if x_kff_bind_tbl.count>0 then
      for i in x_kff_bind_tbl.first..x_kff_bind_tbl.last loop
        l_sql_text:=replace(l_sql_text,x_kff_bind_tbl(i).flex,':'||substrb(x_kff_bind_tbl(i).bind,1,30));
      end loop;
    end if;
  end if;
  if not unresolved_flex_tokens(l_sql_text) then
    x_sql_text:=l_sql_text;
  end if;
exception
  when others then
    fnd_log.string(log_level=>fnd_log.level_unexpected,module=>'apps.xxen_util.kff_lov_sql',message=>'Unexpected Error: '||sqlerrm);
end kff_lov_sql;


function value_set_value_to_id(p_flex_value_set_id in number, p_value in varchar2) return varchar2 is
l_sql_text varchar2(32767);
l_cursor pls_integer;
l_row_count pls_integer;
l_id_value varchar2(4000):=p_value;
begin
  --a table validated value set holding an id column displays a different value, so a sibling bind has to carry the stored id
  if p_value is null then
    return null;
  end if;
  value_set_lov_sql(p_flex_value_set_id=>p_flex_value_set_id,p_flex_value_as_value=>'Y',x_sql_text=>l_sql_text);
  if l_sql_text is not null and not unresolved_flex_tokens(l_sql_text) then
    l_sql_text:='select x.id from ('||l_sql_text||') x where x.value=:p_value';
    l_cursor:=dbms_sql.open_cursor;
    dbms_sql.parse(l_cursor,l_sql_text,dbms_sql.native);
    dbms_sql.bind_variable(l_cursor,':p_value',p_value);
    if l_sql_text like '%:p_flex_value_set_id%' then
      dbms_sql.bind_variable(l_cursor,':p_flex_value_set_id',p_flex_value_set_id);
    end if;
    dbms_sql.define_column(l_cursor,1,l_id_value,4000);
    l_row_count:=dbms_sql.execute(l_cursor);
    if dbms_sql.fetch_rows(l_cursor)>0 then
      dbms_sql.column_value(l_cursor,1,l_id_value);
    end if;
    dbms_sql.close_cursor(l_cursor);
  end if;
  return l_id_value;
exception
  when others then
    if dbms_sql.is_open(l_cursor) then
      dbms_sql.close_cursor(l_cursor);
    end if;
    fnd_log.string(log_level=>fnd_log.level_unexpected,module=>'apps.xxen_util.value_set_value_to_id',message=>'Unexpected Error: '||sqlerrm);
    return p_value;
end value_set_value_to_id;


function display_flexfield_context(
p_application_id in number,
p_descriptive_flexfield_name in varchar2,
p_context_code in varchar2
) return varchar2 is
l_context_name fnd_descr_flex_contexts_vl.descriptive_flex_context_name%type;
begin
 for c in (
 select  /*+ result_cache*/
 fdfcv.descriptive_flex_context_name
 from
 fnd_descriptive_flexs_vl     fdfv,
 fnd_descr_flex_contexts_vl   fdfcv
 where
 fdfv.application_id = fdfcv.application_id and
 fdfv.descriptive_flexfield_name = fdfcv.descriptive_flexfield_name and
 fdfv.application_id = p_application_id and
 fdfv.descriptive_flexfield_name = p_descriptive_flexfield_name and
 fdfcv.descriptive_flex_context_code = p_context_code
 ) loop
   return(c.descriptive_flex_context_name);
 end loop;
 return(p_context_code);
end display_flexfield_context;


function display_flexfield_value(
p_application_id in number,
p_descriptive_flexfield_name in varchar2,
p_context_code in varchar2,
p_column_name in varchar2,
p_rowid in rowid default null,
p_value in varchar2 default chr(0),
p_business_group_id in number default null,
p_organization_id in number default null,
p_org_information_id in number default null,
p_display_mode in varchar2 default null
) return varchar2 is
l_table_name varchar2(30);
l_flexfield_value varchar2(4000);
l_sql_text varchar2(32767);
l_cursor pls_integer;
l_row_count pls_integer;
l_bind_value varchar2(4000);
l_display_value varchar2(4000);
l_flex g_dff_bind_tbl_type;
l_prev_bind_name varchar2(100):='-99';
l_prev_bind_value varchar2(4000);
l_icx_date_format varchar2(20);
function application_table_name(p_application_id in varchar2, p_descriptive_flexfield_name in varchar2) return varchar2 result_cache is
begin
  for c in (
  select
  fdf.application_table_name
  from
  fnd_descriptive_flexs fdf
  where
  fdf.application_id=p_application_id and
  fdf.descriptive_flexfield_name=p_descriptive_flexfield_name
  ) loop
    return c.application_table_name;
  end loop;
end application_table_name;
begin
  if p_application_id is null or p_descriptive_flexfield_name is null or p_column_name is null then
    return p_value;
  end if;
  l_icx_date_format:=coalesce(fnd_profile.value('XXEN_REPORT_XLSX_DATE_FORMAT'),fnd_profile.value('ICX_DATE_FORMAT_MASK'),'DD-MON-RRRR');
  l_icx_date_format:=replace(replace(l_icx_date_format,'RRRR',case when fnd_profile.value('XXEN_REPORT_XLSX_USE_LONG_DATE_FORMAT')='Y' then 'yyyy' else 'yy' end),'MON','Mon');

  l_table_name:=application_table_name(p_application_id, p_descriptive_flexfield_name);
  if p_value=fnd_api.g_miss_char then
    execute immediate 'select x.'||p_column_name||' from '||l_table_name||' x where x.rowid=:p_rowid' into l_flexfield_value using p_rowid;
  else
    l_flexfield_value:=p_value;
  end if;
  if l_flexfield_value is not null then
    l_display_value:=l_flexfield_value;
    for c in (
    select /*+ result_cache*/
    fdfcu.flex_value_set_id,
    ffvs.parent_flex_value_set_id,
    (
    select
    fdfcu2.application_column_name
    from
    fnd_descr_flex_column_usages fdfcu2
    where
    fdfcu.application_id=fdfcu2.application_id and
    fdfcu.descriptive_flexfield_name=fdfcu2.descriptive_flexfield_name and
    fdfcu.descriptive_flex_context_code=fdfcu2.descriptive_flex_context_code and
    ffvs.parent_flex_value_set_id=fdfcu2.flex_value_set_id and
    fdfcu2.enabled_flag='Y'
    ) parent_column_name,
    ffvs.validation_type,
    ffvs.format_type,
    nvl2(ffvt.id_column_name,ffvt.id_column_type,ffvs.format_type) id_column_type
    from
    fnd_descr_flex_column_usages fdfcu,
    fnd_flex_value_sets ffvs,
    fnd_flex_validation_tables ffvt
    where
    fdfcu.application_id=p_application_id and
    fdfcu.descriptive_flexfield_name=p_descriptive_flexfield_name and
    fdfcu.application_id=p_application_id and
    fdfcu.descriptive_flexfield_name=p_descriptive_flexfield_name and
    fdfcu.descriptive_flex_context_code in ('Global Data Elements',p_context_code) and
    fdfcu.application_column_name=p_column_name and
    fdfcu.flex_value_set_id=ffvs.flex_value_set_id and
    fdfcu.flex_value_set_id=ffvt.flex_value_set_id (+)
    ) loop
      dff_lov_sql(
      p_application_id=>p_application_id,
      p_descriptive_flexfield_name=>p_descriptive_flexfield_name,
      p_context_code=>p_context_code,
      p_flex_value_set_id=>c.flex_value_set_id,
      p_business_group_id=>p_business_group_id,
      p_organization_id=>p_organization_id,
      p_org_information_id=>p_org_information_id,
      x_sql_text=>l_sql_text,
      x_dff_bind_tbl=>l_flex
      );
      if l_sql_text is not null then
        l_sql_text:='select '||
        case when p_display_mode='D' then 'x.description'
        else case when c.validation_type = 'F' and c.format_type = 'X' then 'fnd_date.date_to_displaydate(x.value)' when c.validation_type = 'F' and c.format_type = 'Y' then 'fnd_date.date_to_displayDT(x.value)' else 'x.value' end||
        case when p_display_mode='C' then '||nvl2(x.description,'': ''||x.description,null)' end end||' display_value from ('||l_sql_text||') x where x.id='||
        case
        when c.id_column_type = 'D' then 'fnd_date.displaydate_to_date(:p_flexfield_value)'
        when c.id_column_type in ('X','Y') then 'fnd_date.canonical_to_date(:p_flexfield_value)'
        else ':p_flexfield_value'
        end;

       --parse
        l_cursor:=dbms_sql.open_cursor;
        dbms_sql.parse(l_cursor, l_sql_text, dbms_sql.native);

        --bind
        dbms_sql.bind_variable(l_cursor,':p_flexfield_value',l_flexfield_value);

        if l_sql_text like '%:p_flex_value_set_id%' then
          dbms_sql.bind_variable(l_cursor,':p_flex_value_set_id',c.flex_value_set_id);
        end if;
        if l_sql_text like '%:p_parent_flex_value_set_id%' then
          dbms_sql.bind_variable(l_cursor,':p_parent_flex_value_set_id',c.parent_flex_value_set_id);
        end if;
        if l_sql_text like '%:p_parent_flex_value_low%' then
          execute immediate 'select x.'||c.parent_column_name||' from '||l_table_name||' x where x.rowid=:p_rowid' into l_bind_value using p_rowid;
          dbms_sql.bind_variable(l_cursor,':p_parent_flex_value_low',l_bind_value);
        end if;
        if l_sql_text like '%:p_business_group_id%' then
          dbms_sql.bind_variable(l_cursor,':p_business_group_id',p_business_group_id);
        end if;
        if l_sql_text like '%:p_organization_id%' then
          dbms_sql.bind_variable(l_cursor,':p_organization_id',p_organization_id);
        end if;
        if l_sql_text like '%:p_org_information_id%' then
          dbms_sql.bind_variable(l_cursor,':p_org_information_id',p_org_information_id);
        end if;
        if l_flex.first is not null then
          for i in l_flex.first..l_flex.last loop
            if p_rowid is not null then
              execute immediate 'select x.'||l_flex(i).column_name||' from '||l_table_name||' x where x.rowid=:p_rowid' into l_bind_value using p_rowid;
            end if;
            if l_flex(i).bind<>l_prev_bind_name or l_bind_value is not null then
              dbms_sql.bind_variable(l_cursor,':'||substrb(l_flex(i).bind,1,30),l_bind_value);
              l_prev_bind_name:=l_flex(i).bind;
              l_prev_bind_value:=l_bind_value;
            end if;
          end loop;
        end if;

        --define_column
        dbms_sql.define_column(l_cursor, 1, l_display_value, 4000);

        --execute and fetch
        l_row_count:=dbms_sql.execute(l_cursor);
        if dbms_sql.fetch_rows(l_cursor)>0 then
          dbms_sql.column_value(l_cursor, 1, l_display_value);
        end if;
        dbms_sql.close_cursor(l_cursor);
      else
        if c.id_column_type = 'D' then
          l_display_value:=to_char(fnd_date.displaydate_to_date(l_display_value),l_icx_date_format);
        elsif c.id_column_type = 'X' then
          l_display_value:=to_char(fnd_date.canonical_to_date(l_display_value),l_icx_date_format);
        elsif c.id_column_type = 'Y' then
          l_display_value:=to_char(fnd_date.canonical_to_date(l_display_value),l_icx_date_format || ' HH24:MI:SS');
        end if;
      end if; --l_sql_text is not null then
    end loop;
  end if; --l_flexfield_value is not null
  return l_display_value;
exception
  when others then
    if dbms_sql.is_open(l_cursor) then
      dbms_sql.close_cursor(l_cursor);
    end if;
    return l_display_value;
end display_flexfield_value;


function dff_attribute_value_to_id(
p_application_id in number,
p_descriptive_flexfield_name in varchar2,
p_context_code in varchar2,
p_column_name in varchar2,
p_attribute1 in varchar2 default null,
p_attribute2 in varchar2 default null,
p_attribute3 in varchar2 default null,
p_attribute4 in varchar2 default null,
p_attribute5 in varchar2 default null,
p_attribute6 in varchar2 default null,
p_attribute7 in varchar2 default null,
p_attribute8 in varchar2 default null,
p_attribute9 in varchar2 default null,
p_attribute10 in varchar2 default null,
p_attribute11 in varchar2 default null,
p_attribute12 in varchar2 default null,
p_attribute13 in varchar2 default null,
p_attribute14 in varchar2 default null,
p_attribute15 in varchar2 default null,
p_attribute16 in varchar2 default null,
p_attribute17 in varchar2 default null,
p_attribute18 in varchar2 default null,
p_attribute19 in varchar2 default null,
p_attribute20 in varchar2 default null,
p_attribute21 in varchar2 default null,
p_attribute22 in varchar2 default null,
p_attribute23 in varchar2 default null,
p_attribute24 in varchar2 default null,
p_attribute25 in varchar2 default null,
p_attribute26 in varchar2 default null,
p_attribute27 in varchar2 default null,
p_attribute28 in varchar2 default null,
p_attribute29 in varchar2 default null,
p_attribute30 in varchar2 default null,
p_recursion_path in varchar2 default null
) return varchar2 is
l_module varchar2(80):='apps.xxen_util.dff_attribute_value_to_id';
l_sql_text                 varchar2(32767);
l_cursor                   pls_integer;
l_row_count                pls_integer;
l_bind_value               varchar2(4000);
l_display_value            varchar2(4000);
l_id_value                 varchar2(4000);
l_flex g_dff_bind_tbl_type;
l_prev_bind_name varchar2(100):='-99';
l_prev_bind_value varchar2(4000);

function get_bind_attribute_val(p_get_column_name in varchar2) return varchar2 is
l_recursion_path varchar2(4000);
l_attribute_id_value varchar2(4000);
begin
  if instr(p_recursion_path,':'||p_get_column_name||':',1,1)>0 then
    -- recursive loop -- we've already called this api for column name in this recursive check
    return null;
  end if;
  if regexp_replace(p_get_column_name,'\d+$')<>regexp_replace(p_column_name,'\d+$') then
    --a segment of another column family, e.g. segment4 next to attribute4, has no value in the attribute slots
    return null;
  end if;
  l_recursion_path:=nvl(l_recursion_path,':')||p_column_name||':';
  l_attribute_id_value:=
  dff_attribute_value_to_id(
  p_application_id,
  p_descriptive_flexfield_name,
  p_context_code,
  p_get_column_name,
  p_attribute1,
  p_attribute2,
  p_attribute3,
  p_attribute4,
  p_attribute5,
  p_attribute6,
  p_attribute7,
  p_attribute8,
  p_attribute9,
  p_attribute10,
  p_attribute11,
  p_attribute12,
  p_attribute13,
  p_attribute14,
  p_attribute15,
  p_attribute16,
  p_attribute17,
  p_attribute18,
  p_attribute19,
  p_attribute20,
  p_attribute21,
  p_attribute22,
  p_attribute23,
  p_attribute24,
  p_attribute25,
  p_attribute26,
  p_attribute27,
  p_attribute28,
  p_attribute29,
  p_attribute30,
  l_recursion_path
  );
  return l_attribute_id_value;
end get_bind_attribute_val;

begin
  fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'+ dff_attribute_value_to_id');
  l_display_value:=
  case to_number(regexp_substr(p_column_name,'\d+$'))
  when 1 then p_attribute1
  when 2 then p_attribute2
  when 3 then p_attribute3
  when 4 then p_attribute4
  when 5 then p_attribute5
  when 6 then p_attribute6
  when 7 then p_attribute7
  when 8 then p_attribute8
  when 9 then p_attribute9
  when 10 then p_attribute10
  when 11 then p_attribute11
  when 12 then p_attribute12
  when 13 then p_attribute13
  when 14 then p_attribute14
  when 15 then p_attribute15
  when 16 then p_attribute16
  when 17 then p_attribute17
  when 18 then p_attribute18
  when 19 then p_attribute19
  when 20 then p_attribute20
  when 21 then p_attribute21
  when 22 then p_attribute22
  when 23 then p_attribute23
  when 24 then p_attribute24
  when 25 then p_attribute25
  when 26 then p_attribute26
  when 27 then p_attribute27
  when 28 then p_attribute28
  when 29 then p_attribute29
  when 30 then p_attribute30
  end;
  l_id_value:=l_display_value;
  fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'l_display_value='||l_display_value);

  if p_application_id is null or p_descriptive_flexfield_name is null or p_column_name is null then
    fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'- dff_attribute_value_to_id: null dff details passed');
    return l_id_value;
  end if;

  if l_display_value is not null then
    for c in (
    select /*+ result_cache*/
    fdfcu.flex_value_set_id,
    ffvs.parent_flex_value_set_id,
    (
    select
    fdfcu2.application_column_name
    from
    fnd_descr_flex_column_usages fdfcu2
    where
    fdfcu.application_id=fdfcu2.application_id and
    fdfcu.descriptive_flexfield_name=fdfcu2.descriptive_flexfield_name and
    fdfcu.descriptive_flex_context_code=fdfcu2.descriptive_flex_context_code and
    ffvs.parent_flex_value_set_id=fdfcu2.flex_value_set_id and
    fdfcu2.enabled_flag='Y'
    ) parent_column_name,
    ffvs.validation_type,
    ffvs.format_type,
    nvl2(ffvt.id_column_name,ffvt.id_column_type,ffvs.format_type) id_column_type
    from
    fnd_descr_flex_column_usages fdfcu,
    fnd_flex_value_sets ffvs,
    fnd_flex_validation_tables ffvt
    where
    fdfcu.application_id=p_application_id and
    fdfcu.descriptive_flexfield_name=p_descriptive_flexfield_name and
    fdfcu.descriptive_flex_context_code in ('Global Data Elements',p_context_code) and
    fdfcu.application_column_name=p_column_name and
    fdfcu.enabled_flag='Y' and
    fdfcu.flex_value_set_id=ffvs.flex_value_set_id and
    fdfcu.flex_value_set_id=ffvt.flex_value_set_id (+)
    ) loop
      fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'flex_value_set_id='||c.flex_value_set_id);
      dff_lov_sql(
      p_application_id=>p_application_id,
      p_descriptive_flexfield_name=>p_descriptive_flexfield_name,
      p_context_code=>p_context_code,
      p_flex_value_set_id=>c.flex_value_set_id,
      x_sql_text=>l_sql_text,
      x_dff_bind_tbl=>l_flex
      );
      if l_sql_text is not null then
        l_sql_text:='select x.id from ('||l_sql_text||') x where '||
        'x.value=' ||
        case
        when c.format_type = 'D' then 'fnd_date.displaydate_to_date(:p_flexfield_value)'
        when c.format_type = 'X' then 'fnd_date.displaydate_to_date(:p_flexfield_value)'
        when c.format_type = 'Y' then 'fnd_date.displayDT_to_date(:p_flexfield_value)'
        else ':p_flexfield_value'
        end;
        fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'l_sql_text='||l_sql_text);

        --parse
        l_cursor:=dbms_sql.open_cursor;
        dbms_sql.parse(l_cursor, l_sql_text, dbms_sql.native);

        --bind
        dbms_sql.bind_variable(l_cursor,':p_flexfield_value',l_display_value);

        if l_sql_text like '%:p_flex_value_set_id%' then
          dbms_sql.bind_variable(l_cursor,':p_flex_value_set_id',c.flex_value_set_id);
        end if;
        if l_sql_text like '%:p_parent_flex_value_set_id%' then
          dbms_sql.bind_variable(l_cursor,':p_parent_flex_value_set_id',c.parent_flex_value_set_id);
        end if;
        if l_sql_text like '%:p_parent_flex_value_low%' then
          l_bind_value:=get_bind_attribute_val(c.parent_column_name);
          dbms_sql.bind_variable(l_cursor,':p_parent_flex_value_low',l_bind_value);
        end if;
        if l_flex.first is not null then
          for i in l_flex.first..l_flex.last loop
            l_bind_value:=get_bind_attribute_val(l_flex(i).column_name);
            if l_flex(i).data_type = 'X'
            then l_bind_value:=fnd_date.date_to_canonical(fnd_date.displaydate_to_date(l_bind_value));
            elsif l_flex(i).data_type = 'Y'
            then l_bind_value:=fnd_date.date_to_canonical(fnd_date.displaydt_to_date(l_bind_value));
            end if;
            fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'bind='||l_flex(i).bind||' value='||l_bind_value);
            if l_flex(i).bind<>l_prev_bind_name or l_bind_value is not null then
              dbms_sql.bind_variable(l_cursor,':'||substrb(l_flex(i).bind,1,30),l_bind_value);
              l_prev_bind_name:=l_flex(i).bind;
              l_prev_bind_value:=l_bind_value;
            end if;
          end loop;
        end if;

        --define_column
        dbms_sql.define_column(l_cursor, 1, l_id_value, 4000);

        --execute and fetch
        l_row_count:=dbms_sql.execute(l_cursor);
        if dbms_sql.fetch_rows(l_cursor)>0 then
          dbms_sql.column_value(l_cursor, 1, l_id_value);
          if c.format_type in ('X','Y') then
            l_id_value:=fnd_date.date_to_canonical(l_id_value);
          end if;
        end if;
        dbms_sql.close_cursor(l_cursor);
      end if; -- l_sql_text is not null
    end loop;
  end if; -- l_display_value is not null
  fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'- dff_attribute_value_to_id');
  return l_id_value;
exception
  when others then
    if dbms_sql.is_open(l_cursor) then
      dbms_sql.close_cursor(l_cursor);
    end if;
    fnd_log.string(log_level=>fnd_log.level_unexpected,module=>l_module,message=>'Unexpected Error: '||sqlerrm);
    raise;
end dff_attribute_value_to_id;


function dff_attribute_lov(
p_application_id in number,
p_descriptive_flexfield_name in varchar2,
p_context_name in varchar2,
p_column_name in varchar2,
p_lov_delimter in varchar2,
p_attribute1 in varchar2,
p_attribute2 in varchar2,
p_attribute3 in varchar2,
p_attribute4 in varchar2,
p_attribute5 in varchar2,
p_attribute6 in varchar2,
p_attribute7 in varchar2,
p_attribute8 in varchar2,
p_attribute9 in varchar2,
p_attribute10 in varchar2,
p_attribute11 in varchar2,
p_attribute12 in varchar2,
p_attribute13 in varchar2,
p_attribute14 in varchar2,
p_attribute15 in varchar2,
p_attribute16 in varchar2,
p_attribute17 in varchar2,
p_attribute18 in varchar2,
p_attribute19 in varchar2,
p_attribute20 in varchar2,
p_attribute21 in varchar2,
p_attribute22 in varchar2,
p_attribute23 in varchar2,
p_attribute24 in varchar2,
p_attribute25 in varchar2,
p_attribute26 in varchar2,
p_attribute27 in varchar2,
p_attribute28 in varchar2,
p_attribute29 in varchar2,
p_attribute30 in varchar2
) return fnd_table_of_varchar2_4000 pipelined is
l_module varchar2(80):='apps.xxen_util.dff_attribute_lov';
l_sql_text                 varchar2(32767);
l_cursor                   pls_integer;
l_row_count                pls_integer;
l_bind_value               varchar2(4000);
l_entered_value            varchar2(4000);
l_value                    varchar2(4000);
l_description              varchar2(4000);

l_flex g_dff_bind_tbl_type;
l_prev_bind_name varchar2(100):='-99';
l_prev_bind_value varchar2(4000);
l_context_code fnd_descr_flex_contexts_vl.descriptive_flex_context_name%type; --sized for the name, which is kept as is when it cannot be resolved to a context code

function get_bind_attribute_val(p_context_code in varchar2, p_get_column_name in varchar2) return varchar2 is
l_attribute_id_value varchar2(4000);
begin
  if regexp_replace(p_get_column_name,'\d+$')<>regexp_replace(p_column_name,'\d+$') then
    --a segment of another column family, e.g. segment4 next to attribute4, has no value in the attribute slots
    return null;
  end if;
  l_attribute_id_value:=
  dff_attribute_value_to_id(
  p_application_id,
  p_descriptive_flexfield_name,
  p_context_code,
  p_get_column_name,
  p_attribute1,
  p_attribute2,
  p_attribute3,
  p_attribute4,
  p_attribute5,
  p_attribute6,
  p_attribute7,
  p_attribute8,
  p_attribute9,
  p_attribute10,
  p_attribute11,
  p_attribute12,
  p_attribute13,
  p_attribute14,
  p_attribute15,
  p_attribute16,
  p_attribute17,
  p_attribute18,
  p_attribute19,
  p_attribute20,
  p_attribute21,
  p_attribute22,
  p_attribute23,
  p_attribute24,
  p_attribute25,
  p_attribute26,
  p_attribute27,
  p_attribute28,
  p_attribute29,
  p_attribute30
  );
  return l_attribute_id_value;
end get_bind_attribute_val;

begin
  fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'+ dff_attribute_lov');

  if p_application_id is null or p_descriptive_flexfield_name is null or p_column_name is null then
    fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'- dff_attribute_lov: null dff details passed');
    return;
  end if;

  l_entered_value:=
  case to_number(regexp_substr(p_column_name,'\d+$'))
  when 1 then p_attribute1
  when 2 then p_attribute2
  when 3 then p_attribute3
  when 4 then p_attribute4
  when 5 then p_attribute5
  when 6 then p_attribute6
  when 7 then p_attribute7
  when 8 then p_attribute8
  when 9 then p_attribute9
  when 10 then p_attribute10
  when 11 then p_attribute11
  when 12 then p_attribute12
  when 13 then p_attribute13
  when 14 then p_attribute14
  when 15 then p_attribute15
  when 16 then p_attribute16
  when 17 then p_attribute17
  when 18 then p_attribute18
  when 19 then p_attribute19
  when 20 then p_attribute20
  when 21 then p_attribute21
  when 22 then p_attribute22
  when 23 then p_attribute23
  when 24 then p_attribute24
  when 25 then p_attribute25
  when 26 then p_attribute26
  when 27 then p_attribute27
  when 28 then p_attribute28
  when 29 then p_attribute29
  when 30 then p_attribute30
  end;
  fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'l_entered_value='||l_entered_value);

  -- get the descriptive flex context code. The upload will pass in the context name
  for c in (
  select  /*+ result_cache*/
  fdfcv.descriptive_flex_context_code
  from
  fnd_descriptive_flexs_vl     fdfv,
  fnd_descr_flex_contexts_vl   fdfcv
  where
  fdfv.application_id = fdfcv.application_id and
  fdfv.descriptive_flexfield_name = fdfcv.descriptive_flexfield_name and
  fdfv.application_id = p_application_id and
  fdfv.descriptive_flexfield_name = p_descriptive_flexfield_name and
  fdfcv.descriptive_flex_context_name = p_context_name
  ) loop
    l_context_code:=c.descriptive_flex_context_code;
  end loop;
  l_context_code:=nvl(l_context_code,p_context_name);
  fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'l_context_code='||l_context_code);

  for c in (
  select /*+ result_cache*/
  fdfcu.flex_value_set_id,
  ffvs.parent_flex_value_set_id,
  (
  select
  fdfcu2.application_column_name
  from
  fnd_descr_flex_column_usages fdfcu2
  where
  fdfcu.application_id=fdfcu2.application_id and
  fdfcu.descriptive_flexfield_name=fdfcu2.descriptive_flexfield_name and
  fdfcu.descriptive_flex_context_code=fdfcu2.descriptive_flex_context_code and
  ffvs.parent_flex_value_set_id=fdfcu2.flex_value_set_id and
  fdfcu2.enabled_flag='Y'
  ) parent_column_name,
  ffvs.validation_type,
  ffvs.format_type,
  nvl2(ffvt.id_column_name,ffvt.id_column_type,ffvs.format_type) id_column_type
  from
  fnd_descr_flex_column_usages fdfcu,
  fnd_flex_value_sets ffvs,
  fnd_flex_validation_tables ffvt
  where
  fdfcu.application_id=p_application_id and
  fdfcu.descriptive_flexfield_name=p_descriptive_flexfield_name and
  fdfcu.descriptive_flex_context_code in ('Global Data Elements',l_context_code) and
  fdfcu.application_column_name=p_column_name and
  fdfcu.enabled_flag='Y' and
  fdfcu.flex_value_set_id=ffvs.flex_value_set_id (+) and
  fdfcu.flex_value_set_id=ffvt.flex_value_set_id (+)
  ) loop
    fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'flex_value_set_id='||c.flex_value_set_id);
    dff_lov_sql(
    p_application_id=>p_application_id,
    p_descriptive_flexfield_name=>p_descriptive_flexfield_name,
    p_context_code=>l_context_code,
    p_flex_value_set_id=>c.flex_value_set_id,
    p_enabled_only=>'Y',
    x_sql_text=>l_sql_text,
    x_dff_bind_tbl=>l_flex
    );
    if l_sql_text is null then
      fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'l_sql_text: null');
      if l_entered_value is not null then
        pipe row(substrb(l_entered_value||p_lov_delimter,1,4000));
      end if;
    else
      fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'l_sql_text: not null');
      l_sql_text:='select x.value, x.description from ('||l_sql_text||') x';
      if l_entered_value is null then
        l_sql_text:=l_sql_text||' where replace(x.value,chr(0),null) is not null';
      else
        l_sql_text:=l_sql_text||' where (x.value like :pv1||''%'' or x.value like :pv2||''%'' or x.value like :pv3||''%'' or x.value like :pv4||''%'')';
      end if;
      l_sql_text:=l_sql_text||' order by x.value';
      fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'l_sql_text='||l_sql_text);

      -- ensure the current session ID is in fnd_sessions for value sets using fnd_sessions
      if lower(l_sql_text) like '%fnd_sessions%'
      then
        hr_integration_utils.add_or_update_session(sysdate);
      end if;

      -- parse
      l_cursor:=dbms_sql.open_cursor;
      dbms_sql.parse(l_cursor, l_sql_text, dbms_sql.native);

      --bind
      if l_sql_text like '%:p_flex_value_set_id%' then
        dbms_sql.bind_variable(l_cursor,':p_flex_value_set_id',c.flex_value_set_id);
      end if;
      if l_sql_text like '%:p_parent_flex_value_set_id%' then
        dbms_sql.bind_variable(l_cursor,':p_parent_flex_value_set_id',c.parent_flex_value_set_id);
      end if;
      if l_sql_text like '%:p_parent_flex_value_low%' then
        l_bind_value:=get_bind_attribute_val(l_context_code,c.parent_column_name);
        dbms_sql.bind_variable(l_cursor,':p_parent_flex_value_low',l_bind_value);
      end if;
      if l_flex.first is not null then
        for i in l_flex.first..l_flex.last loop
          l_bind_value:=get_bind_attribute_val(l_context_code,l_flex(i).column_name);
          if l_flex(i).data_type = 'X'
          then l_bind_value:=fnd_date.date_to_canonical(fnd_date.displaydate_to_date(l_bind_value));
          elsif l_flex(i).data_type = 'Y'
          then l_bind_value:=fnd_date.date_to_canonical(fnd_date.displaydt_to_date(l_bind_value));
          end if;
          fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'bind='||l_flex(i).bind|| ' value='||l_bind_value);
          if l_flex(i).bind<>l_prev_bind_name or l_bind_value is not null then
            dbms_sql.bind_variable(l_cursor,':'||substrb(l_flex(i).bind,1,30),l_bind_value);
            l_prev_bind_name:=l_flex(i).bind;
            l_prev_bind_value:=l_bind_value;
          end if;
        end loop;
      end if;
      if l_entered_value is not null then
        dbms_sql.bind_variable(l_cursor,':pv1',upper(substr(l_entered_value,1,2)));
        dbms_sql.bind_variable(l_cursor,':pv2',lower(substr(l_entered_value,1,2)));
        dbms_sql.bind_variable(l_cursor,':pv3',initcap(substr(l_entered_value,1,2)));
        dbms_sql.bind_variable(l_cursor,':pv4',lower(substr(l_entered_value,1,1))|| upper(substr(l_entered_value,2,1)));
      end if;
      --define_column
      dbms_sql.define_column(l_cursor, 1, l_value, 4000);
      dbms_sql.define_column(l_cursor, 2, l_description, 4000);

      --execute and fetch
      l_row_count:=dbms_sql.execute(l_cursor);
      loop
       if dbms_sql.fetch_rows(l_cursor)>0
       then
         dbms_sql.column_value(l_cursor, 1, l_value);
         dbms_sql.column_value(l_cursor, 2, l_description);
         if c.format_type='X'
         then l_value:=fnd_date.date_to_displaydate(l_value);
         elsif c.format_type='Y'
         then l_value:=fnd_date.date_to_displayDT(l_value);
         end if;
         pipe row(substrb(l_value || p_lov_delimter || l_description,1,4000));
       else
         exit;
       end if;
      end loop;
      dbms_sql.close_cursor(l_cursor);
    end if;  -- l_sql_text is not null
  end loop;
  fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'- dff_attribute_lov');
  return;
exception
  when others then
    if dbms_sql.is_open(l_cursor) then
      dbms_sql.close_cursor(l_cursor);
    end if;
    if sqlcode<>-6548 then --no_data_needed: the caller stopped fetching
      fnd_log.string(log_level=>fnd_log.level_unexpected,module=>l_module,message=>'Unexpected Error: '||sqlerrm);
    end if;
    raise;
end dff_attribute_lov;


function kff_segment_lov(
p_application_id in number,
p_id_flex_code in varchar2,
p_id_flex_num in number,
p_application_column_name in varchar2,
p_lov_delimter in varchar2,
p_enabled_only in varchar2,
p_segment1 in varchar2,
p_segment2 in varchar2,
p_segment3 in varchar2,
p_segment4 in varchar2,
p_segment5 in varchar2,
p_segment6 in varchar2,
p_segment7 in varchar2,
p_segment8 in varchar2,
p_segment9 in varchar2,
p_segment10 in varchar2,
p_segment11 in varchar2,
p_segment12 in varchar2,
p_segment13 in varchar2,
p_segment14 in varchar2,
p_segment15 in varchar2,
p_segment16 in varchar2,
p_segment17 in varchar2,
p_segment18 in varchar2,
p_segment19 in varchar2,
p_segment20 in varchar2,
p_segment21 in varchar2,
p_segment22 in varchar2,
p_segment23 in varchar2,
p_segment24 in varchar2,
p_segment25 in varchar2,
p_segment26 in varchar2,
p_segment27 in varchar2,
p_segment28 in varchar2,
p_segment29 in varchar2,
p_segment30 in varchar2
) return fnd_table_of_varchar2_4000 pipelined is
l_module varchar2(80):='apps.xxen_util.kff_segment_lov';
l_sql_text varchar2(32767);
l_cursor pls_integer;
l_row_count pls_integer;
l_bind_value varchar2(4000);
l_entered_value varchar2(4000);
l_id varchar2(4000);
l_value varchar2(4000);
l_description varchar2(4000);
l_security varchar2(1):=has_flex_value_security;
l_resp_appl_id number:=fnd_global.resp_appl_id;
l_resp_id number:=fnd_global.resp_id;
l_secured boolean;
l_flex g_dff_bind_tbl_type;
l_prev_bind_name varchar2(100):='-99';

function segment_value(p_column_name in varchar2) return varchar2 is
begin
  return
  case to_number(regexp_substr(p_column_name,'\d+$'))
  when 1 then p_segment1
  when 2 then p_segment2
  when 3 then p_segment3
  when 4 then p_segment4
  when 5 then p_segment5
  when 6 then p_segment6
  when 7 then p_segment7
  when 8 then p_segment8
  when 9 then p_segment9
  when 10 then p_segment10
  when 11 then p_segment11
  when 12 then p_segment12
  when 13 then p_segment13
  when 14 then p_segment14
  when 15 then p_segment15
  when 16 then p_segment16
  when 17 then p_segment17
  when 18 then p_segment18
  when 19 then p_segment19
  when 20 then p_segment20
  when 21 then p_segment21
  when 22 then p_segment22
  when 23 then p_segment23
  when 24 then p_segment24
  when 25 then p_segment25
  when 26 then p_segment26
  when 27 then p_segment27
  when 28 then p_segment28
  when 29 then p_segment29
  when 30 then p_segment30
  end;
end segment_value;

function bind_segment_value(p_column_name in varchar2) return varchar2 is
l_segment_value varchar2(4000):=segment_value(p_column_name);
begin
  if l_segment_value is null then
    return null;
  end if;
  for c in (
  select
  fifs.flex_value_set_id
  from
  fnd_id_flex_segments fifs
  where
  fifs.application_id=p_application_id and
  fifs.id_flex_code=p_id_flex_code and
  fifs.id_flex_num=p_id_flex_num and
  fifs.application_column_name=p_column_name and
  fifs.enabled_flag='Y'
  ) loop
    return value_set_value_to_id(c.flex_value_set_id,l_segment_value);
  end loop;
  return l_segment_value;
end bind_segment_value;

begin
  fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'+ kff_segment_lov');

  if p_application_id is null or p_id_flex_code is null or p_id_flex_num is null or p_application_column_name is null then
    fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'- kff_segment_lov: null key flexfield details passed');
    return;
  end if;

  l_entered_value:=segment_value(p_application_column_name);
  fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'l_entered_value='||l_entered_value);

  for c in (
  select /*+ result_cache*/
  fifs.flex_value_set_id,
  fifs.security_enabled_flag,
  ffvs.parent_flex_value_set_id,
  (
  select
  min(fifs2.application_column_name)
  from
  fnd_id_flex_segments fifs2
  where
  fifs.application_id=fifs2.application_id and
  fifs.id_flex_code=fifs2.id_flex_code and
  fifs.id_flex_num=fifs2.id_flex_num and
  ffvs.parent_flex_value_set_id=fifs2.flex_value_set_id and
  fifs2.enabled_flag='Y'
  ) parent_column_name,
  ffvs.format_type,
  ffvs.validation_type
  from
  fnd_id_flex_segments fifs,
  fnd_flex_value_sets ffvs
  where
  fifs.application_id=p_application_id and
  fifs.id_flex_code=p_id_flex_code and
  fifs.id_flex_num=p_id_flex_num and
  fifs.application_column_name=p_application_column_name and
  fifs.enabled_flag='Y' and
  fifs.flex_value_set_id=ffvs.flex_value_set_id (+)
  ) loop
    fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'flex_value_set_id='||c.flex_value_set_id);
    kff_lov_sql(
    p_application_id=>p_application_id,
    p_id_flex_code=>p_id_flex_code,
    p_id_flex_num=>p_id_flex_num,
    p_flex_value_set_id=>c.flex_value_set_id,
    p_enabled_only=>p_enabled_only,
    x_sql_text=>l_sql_text,
    x_kff_bind_tbl=>l_flex
    );
    if l_sql_text is null then
      --a segment without value set validation accepts free text, as does one whose list cannot be resolved
      fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'l_sql_text: null');
      if l_entered_value is not null then
        pipe row(substrb(l_entered_value||p_lov_delimter||l_entered_value||p_lov_delimter,1,4000));
      end if;
    else
      fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'l_sql_text: not null');
      --rows are not sorted, so the caller's single row check stops early; only dependent and table validated value sets can repeat a value
      l_sql_text:='select '||case when c.validation_type in ('D','Y','F') then 'distinct ' end||'x.id, x.value, x.description from ('||l_sql_text||') x';
      if l_entered_value is null then
        l_sql_text:=l_sql_text||' where replace(x.value,chr(0),null) is not null';
      else
        l_sql_text:=l_sql_text||' where (x.value like :pv1||''%'' or x.value like :pv2||''%'' or x.value like :pv3||''%'' or x.value like :pv4||''%'')';
      end if;
      fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'l_sql_text='||l_sql_text);

      -- ensure the current session ID is in fnd_sessions for value sets using fnd_sessions
      if lower(l_sql_text) like '%fnd_sessions%'
      then
        hr_integration_utils.add_or_update_session(sysdate);
      end if;

      --parse
      l_cursor:=dbms_sql.open_cursor;
      dbms_sql.parse(l_cursor, l_sql_text, dbms_sql.native);

      --bind
      if l_sql_text like '%:p_flex_value_set_id%' then
        dbms_sql.bind_variable(l_cursor,':p_flex_value_set_id',c.flex_value_set_id);
      end if;
      if l_sql_text like '%:p_parent_flex_value_set_id%' then
        dbms_sql.bind_variable(l_cursor,':p_parent_flex_value_set_id',c.parent_flex_value_set_id);
      end if;
      if l_sql_text like '%:p_parent_flex_value_low%' then
        dbms_sql.bind_variable(l_cursor,':p_parent_flex_value_low',segment_value(c.parent_column_name));
      end if;
      if l_flex.count>0 then
        for i in l_flex.first..l_flex.last loop
          l_bind_value:=bind_segment_value(l_flex(i).column_name);
          fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'bind='||l_flex(i).bind||' value='||l_bind_value);
          if l_flex(i).bind<>l_prev_bind_name or l_bind_value is not null then
            dbms_sql.bind_variable(l_cursor,':'||substrb(l_flex(i).bind,1,30),l_bind_value);
            l_prev_bind_name:=l_flex(i).bind;
          end if;
        end loop;
      end if;
      if l_entered_value is not null then
        dbms_sql.bind_variable(l_cursor,':pv1',upper(substr(l_entered_value,1,2)));
        dbms_sql.bind_variable(l_cursor,':pv2',lower(substr(l_entered_value,1,2)));
        dbms_sql.bind_variable(l_cursor,':pv3',initcap(substr(l_entered_value,1,2)));
        dbms_sql.bind_variable(l_cursor,':pv4',lower(substr(l_entered_value,1,1))||upper(substr(l_entered_value,2,1)));
      end if;

      --define_column
      dbms_sql.define_column(l_cursor, 1, l_id, 4000);
      dbms_sql.define_column(l_cursor, 2, l_value, 4000);
      dbms_sql.define_column(l_cursor, 3, l_description, 4000);

      l_secured:=l_security is not null and c.security_enabled_flag='Y' and value_set_security(l_resp_appl_id,l_resp_id,c.flex_value_set_id) is not null;

      --execute and fetch
      l_row_count:=dbms_sql.execute(l_cursor);
      loop
        if dbms_sql.fetch_rows(l_cursor)>0
        then
          dbms_sql.column_value(l_cursor, 1, l_id);
          dbms_sql.column_value(l_cursor, 2, l_value);
          dbms_sql.column_value(l_cursor, 3, l_description);
          if c.format_type='X'
          then l_value:=fnd_date.date_to_displaydate(l_value);
          elsif c.format_type='Y'
          then l_value:=fnd_date.date_to_displayDT(l_value);
          end if;
          --flex value security is evaluated against the stored value, which is the id column for table validated value sets
          if not l_secured or flex_value_accessible(l_resp_appl_id,l_resp_id,c.flex_value_set_id,l_id)='Y' then
            pipe row(substrb(l_id||p_lov_delimter||l_value||p_lov_delimter||l_description,1,4000));
          end if;
        else
          exit;
        end if;
      end loop;
      dbms_sql.close_cursor(l_cursor);
    end if; -- l_sql_text is not null
  end loop;
  fnd_log.string(log_level=>fnd_log.level_statement,module=>l_module,message=>'- kff_segment_lov');
  return;
exception
  when others then
    if dbms_sql.is_open(l_cursor) then
      dbms_sql.close_cursor(l_cursor);
    end if;
    if sqlcode<>-6548 then --no_data_needed: the caller stopped fetching
      fnd_log.string(log_level=>fnd_log.level_unexpected,module=>l_module,message=>'Unexpected Error: '||sqlerrm);
    end if;
    raise;
end kff_segment_lov;


function concatenated_segments(p_code_combination_id in number) return varchar2 is
--cached per session: the segments of a code combination never change
l_key varchar2(40):=to_char(p_code_combination_id);
l_concatenated_segments varchar2(800);
begin
  if p_code_combination_id is null then
    return null;
  end if;
  if g_concatenated_segments.exists(l_key) then
    return g_concatenated_segments(l_key);
  end if;
  for c in (select gcck.concatenated_segments from gl_code_combinations_kfv gcck where gcck.code_combination_id=p_code_combination_id) loop
    l_concatenated_segments:=c.concatenated_segments;
  end loop;
  if g_concatenated_segments.count<c_security_cache_size then
    g_concatenated_segments(l_key):=l_concatenated_segments;
  end if;
  return l_concatenated_segments;
end concatenated_segments;


function segment_description(
p_segment_value in varchar2,
p_column_name in varchar2,
p_id_flex_num in pls_integer,
p_parent_segment_value in varchar2 default null,
p_application_id in pls_integer default 101,
p_id_flex_code in varchar2 default 'GL#'
) return varchar2 is
function segment_description(
p_column_name in varchar2,
p_id_flex_num in pls_integer,
p_application_id in pls_integer,
p_id_flex_code in varchar2,
p_segment_value in varchar2,
p_parent_segment_value in varchar2,
p_userenv_lang in varchar2
) return varchar2 result_cache is
l_segment_description fnd_flex_values_tl.description%type;
begin
  if p_parent_segment_value is null then
    for c in (
    select
    ffvt.description
    from
    fnd_id_flex_segments fifs,
    fnd_flex_values ffv,
    fnd_flex_values_tl ffvt
    where
    fifs.application_column_name=p_column_name and
    fifs.id_flex_num=p_id_flex_num and
    fifs.application_id=p_application_id and
    fifs.id_flex_code=p_id_flex_code and
    fifs.flex_value_set_id=ffv.flex_value_set_id and
    ffv.parent_flex_value_low is null and
    ffv.flex_value=p_segment_value and
    ffv.flex_value_id=ffvt.flex_value_id and
    ffvt.language=p_userenv_lang
    ) loop
      l_segment_description:=c.description;
    end loop;
  else
    for c in (
    select
    ffvt.description
    from
    fnd_id_flex_segments fifs,
    fnd_flex_values ffv,
    fnd_flex_values_tl ffvt
    where
    fifs.application_column_name=p_column_name and
    fifs.id_flex_num=p_id_flex_num and
    fifs.application_id=p_application_id and
    fifs.id_flex_code=p_id_flex_code and
    fifs.flex_value_set_id=ffv.flex_value_set_id and
    p_parent_segment_value between ffv.parent_flex_value_low and nvl(ffv.parent_flex_value_high,ffv.parent_flex_value_low) and
    ffv.flex_value=p_segment_value and
    ffv.flex_value_id=ffvt.flex_value_id and
    ffvt.language=p_userenv_lang
    ) loop
      l_segment_description:=c.description;
    end loop;
  end if;
  return l_segment_description;
end segment_description;

begin
  return segment_description(p_column_name,p_id_flex_num,p_application_id,p_id_flex_code,p_segment_value,p_parent_segment_value,userenv('lang'));
end segment_description;


function segments_description(
p_id in number,
p_id_flex_num in pls_integer,
p_application_id in pls_integer default 101,
p_id_flex_code in varchar2 default 'GL#'
) return varchar2 is
type cur_type is ref cursor;
c_cur cur_type;
l_segments_description varchar2(4000);

function seqments_query(p_id_flex_num in pls_integer, p_application_id in pls_integer, p_id_flex_code in varchar2, p_userenv_lang in varchar2, p_delimiter in varchar2 default chr(10), p_show_segment_name in varchar2 default 'Y') return varchar2 result_cache is
l_sql_text varchar2(4000);
begin
  for c in (
  select
  decode(fifs.segment_num,min(fifs.segment_num) over (),'select ')||
  decode(p_show_segment_name,'Y',''''||fifst.form_left_prompt||': ''||')||'xxen_util.segment_description(x.'||fifs.application_column_name||', '''||fifs.application_column_name||''', '||fifs.id_flex_num||
  (
  select
  ', x.'||fifs0.application_column_name
  from
  fnd_id_flex_segments fifs0
  where
  fifs.application_id=fifs0.application_id and
  fifs.id_flex_code=fifs0.id_flex_code and
  fifs.id_flex_num=fifs0.id_flex_num and
  fifs.enabled_flag=fifs0.enabled_flag and
  fifs0.flex_value_set_id=(select ffvs.parent_flex_value_set_id from fnd_flex_value_sets ffvs where fifs.flex_value_set_id=ffvs.flex_value_set_id)
  )||')'||decode(fifs.segment_num,max(fifs.segment_num) over (),' segments_description from '||fif.application_table_name||' x where x.'||fif.unique_id_column_name||'=:p_id','||'''||p_delimiter||'''||') sql_text
  from
  fnd_id_flexs fif,
  fnd_id_flex_segments fifs,
  fnd_id_flex_segments_tl fifst
  where
  fif.application_id=fifs.application_id and
  fif.id_flex_code=fifs.id_flex_code and
  fifs.application_id=p_application_id and
  fifs.id_flex_code=p_id_flex_code and
  fifs.id_flex_num=p_id_flex_num and
  fifs.enabled_flag='Y' and
  fifs.application_id=fifst.application_id and
  fifs.id_flex_code=fifst.id_flex_code and
  fifs.id_flex_num=fifst.id_flex_num and
  fifs.application_column_name=fifst.application_column_name and
  fifst.language=p_userenv_lang
  order by
  fifs.segment_num
  ) loop
    l_sql_text:=l_sql_text||c.sql_text;
  end loop;
  return l_sql_text;
end seqments_query;

begin
  open c_cur for seqments_query(p_id_flex_num, p_application_id, p_id_flex_code, userenv('lang')) using p_id;
  loop
    fetch c_cur into l_segments_description;
    exit when c_cur%notfound;
  end loop;
  close c_cur;
  return l_segments_description;
end segments_description;


function segments_description(p_code_combination_id in number) return varchar2 is
l_id_flex_num fnd_id_flex_structures.id_flex_num%type;
begin
  for c in (select gcc.chart_of_accounts_id from gl_code_combinations gcc where gcc.code_combination_id=p_code_combination_id) loop
    l_id_flex_num:=c.chart_of_accounts_id;
  end loop;
  return case when l_id_flex_num is not null then segments_description(p_code_combination_id,l_id_flex_num) end;
end segments_description;


function reverse(p_text in varchar2, p_delimiter in varchar2) return varchar2 is
l_text varchar2(32767);
l_length_delim pls_integer:=length(p_delimiter);
l_length pls_integer:=length(p_text)+1;
l_end pls_integer:=l_length;
l_start pls_integer;
begin
  if p_text is null or p_delimiter is null then
    return p_text;
  else
    loop
      l_start:=instr(p_text,p_delimiter,l_end-l_length-1);
      exit when l_start=0;
      l_text:=l_text||p_delimiter||substr(p_text,l_start+l_length_delim,l_end-l_start-l_length_delim);
      l_end:=l_start;
    end loop;
    return l_text;
  end if;
end reverse;


function clob_to_blob(p_clob in clob, p_charset_id in number default null) return blob is
l_blob blob;
l_amount number;
l_dest_offset number:=1;
l_src_offset number:=1;
l_lang_context number:=dbms_lob.default_lang_ctx;
l_warning number;
begin
  if p_clob is null then
    return null;
  else
    l_amount:=dbms_lob.getlength(p_clob);
    if l_amount=0 then
      return null;
    else
      dbms_lob.createtemporary(l_blob,true,dbms_lob.call);
      dbms_lob.converttoblob(
      dest_lob=>l_blob,
      src_clob=>p_clob,
      amount=>l_amount,
      dest_offset=>l_dest_offset,
      src_offset=>l_src_offset,
      blob_csid=>nvl(p_charset_id,nls_charset_id('al32utf8')),
      lang_context=>l_lang_context,
      warning=>l_warning
      );
      return l_blob;
    end if;
  end if;
end clob_to_blob;


procedure convert_blob_to_clob(p_blob in blob, p_charset_id in number, x_clob out clob, x_warning out number) is
l_amount number;
l_dest_offset number:=1;
l_src_offset number:=1;
l_lang_context number:=dbms_lob.default_lang_ctx;
begin
  x_warning:=0;
  if p_blob is not null then
    if dbms_lob.substr(p_blob,3,1)='EFBBBF' then
      l_src_offset:=4;
      l_amount:=dbms_lob.getlength(p_blob)-3;
    else
      l_amount:=dbms_lob.getlength(p_blob);
    end if;
    if l_amount>0 then
      dbms_lob.createtemporary(x_clob,true,dbms_lob.call);
      dbms_lob.converttoclob(
      dest_lob=>x_clob,
      src_blob=>p_blob,
      amount=>l_amount,
      dest_offset=>l_dest_offset,
      src_offset=>l_src_offset,
      blob_csid=>nvl(p_charset_id,nls_charset_id('al32utf8')),
      lang_context=>l_lang_context,
      warning=>x_warning
      );
    end if;
  end if;
end convert_blob_to_clob;


function blob_to_clob(p_blob in blob,p_charset_id in number default null) return clob is
l_clob clob;
l_warning number;
begin
  convert_blob_to_clob(p_blob,p_charset_id,l_clob,l_warning);
  return l_clob;
end blob_to_clob;


function blob_is_utf8(p_blob in blob,p_charset_id in number default null) return varchar2 is
l_clob clob;
l_warning number;
begin
  convert_blob_to_clob(p_blob,p_charset_id,l_clob,l_warning);
  if l_clob is not null then
    dbms_lob.freetemporary(l_clob);
  end if;
  return case when l_warning<>dbms_lob.warn_inconvertible_char then 'Y' end;
end blob_is_utf8;


function long_to_clob(p_table_name in varchar2, p_column_name in varchar2, p_row_id in rowid) return clob is
l_cursor integer default dbms_sql.open_cursor;
l_row_count pls_integer;
l_offset pls_integer:=0;
l_value_length pls_integer;
l_value varchar2(32767);
l_clob clob;
begin
  dbms_sql.parse(l_cursor,'select '||p_column_name||' from '||p_table_name||' where rowid=:p_row_id',dbms_sql.native);
  dbms_sql.bind_variable(l_cursor,':p_row_id',p_row_id);
  dbms_sql.define_column_long(l_cursor,1);
  l_row_count:=dbms_sql.execute(l_cursor);
  if dbms_sql.fetch_rows(l_cursor)>0 then
    loop
      dbms_sql.column_value_long(l_cursor, 1, 32767, l_offset, l_value, l_value_length);
      l_clob:=l_clob||l_value;
      l_offset:=l_offset+32767;
      exit when l_value_length<32767;
    end loop;
  end if;
  dbms_sql.close_cursor(l_cursor);
  return l_clob;
end long_to_clob;


function add_newlines(p_clob in clob, p_line_length in pls_integer) return clob is
l_clob clob;
l_offset number:=1;
l_total_length number:=length(p_clob);
begin
  dbms_lob.createtemporary(l_clob,true,dbms_lob.call);
  while l_offset<=l_total_length loop
    dbms_lob.append(l_clob,replace(replace(substr(p_clob,l_offset,p_line_length),chr(10)),chr(13))||chr(10));
    l_offset:=l_offset+p_line_length;
  end loop;
  return l_clob;
end add_newlines;


function blob_to_base64(p_blob in blob) return clob is
l_platform_name v$database.platform_name%type;
l_file_size number:=dbms_lob.getlength(p_blob);
l_len number:=19200;
l_blob64 blob;
l_i number:=0;
l_iterations number;
begin
  for c in (select platform_name from v$database) loop
    l_platform_name:=c.platform_name;
  end loop;
  dbms_lob.createtemporary(l_blob64,true,dbms_lob.call);
  l_iterations:=trunc((l_file_size-1)/l_len);
  while l_i<=l_iterations loop
    dbms_lob.append(l_blob64,utl_encode.base64_encode(dbms_lob.substr(p_blob,l_len,l_i*l_len+1)));
    l_i:=l_i+1;
  end loop;
  if l_platform_name like '%Windows%' then --64decode utility from Windows MKS toolkit doesn't support long lines
    return blob_to_clob(l_blob64);
  else
    --By deafult utl_encode.base64_encode adds newlines after each 64 characters. It gives a performance overhead while writing the base64 output on the filesystem using sqlplus.
    --So removing newlines after each 64 characters and adding them after each 32767 characters which is sqlplus linesize limit.
    --Providing 33726 as a second parameter as it will become 32767 after all the newlines are removed
    return add_newlines(blob_to_clob(l_blob64),33726);
  end if;
end blob_to_base64;


function base64_to_blob(p_clob in clob) return blob is
l_file_size number;
l_clob clob;
l_len number:=19200;
l_blob64 blob;
l_i number:=0;
l_iterations number;
begin
  l_clob:=regexp_replace(p_clob,chr(10));-- blob_to_base64 adds a new line after 32767 however to decode to blob we would need data without any newline.
  l_file_size:=dbms_lob.getlength(l_clob);
  dbms_lob.createtemporary(l_blob64,true,dbms_lob.call);
  l_iterations:=trunc((l_file_size-1)/l_len);
  while l_i<=l_iterations loop
    dbms_lob.append(l_blob64,utl_encode.base64_decode(utl_raw.cast_to_raw(dbms_lob.substr(l_clob,l_len,l_i*l_len+1))));
    l_i:=l_i+1;
  end loop;
  return l_blob64;
end base64_to_blob;


function clob_lengthb(p_clob in clob) return number is
begin
  return dbms_lob.getlength(clob_to_blob(p_clob));
end clob_lengthb;


function clob_substrb(p_clob in clob, p_byte_length in pls_integer, p_char_position in pls_integer default 1) return clob is
begin
  return substrb(dbms_lob.substr(p_clob,p_byte_length,p_char_position),1,p_byte_length);
end clob_substrb;


function replace_first_occurrence(p_source in clob, p_search in clob, p_replacement in clob) return clob is
l_pos number;
l_search_len number;
l_source_len number;
l_prefix varchar2(32767);
l_cand number;
l_result clob;
begin
  l_search_len:=dbms_lob.getlength(p_search);
  if l_search_len<=32767 then
    l_pos:=case when l_search_len>0 then dbms_lob.instr(p_source,p_search) end;
  else
    --dbms_lob.instr's pattern argument is varchar2 (max 32767); for a longer search string locate a 32767-byte prefix, then verify the full match with dbms_lob.compare (Discoverer giant DECODE/case calculations produce sub-formulas larger than 32767)
    l_prefix:=dbms_lob.substr(p_search,32767,1);
    l_cand:=dbms_lob.instr(p_source,l_prefix);
    while l_cand>0 loop
      if dbms_lob.compare(p_source,p_search,l_search_len,l_cand,1)=0 then
        l_pos:=l_cand;
        exit;
      end if;
      l_cand:=dbms_lob.instr(p_source,l_prefix,l_cand+1);
    end loop;
  end if;
  if nvl(l_pos,0)>0 then
    l_source_len:=dbms_lob.getlength(p_source);
    dbms_lob.createtemporary(l_result,true); --build via dbms_lob, not substr: plain substr on a clob returns varchar2 capped at 32767 and raises ORA-06502 on pieces larger than that
    if l_pos>1 then
      dbms_lob.copy(l_result,p_source,l_pos-1,1,1); --part before the match
    end if;
    if dbms_lob.getlength(p_replacement)>0 then
      dbms_lob.append(l_result,p_replacement);
    end if;
    if l_source_len>=l_pos+l_search_len then
      dbms_lob.copy(l_result,p_source,l_source_len-l_pos-l_search_len+1,dbms_lob.getlength(l_result)+1,l_pos+l_search_len); --part after the match
    end if;
    return l_result;
  else
    return p_source;
  end if;
end replace_first_occurrence;


function clob_replace(p_source in clob, p_search in clob, p_replacement in clob) return clob is
l_result clob;
begin
  l_result:=p_source;
  if dbms_lob.getlength(p_search)>0 then
    loop
      if dbms_lob.instr(l_result,p_search)=0 then
        exit;
      end if;
      l_result:=replace_first_occurrence(l_result,p_search,p_replacement);
    end loop;
  else
    return p_source;
  end if;
  return l_result;
end clob_replace;


function instring(p_text in clob, p_separator in varchar2, p_occurrence in pls_integer) return varchar2 deterministic is
l_start pls_integer:=case when p_occurrence=1 then 1 else instr(p_text,p_separator,1,p_occurrence-1)+length(p_separator) end;
l_end pls_integer:=instr(p_text,p_separator,1,p_occurrence);
begin
  return trim(case when l_end>0 then substr(p_text,l_start,l_end-l_start) when p_occurrence=1 or instr(p_text,p_separator,1,p_occurrence-1)>0 then substr(p_text,l_start) end);
end instring;


function rowgen(p_rows in number) return fnd_table_of_number is
l_number_tbl fnd_table_of_number:=fnd_table_of_number();
begin
  for i in 1..nvl(p_rows,0) loop
    l_number_tbl.extend();
    l_number_tbl(i):=i;
  end loop;
  return l_number_tbl;
end rowgen;


function data_type(p_data_type in pls_integer) return varchar2 is
begin
  return case p_data_type
  when 1 then 'VARCHAR2'
  when 2 then 'NUMBER'
  when 8 then 'LONG'
  when 11 then 'ROWID'
  when 12 then 'DATE'
  when 23 then 'RAW'
  when 24 then 'LONG'
  when 96 then 'CHAR'
  when 100 then 'BINARY_FLOAT'
  when 101 then 'BINARY_DOUBLE'
  when 102 then 'CURSOR'
  when 106 then 'MLSLABEL'
  when 109 then 'USER_DEFINED'
  when 111 then 'REF'
  when 112 then 'CLOB'
  when 113 then 'BLOB'
  when 114 then 'BFILE'
  when 180 then 'TIMESTAMP'
  when 181 then 'TIMESTAMP'
  when 182 then 'INTERVAL_YEAR_TO_MONTH'
  when 183 then 'INTERVAL_DAY_TO_SECOND'
  when 208 then 'UROWID'
  when 231 then 'TIMESTAMP_WITH_LOCAL_TZ'
  else to_char(p_data_type) end;
end data_type;


function data_type_class(p_data_type in pls_integer) return varchar2 is
begin
  return case
  when p_data_type in (12, 178, 179, 180, 181, 231) then 'date'
  when p_data_type in (2, 100, 101) then 'number'
  when p_data_type=112 then 'clob'
  when p_data_type=11 then 'rowid'
  else 'varchar2'
  end;
end data_type_class;


function sql_columns(p_sql in clob, p_skip_binding in varchar2 default null) return xxen_sql_desc_tab is
l_cursor pls_integer:=dbms_sql.open_cursor;
l_desc_tab dbms_sql.desc_tab3;
l_col_count pls_integer;
l_sql_desc_tab xxen_sql_desc_tab:=xxen_sql_desc_tab();
l_optimizer_features varchar2(30);
c_optimizer_features constant varchar2(30):='11.2.0.4';
c_min_sql_length constant pls_integer:=4000; --every shipped lov query is shorter, so those keep parsing at the session's own optimizer level

procedure set_optimizer_features(p_value in varchar2) is
begin
  --alter session rejects bind variables (ORA-00922), so p_value is concatenated. Both callers pass
  --either the constant below or a version string the cursor already validated as numeric and dotted.
  execute immediate 'alter session set optimizer_features_enable='''||p_value||'''';
exception when others then null; --leave the session unchanged where altering it is not permitted
end set_optimizer_features;
begin
  --the cursor is only described, never executed, so its plan is discarded. Parsing large sql at an older
  --optimizer level avoids the 12c+ cost based transformations that otherwise dominate the parse time.
  if dbms_lob.getlength(p_sql)>=c_min_sql_length then
    for c in (
    select p.value from v$parameter p
    where p.name='optimizer_features_enable' and p.value<>c_optimizer_features and
    regexp_like(p.value,'^[0-9]+(\.[0-9]+){1,3}$')
    ) loop
      l_optimizer_features:=c.value;
      set_optimizer_features(c_optimizer_features);
    end loop;
  end if;
  begin
    dbms_sql.parse(l_cursor, p_sql, dbms_sql.native);
  exception
    when others then
      if l_optimizer_features is null then
        raise;
      end if;
      --sql valid at the session's level can fail at the older one, e.g. ORA-00979 for a scalar subquery correlated to group by columns
      set_optimizer_features(l_optimizer_features);
      l_optimizer_features:=null;
      dbms_sql.parse(l_cursor, p_sql, dbms_sql.native);
  end;
  if p_skip_binding is null then
    for c in (select xrrbv.parameter_type, xrrbv.bind from xxen_report_run_bind_values xrrbv where xrrbv.parameter_type like 'Date%' or xrrbv.parameter_type='Number') loop
      begin
        if c.parameter_type='Number' then
          dbms_sql.bind_variable(l_cursor,c.bind,0);
        else
          dbms_sql.bind_variable(l_cursor,c.bind,sysdate);
        end if;
      exception
        when others then
          if sqlcode=-1006 then --bind variable does not exist
            null;
          else
            raise;
          end if;
      end;
    end loop;
  end if;
  dbms_sql.describe_columns3(l_cursor, l_col_count, l_desc_tab);
  dbms_sql.close_cursor(l_cursor);
  if l_optimizer_features is not null then
    set_optimizer_features(l_optimizer_features);
  end if;
  for c in 1..l_col_count loop
    l_sql_desc_tab.extend();
    l_sql_desc_tab(c):=xxen_sql_desc_rec(null,null,null,null,null,null,null);
    l_sql_desc_tab(c).column_id:=c;
    l_sql_desc_tab(c).column_name:=substrb(l_desc_tab(c).col_name,1,251);
    l_sql_desc_tab(c).data_type:=data_type(l_desc_tab(c).col_type);
    l_sql_desc_tab(c).data_type_class:=data_type_class(l_desc_tab(c).col_type);
    l_sql_desc_tab(c).data_length:=l_desc_tab(c).col_max_len;
    l_sql_desc_tab(c).data_precision:=case when l_desc_tab(c).col_precision>0 then l_desc_tab(c).col_precision end;
    l_sql_desc_tab(c).nullable:=case when l_desc_tab(c).col_null_ok then 'Y' else 'N' end;
  end loop;
  return l_sql_desc_tab;
exception
  when others then
    if l_optimizer_features is not null then
      set_optimizer_features(l_optimizer_features);
    end if;
    if dbms_sql.is_open(l_cursor) then
      dbms_sql.close_cursor(l_cursor);
    end if;
    l_sql_desc_tab.extend();
    l_sql_desc_tab(1):=xxen_sql_desc_rec(null,null,null,null,null,null,null);
    l_sql_desc_tab(1).column_name:='---- error ----';
    l_sql_desc_tab(1).data_type:=substrb(dbms_utility.format_error_stack,1,106);
    return l_sql_desc_tab;
end sql_columns;


function remove_empty_lines(p_clob in clob) return clob is
l_clob clob;
l_line_number pls_integer:=0;
l_offset pls_integer:=1;
l_line varchar2(32767);
l_line_length pls_integer;
l_total_length pls_integer:=length(p_clob);
begin
  dbms_lob.createtemporary(l_clob,true,dbms_lob.call);
  while l_offset<=l_total_length loop
    l_line_number:=l_line_number+1;
    l_line_length:=instr(p_clob,chr(10),l_offset)-l_offset;
    if l_line_length<0 then
      l_line_length:=l_total_length+1-l_offset;
    end if;
    l_line:=substr(p_clob,l_offset,l_line_length);
    if regexp_replace(l_line,'\s*') is not null then
      dbms_lob.append(l_clob,case when length(l_clob)>0 then chr(10) end||l_line);
    end if;
    l_offset:=l_offset+l_line_length+1;
  end loop;
  return l_clob;
end remove_empty_lines;


function html_to_text(p_html in clob, p_remove_empty_lines in varchar2 default null) return clob is
l_clob clob;
begin
  l_clob:=regexp_replace( --Convert non-breaking spaces (&nbsp; -> chr(160)) to regular spaces
  utl_i18n.unescape_reference( --Decode HTML-Entities
  regexp_replace(
  regexp_replace(
  regexp_replace(
  regexp_replace(p_html,
  '<br\s*/?>',chr(10),1,0,'i'), --Replace line breaks
  '<p[^>]*>(.*?)</p>',chr(10)||'\1'||chr(10),1,0,'in'), --Remove paragraphs (n flag: match across newlines)
  '</(div|li|tr|h[1-6]|blockquote|ul|ol|table)\s*>',chr(10),1,0,'i'), --Line breaks for other closing block elements
  '<[^>]*>') --Remove all other HTML-Tags
  ),chr(160),' ');
  if p_remove_empty_lines='Y' then
    return regexp_replace(l_clob,'(^\s*'||chr(10)||')|('||chr(10)||'\s*$)',null,1,0,'m'); --Remove all empty lines
  else
    return regexp_replace(l_clob,'(^\s*'||chr(10)||')|('||chr(10)||'\s*$)'); --Remove empty lines only from the start and end
  end if;
end html_to_text;


function zero_to_null(p_number in number) return number is
begin
  return case when p_number=0 then null else p_number end;
end;


function time(p_seconds in number) return varchar2 is
l_seconds number:=abs(p_seconds);
begin
  return case when p_seconds<0 then '-' end||case when l_seconds is not null then
  case when l_seconds>=86400 then trunc(l_seconds/86400)||'d ' end||
  case when l_seconds>=3600 then trunc(mod(l_seconds,86400)/3600)||'h ' end||
  case when l_seconds>=60 then trunc(mod(l_seconds,3600)/60)||'m ' end||
  trunc(mod(l_seconds,60))||'s'
  end;
end time;


function module_type(p_module in varchar2, p_action in varchar2 default null) return varchar2 result_cache is
l_module_type varchar2(260);
begin
  l_module_type:=
  case
  when regexp_like(p_module,'^e:\w+:cp:\w+/\w+$') then 'Concurrent Request'
  when regexp_like(p_module,'^e:\w*:(cp|gsm|GSM):\w+$') then 'Concurrent Manager'
  when regexp_like(p_module,'^e:\w+:frm:\w+$') then 'Form'
  when regexp_like(p_module,'^e:\w+:fwk:') then 'Oracle Application Framework'
  when regexp_like(p_module,'^e:\w+:wf:\w+$') then 'Workflow'
  when regexp_like(p_module,'^e:\w*:bes:.+$') then 'Business Event'
  when p_module like 'XXEN_REPORT - %' then 'Blitz Report'
  when p_module like 'Disco%' or p_module like 'dis%adm%' or p_module like 'dis%usr%' or p_module like 'dis%ws%' then 'Discoverer'
  when nvl(p_action,'x') not like '%_/_%' and p_action<>'/' then p_action
  end;
  if l_module_type is null then
    for c in (
    select null from fnd_concurrent_programs fcp where fcp.concurrent_program_name=p_module and rownum=1
    ) loop
      l_module_type:='Concurrent Request';
    end loop;
  end if;
  return l_module_type;
end module_type;


function module_name(p_module in varchar2, p_program in varchar2 default null) return varchar2 is
function module_name(p_module in varchar2, p_userenv_lang in varchar2, p_program in varchar2 default null) return varchar2 result_cache is
l_apps_module varchar2(260);
l_module sys.v_$session.module%type;
begin
  for c in (
  select
  case
  when x.concurrent_program_name is not null then (
  select
  fcpt.user_concurrent_program_name
  from
  fnd_application fa,
  fnd_concurrent_programs fcp,
  fnd_concurrent_programs_tl fcpt
  where
  x.conc_application_short_name=fa.application_short_name and
  x.concurrent_program_name=fcp.concurrent_program_name and
  fa.application_id=fcp.application_id and
  fcp.application_id=fcpt.application_id and
  fcp.concurrent_program_id=fcpt.concurrent_program_id and
  fcpt.language=p_userenv_lang
  )
  when x.concurrent_queue_name is not null then (
  select
  fcqt.user_concurrent_queue_name
  from
  fnd_application fa,
  fnd_concurrent_queues_tl fcqt
  where
  x.queue_application_short_name=fa.application_short_name and
  decode(x.concurrent_queue_name,'30','FNDICM',x.concurrent_queue_name)=fcqt.concurrent_queue_name and
  fa.application_id=fcqt.application_id and
  fcqt.language=p_userenv_lang
  )
  when x.form_name is not null then nvl((
  select
  fft.user_form_name
  from
  fnd_form ff,
  fnd_form_tl fft
  where
  x.form_name=ff.form_name and
  ff.form_id=fft.form_id and
  fft.language=p_userenv_lang and
  rownum=1
  ),x.form_name)
  when x.wf_item_type is not null then (select witt.display_name from wf_item_types_tl witt where x.wf_item_type=witt.name and witt.language=p_userenv_lang)
  when x.wf_event_name is not null then coalesce(
  (select we.name from wf_events we where x.wf_event_name=we.name),
  (select we.name from wf_events we where we.name like x.wf_event_name||'%' and rownum=1),
  x.wf_event_name
  )
  else
  coalesce(x.blitz_report,x.discoverer_user)
  end apps_module
  from
  (
  select
  case when regexp_like(p_module,'^e:\w+:cp:\w+/\w+$') then upper(regexp_substr(p_module,'^e:\w+:cp:(\w+)/\w+$',1,1,null,1)) end conc_application_short_name,
  case when regexp_like(p_module,'^e:\w+:cp:\w+/\w+$') then regexp_substr(p_module,'^e:\w+:cp:\w+/(\w+)$',1,1,null,1) end concurrent_program_name,
  case when regexp_like(p_module,'^e:\w*:(cp|gsm|GSM):\w+$') then nvl(upper(regexp_substr(p_module,'^e:(\w*):cp:\w+$',1,1,null,1)),'FND') end queue_application_short_name,
  case when regexp_like(p_module,'^e:\w*:(cp|gsm|GSM):\w+$') then regexp_substr(p_module,'^e:\w*:(cp|gsm|GSM):(\w+)$',1,1,null,2) end concurrent_queue_name,
  case when regexp_like(p_module,'^e:\w+:frm:\w+$') then regexp_substr(p_module,'^e:\w+:frm:(\w+$)',1,1,null,1) end form_name,
  case when regexp_like(p_module,'^e:\w+:wf:\w+$') then regexp_substr(p_module,'^e:\w+:wf:(\w+)$',1,1,null,1) end wf_item_type,
  case when regexp_like(p_module,'^e:\w*:bes:.+$') then regexp_substr(p_module,'^e:\w*:bes:(.+)$',1,1,null,1) end wf_event_name,
  case when p_module like 'XXEN_REPORT - %' then substr(p_module,15) end blitz_report,
  case when p_module like 'Disco%, %' then regexp_substr(p_module,'Disco\d+, ([^:]+)',1,1,null,1) end discoverer_user
  from
  dual
  ) x
  ) loop
    l_apps_module:=c.apps_module;
  end loop;
  if l_apps_module is null then
    l_module:=regexp_replace(p_module,'(.*)@(.*)(\(.*\))','\1');
    for c in (
    select
    fcpt.user_concurrent_program_name
    from
    fnd_concurrent_programs fcp,
    fnd_concurrent_programs_tl fcpt
    where
    fcp.concurrent_program_name=l_module and
    fcp.application_id=fcpt.application_id and
    fcp.concurrent_program_id=fcpt.concurrent_program_id and
    fcpt.language=p_userenv_lang and
    rownum=1
    ) loop
      l_apps_module:=c.user_concurrent_program_name;
    end loop;
  end if;
  if l_apps_module is null then
    for c in (
    select
    fcqt.user_concurrent_queue_name
    from
    fnd_concurrent_queues_tl fcqt
    where
    decode(l_module,'30','FNDICM',l_module)=fcqt.concurrent_queue_name and
    fcqt.language=p_userenv_lang and
    rownum=1
    ) loop
      l_apps_module:=c.user_concurrent_queue_name;
    end loop;
  end if;
  return coalesce(l_apps_module,l_module,regexp_replace(substr(p_program,instr(p_program,'(')),'\d','n'));
end module_name;

begin
  return module_name(p_module, userenv('lang'), p_program);
end module_name;


function responsibility(p_module in varchar2, p_action in varchar2) return varchar2 is
function responsibility(p_action in varchar2, p_userenv_lang in varchar2) return varchar2 result_cache is
l_responsibility fnd_responsibility_tl.responsibility_name%type;
l_action sys.v_$session.action%type:=substr(p_action,instr(p_action,'|')+1);
l_application_short_name sys.v_$session.action%type:=substr(l_action,1,instr(l_action,'/')-1);
l_responsibility_key sys.v_$session.action%type:=substr(l_action,instr(l_action,'/')+1);
begin
  if p_action like '%_/_%' then
    for c in (
    select
    frt.responsibility_name
    from
    fnd_application fa,
    fnd_responsibility fr,
    fnd_responsibility_tl frt
    where
    fr.responsibility_key=l_responsibility_key and
    fa.application_short_name=l_application_short_name and
    fa.application_id=fr.application_id and
    fr.application_id=frt.application_id and
    fr.responsibility_id=frt.responsibility_id and
    frt.language=p_userenv_lang
    ) loop
      l_responsibility:=c.responsibility_name;
    end loop;
    if l_responsibility is null then --older EBS versions were cutting the session action tagging in fnd_global.tag_db_session at 32char
      for c in (
      select
      frt.responsibility_name
      from
      fnd_application fa,
      fnd_responsibility fr,
      fnd_responsibility_tl frt
      where
      fr.responsibility_key like l_responsibility_key||'%' and
      fa.application_short_name=l_application_short_name and
      fa.application_id=fr.application_id and
      fr.application_id=frt.application_id and
      fr.responsibility_id=frt.responsibility_id and
      frt.language=p_userenv_lang
      ) loop
        l_responsibility:=c.responsibility_name;
      end loop;
    end if;
  end if;
  return l_responsibility;
end responsibility;

begin
  return case when p_module like 'Disco%, %:%' then substr(p_module,instr(p_module,':')+1) else responsibility(p_action, userenv('lang')) end;
end responsibility;


function user_name(p_user_name in varchar2) return varchar2 is
function user_name(p_user_name in varchar2, p_sysdate in date, p_show_description in varchar2) return varchar2 result_cache is
l_user_name varchar2(342):=p_user_name;
begin
  if p_show_description='Y' then
    for c in (
    select
    ' ('||x.description||')' description
    from
    (
    select
    fu.user_name,
    coalesce(
    trim(papf.first_name||' '||papf.last_name),
    fu.description,
    fu.email_address,
    papf.email_address
    ) description
    from
    fnd_user fu,
    (select papf.* from per_all_people_f papf where p_sysdate between papf.effective_start_date and papf.effective_end_date) papf
    where
    fu.user_name=p_user_name and
    fu.employee_id=papf.person_id(+)
    ) x
    where
    x.description is not null
    ) loop
      l_user_name:=l_user_name||c.description;
    end loop;
  end if;
  return l_user_name;
end user_name;

begin
  return user_name(p_user_name, trunc(sysdate), nvl(fnd_profile.value('XXEN_REPORT_SHOW_USER_DESCRIPTION'),'Y'));
end user_name;


function user_name(p_user_id in pls_integer, p_show_description in varchar2 default null) return varchar2 is
function user_name(p_user_id in pls_integer, p_sysdate in date, p_show_description in varchar2) return varchar2 result_cache is
l_user_name varchar2(342);
begin
  for c in (select fu.user_name from fnd_user fu where fu.user_id=p_user_id) loop
    l_user_name:=case when p_show_description='N' then c.user_name else xxen_util.user_name(c.user_name) end;
  end loop;
  return l_user_name;
end user_name;

begin
  return user_name(p_user_id, trunc(sysdate), nvl(p_show_description,fnd_profile.value('XXEN_REPORT_SHOW_USER_DESCRIPTION')));
end user_name;


function user_id(p_user_name in varchar2) return pls_integer result_cache is
begin
  for c in (select fu.user_id from fnd_user fu where fu.user_name=p_user_name) loop
    return c.user_id;
  end loop;
  return null;
end user_id;


function user_name(p_module in varchar2, p_action in varchar2, p_client_id in varchar2) return varchar2 result_cache is
l_user_name varchar2(342);
begin
  l_user_name:=user_name(p_client_id);
  if
  l_user_name is null and
  trim(translate(p_client_id,' 0123456789',' ')) is null and
  (p_action='Concurrent Request' or regexp_like(p_module,'^e:\w*:bes:.+$'))
  then
    for c in (
    select
    user_name(fcr.requested_by) user_name
    from
    fnd_concurrent_requests fcr
    where
    fcr.request_id=p_client_id
    ) loop
      l_user_name:=c.user_name;
    end loop;
  end if;
  return l_user_name;
end user_name;


function is_xml(p_clob in clob) return varchar2 is
l_dummy xmltype;
begin
   l_dummy:=xmltype(p_clob);
   return 'Y';
exception
  when others then
    return dbms_utility.format_error_stack||dbms_utility.format_error_backtrace;
end is_xml;


function ap_invoice_status(
p_invoice_id in number,
p_invoice_amount in number,
p_payment_status_flag in varchar2,
p_invoice_type_lookup_code in varchar2,
p_validation_request_id in number
) return varchar2 is
l_approval_status varchar2(30):=ap_invoices_utility_pkg.get_approval_status(p_invoice_id,p_invoice_amount,p_payment_status_flag,p_invoice_type_lookup_code);
begin
  --from APXINWKB -> inv_sum_folder_item_overflow.approval_status_display
  if l_approval_status in ('APPROVED','UNPAID') then
    for c in (select null from ap_payment_schedules_all apsa where apsa.invoice_id=p_invoice_id and apsa.checkrun_id is not null and rownum=1) loop
      l_approval_status:='SELECTED_FOR_PAYMENT';
    end loop;
  end if;
  if p_validation_request_id is not null then
    l_approval_status:='SELECTED_FOR_VALIDATION';
    for c in (
    select
    null
    from
    fnd_concurrent_requests fcr,
    fnd_concurrent_programs fcp
    where
    fcr.request_id=p_validation_request_id and
    fcr.concurrent_program_id=fcp.concurrent_program_id and
    fcp.application_id=200 and
    fcp.concurrent_program_name='APXIAWRE'
    ) loop
      l_approval_status:='SELECTED_FOR_APPROVAL';
    end loop;
  end if;
  return meaning(translate(l_approval_status,'_',' '),
  case when l_approval_status in ('AVAILABLE','FULL','UNAPPROVED','UNPAID','PERMANENT') then 'PREPAY STATUS' else 'NLS TRANSLATION' end,200);
end ap_invoice_status;


function ap_invoice_status(p_invoice_id in number) return varchar2 is
l_status varchar2(100);
begin
  for c in (
  select
  aia.invoice_amount,
  aia.payment_status_flag,
  aia.invoice_type_lookup_code,
  aia.validation_request_id
  from
  ap_invoices_all aia
  where
  aia.invoice_id=p_invoice_id
  ) loop
    l_status:=ap_invoice_status(p_invoice_id,c.invoice_amount,c.payment_status_flag,c.invoice_type_lookup_code,c.validation_request_id);
  end loop;
  return l_status;
end ap_invoice_status;


function wsh_next_step(
p_container_flag in wsh_delivery_details.container_flag%type,
p_released_status in wsh_delivery_details.released_status%type,
p_source_code in wsh_delivery_details.source_code%type,
p_inv_interfaced_flag in wsh_delivery_details.inv_interfaced_flag%type,
p_oe_interfaced_flag in wsh_delivery_details.oe_interfaced_flag%type,
p_client_id in number,
p_replenishment_status in varchar2,
p_move_order_line_id in wsh_delivery_details.move_order_line_id%type
) return varchar2 is
l_next_step fnd_lookup_values.meaning%type;
l_next_step_code varchar2(2);
begin
  if fnd_release.major_version=11 then
    l_next_step_code:=case
    when p_container_flag in ('Y','C') then 'NA'
    when p_released_status='C' then case when p_source_code='OE' and p_inv_interfaced_flag in ('X','Y') and (p_oe_interfaced_flag='Y' or p_oe_interfaced_flag='X') or p_source_code<>'OE' and p_oe_interfaced_flag in ('X','Y') then 'NA' else 'IT' end
    when p_released_status in ('B','R') then case when p_replenishment_status='R' then 'RC' else 'PR' end
    when p_released_status='S' then case when p_move_order_line_id is null then 'RX' else 'PC' end
    when p_released_status in ('X','Y') then 'SC'
    when p_released_status='D' then 'NA'
    when p_released_status='N' then 'PO'
    end;
  else
    execute immediate '
    begin
    :l_next_step_code:=case
    when :p_container_flag in (''Y'',''C'') then ''NA''
    when :p_released_status=''C'' then case when :p_source_code=''OE'' and :p_inv_interfaced_flag in (''X'',''Y'') and (:p_oe_interfaced_flag=''Y'' or :p_oe_interfaced_flag=''X'' and (wms_deploy.wms_deployment_mode=''D'' or wms_deploy.wms_deployment_mode=''L'' and :p_client_id is not null)) or :p_source_code<>''OE'' and :p_oe_interfaced_flag in (''X'',''Y'') then ''NA'' else ''IT'' end
    when :p_released_status in (''B'',''R'') then case when :p_replenishment_status=''R'' then ''RC'' else ''PR'' end
    when :p_released_status=''S'' then case when :p_move_order_line_id is null then ''RX'' else ''PC'' end
    when :p_released_status in (''X'',''Y'') then ''SC''
    when :p_released_status=''D'' then ''NA''
    when :p_released_status=''N'' then ''PO''
    end;
    end;
    ' using out l_next_step_code, p_container_flag, p_released_status, p_source_code, p_inv_interfaced_flag, p_oe_interfaced_flag, p_client_id, p_replenishment_status, p_move_order_line_id;
  end if;
  l_next_step:=meaning(l_next_step_code,'NEXT_STEP',665);
  return nvl(l_next_step,
  case l_next_step_code
  when 'IT' then 'Run Interfaces'
  when 'NA' then 'Not Applicable'
  when 'PC' then 'Transact Move Order'
  when 'PO' then 'Progress Order to Awaiting Shipping'
  when 'PR' then 'Pick Release'
  when 'RC' then 'Replenishment Complete'
  when 'RX' then 'Receive Crossdocked Supply'
  when 'SC' then 'Ship Confirm/Close Trip Stop'
  end
  );
end wsh_next_step;


function wsh_next_step(p_delivery_detail_id in number) return varchar2 is
type cur_type is ref cursor;
c_cur cur_type;
c_container_flag wsh_delivery_details.container_flag%type;
c_released_status wsh_delivery_details.released_status%type;
c_source_code wsh_delivery_details.source_code%type;
c_inv_interfaced_flag wsh_delivery_details.inv_interfaced_flag%type;
c_oe_interfaced_flag wsh_delivery_details.oe_interfaced_flag%type;
c_client_id number;
c_replenishment_status varchar2(1);
c_move_order_line_id wsh_delivery_details.move_order_line_id%type;
begin
  open c_cur for '
  select
  wdd.container_flag,
  wdd.released_status,
  wdd.source_code,
  wdd.inv_interfaced_flag,
  wdd.oe_interfaced_flag,
  '||case when fnd_release.major_version=11 then 'null' else 'wdd.client_id' end||',
  '||case when fnd_release.major_version=11 then 'null' else 'wdd.replenishment_status' end||',
  wdd.move_order_line_id
  from
  wsh_delivery_details wdd
  where
  wdd.delivery_detail_id=:p_delivery_detail_id
  ' using p_delivery_detail_id;
  loop
    fetch c_cur into
    c_container_flag,
    c_released_status,
    c_source_code,
    c_inv_interfaced_flag,
    c_oe_interfaced_flag,
    c_client_id,
    c_replenishment_status,
    c_move_order_line_id;
    exit when c_cur%notfound;
  end loop;
  close c_cur;

  return wsh_next_step(
  c_container_flag,
  c_released_status,
  c_source_code,
  c_inv_interfaced_flag,
  c_oe_interfaced_flag,
  c_client_id,
  c_replenishment_status,
  c_move_order_line_id
  );
end wsh_next_step;


function convert_time(p_date in date, p_server_to_client in boolean) return date is
l_client_timezone_code varchar2(50);
l_server_timezone_code varchar2(50);

function client_timezone_code(p_client_timezone_id in number) return varchar2 result_cache is
l_timezone_code varchar2(50);
begin
  for c in (select ftb.timezone_code from fnd_timezones_b ftb where ftb.upgrade_tz_id=p_client_timezone_id) loop
    l_timezone_code:=c.timezone_code;
  end loop;
  return l_timezone_code;
end client_timezone_code;

function server_timezone_code(p_server_timezone_id in number) return varchar2 result_cache is
l_timezone_code varchar2(50);
begin
  for c in (select ftb.timezone_code from fnd_timezones_b ftb where ftb.upgrade_tz_id=p_server_timezone_id) loop
    l_timezone_code:=c.timezone_code;
  end loop;
  return l_timezone_code;
end server_timezone_code;

function enable_timezone_conversion return boolean result_cache is
begin
  if fnd_profile.value('ENABLE_TIMEZONE_CONVERSIONS')='Y' then
    return true;
  else
    return false;
  end if;
end enable_timezone_conversion;

begin
  l_client_timezone_code:=client_timezone_code(fnd_profile.value('CLIENT_TIMEZONE_ID'));
  l_server_timezone_code:=server_timezone_code(fnd_profile.value('SERVER_TIMEZONE_ID'));
  if l_client_timezone_code<>l_server_timezone_code and enable_timezone_conversion then
    if p_server_to_client then
      return fnd_timezones_pvt.adjust_datetime(p_date, l_server_timezone_code, l_client_timezone_code);
    else
      return fnd_timezones_pvt.adjust_datetime(p_date, l_client_timezone_code, l_server_timezone_code);
    end if;
  else
    return p_date;
  end if;
end convert_time;


function client_time(p_date in date) return date is
begin
  return convert_time(p_date, true);
end client_time;


function server_time(p_date in date) return date is
begin
  return convert_time(p_date, false);
end server_time;


function canonical_to_displaydate(p_canonical_value in varchar2) return varchar2 is
begin
  return fnd_date.date_to_displaydate(fnd_date.canonical_to_date(p_canonical_value));
exception when others then
  return p_canonical_value;
end canonical_to_displaydate;


function canonical_to_displaydt(p_canonical_value in varchar2) return varchar2 is
begin
  return fnd_date.date_to_displaydt(fnd_date.canonical_to_date(p_canonical_value));
exception when others then
  return p_canonical_value;
end canonical_to_displaydt;


function application_name(p_application_short_name in varchar2) return varchar2 result_cache is
l_application_name varchar2(240);
begin
  for c in (select fav.application_name from fnd_application_vl fav where fav.application_short_name=decode(p_application_short_name,'AP','SQLAP','GL','SQLGL','FA','OFA',p_application_short_name)) loop
    l_application_name:=c.application_name;
  end loop;
  return nvl(l_application_name,meaning(upper(p_application_short_name),'XXEN_REPORT_APPLICATIONS',0));
end application_name;


function application_short_name_trans(p_application_short_name in varchar2) return varchar2 is
begin
  return case p_application_short_name when 'DUMMY' then null when 'SQLAP' then 'AP' when 'SQLGL' then 'GL' when 'OFA' then 'FA' else p_application_short_name end;
end application_short_name_trans;


function application_short_name(p_application_name in varchar2) return varchar2 result_cache is
l_application_short_name varchar2(50);
begin
  for c in (select fav.application_short_name from fnd_application_vl fav where fav.application_name=p_application_name) loop
    l_application_short_name:=c.application_short_name;
  end loop;
  return case when p_application_name='Blitz Report' then 'Blitz' else nvl(application_short_name_trans(l_application_short_name),lookup_code(p_application_name,'XXEN_REPORT_APPLICATIONS',0)) end;
end application_short_name;


function dis_eul_usage_count(p_eul in varchar2) return number is
function dis_eul_usage_count_(p_eul in varchar2, p_lov_access_history_days in pls_integer) return number result_cache is
l_count number;
begin
  execute immediate '
  select
  count(*) count
  from
  v$database vd,
  '||p_eul||'.eul5_qpp_stats eqs
  where
  eqs.qs_created_date>=case when vd.created>sysdate-500 then vd.created else sysdate end-nvl(:p_lov_access_history_days,90)
  ' into l_count using p_lov_access_history_days;
  return l_count;
end dis_eul_usage_count_;
begin
  return dis_eul_usage_count_(p_eul, fnd_profile.value('XXEN_REPORT_DISCOVERER_IMPORT_LOV_ACCESS_HISTORY_DAYS'));
end dis_eul_usage_count;


function dis_business_area(p_obj_id in number, p_eul in varchar2) return varchar2 is
l_business_area varchar2(4000);
begin
  execute immediate '
  select distinct
  listagg(eb.ba_name,'', '') within group (order by eb.ba_name) over (partition by ebol.bol_obj_id) business_area
  from
  '||p_eul||'.eul5_ba_obj_links ebol,
  '||p_eul||'.eul5_bas eb
  where
  ebol.bol_obj_id=:p_obj_id and
  ebol.bol_ba_id=eb.ba_id
  ' into l_business_area using p_obj_id;
  return l_business_area;
end dis_business_area;


function dis_folder_type(p_obj_type in varchar2) return varchar2 deterministic is
begin
  return case p_obj_type when 'SOBJ' then 'Standard' when 'COBJ' then 'Complex view' when 'CUO' then 'Custom SQL' else p_obj_type end;
end dis_folder_type;


function dis_item_type(p_exp_type in varchar2) return varchar2 deterministic is
begin
  return case p_exp_type when 'FIL' then 'Condition' when 'CI' then 'Calculated Item' when 'CO' then 'Item' when 'JP' then 'Join Predicate' else p_exp_type end;
end dis_item_type;


function dis_default_eul return varchar2 is
l_default_eul varchar2(30):=fnd_profile.value('XXEN_REPORT_DISCOVERER_DEFAULT_EUL');
begin
  if l_default_eul is null then
    for c in (
    select distinct
    max(lower(ao.owner)) keep (dense_rank last order by dis_eul_usage_count(ao.owner),ao.created) over () default_eul
    from
    all_objects ao
    where
    ao.object_type='TABLE' and
    ao.object_name='EUL5_QPP_STATS'
    ) loop
      l_default_eul:=c.default_eul;
    end loop;
  end if;
  return l_default_eul;
end dis_default_eul;


function dis_user(p_user_id in number, p_eul in varchar2) return varchar2 result_cache is
l_username varchar2(64);
begin
  execute immediate 'select eeu.eu_username from '||p_eul||'.eul5_eul_users eeu where eeu.eu_id=:p_user_id' into l_username using p_user_id;
  return l_username;
exception
  when no_data_found then
    return null;
end dis_user;


function dis_user_name(p_username in varchar2, p_show_description in varchar2 default null, p_eul in varchar2 default null) return varchar2 is
function dis_user_name_(p_username in varchar2, p_userenv_lang in varchar2, p_show_description in varchar2, p_eul in varchar2) return varchar2 result_cache is
l_user_name varchar2(342);
l_use_fnd_user boolean:=true;
begin
  if p_username like '#%#%' then
    for c in (
    select
    frt.responsibility_name
    from
    fnd_responsibility_tl frt
    where
    frt.application_id=substr(p_username,instr(p_username,'#',1,2)+1) and
    frt.responsibility_id=substr(p_username,2,instr(p_username,'#',1,2)-2) and
    frt.language=p_userenv_lang
    ) loop
      l_user_name:=c.responsibility_name;
    end loop;
  elsif p_username like '#%' then
    for d in (select null from xxen_discoverer_fnd_user xdfu where xdfu.eul=p_eul and rownum=1) loop --when running on Enginatics environments, use xxen_discoverer_fnd_user instead of fnd_user for workbook owner matching
      for c in (select xdfu.user_name from xxen_discoverer_fnd_user xdfu where xdfu.eul=p_eul and xdfu.user_id=to_number(substr(p_username,2))) loop
        l_user_name:=c.user_name;
      end loop;
      l_use_fnd_user:=false;
    end loop;
    if l_use_fnd_user then
      l_user_name:=user_name(to_number(substr(p_username,2)),p_show_description);
    end if;
  end if;
  return nvl(l_user_name,p_username);
end dis_user_name_;

begin
  return dis_user_name_(p_username, userenv('lang'), p_show_description, p_eul);
end dis_user_name;


function dis_user_name(p_user_id in number, p_eul in varchar2, p_show_description in varchar2 default null) return varchar2 result_cache is
begin
  return dis_user_name(dis_user(p_user_id, p_eul), p_show_description, p_eul);
end dis_user_name;


function dis_user_type(p_username in varchar2) return varchar2 result_cache is
begin
  return case
  when p_username like '#%#%' then 'Responsibility'
  when p_username like '#%' then 'User'
  else 'Database'
  end;
end dis_user_type;


function dis_user_type(p_user_id in number, p_eul in varchar2) return varchar2 result_cache is
begin
  return dis_user_type(dis_user(p_user_id, p_eul));
end dis_user_type;


function dis_folder_sql(p_object_id in number, p_eul in varchar2) return clob is
l_sql_chunk varchar2(32767);
l_text clob;
type cur_type is ref cursor;
l_cur cur_type;
begin
  open l_cur for 'select to_clob(eo.obj_object_sql1)||to_clob(eo.obj_object_sql2)||to_clob(eo.obj_object_sql3) sql_text from '||p_eul||'.eul5_objs eo where eo.obj_id=:p_object_id and eo.obj_object_sql1 is not null' using p_object_id;
  loop
    fetch l_cur into l_text;
    exit when l_cur%notfound;
  end loop;
  close l_cur;
  if l_text is null then
    open l_cur for '
    select
    es.seg_chunk1||es.seg_chunk2||es.seg_chunk3||es.seg_chunk4 sql_text
    from
    '||p_eul||'.eul5_segments es
    where
    es.seg_obj_id=:p_object_id and
    es.seg_seg_type=1 and
    es.seg_chunk1 is not null
    order by
    es.seg_sequence
    ' using p_object_id;
    loop
      fetch l_cur into l_sql_chunk;
      exit when l_cur%notfound;
      l_text:=l_text||l_sql_chunk;
    end loop;
    close l_cur;
  end if;
  return replace(l_text,chr(13)||chr(10),chr(10));
end dis_folder_sql;


function dis_folder_sql2(p_object_id in number, p_eul in varchar2) return clob is
l_text clob:=dis_folder_sql(p_object_id, p_eul);
begin
  l_text:=regexp_replace(l_text,'^\( SELECT .+? FROM ');
  l_text:=regexp_replace(remove_empty_lines(regexp_replace(trim(substr(l_text,1,length(l_text)-1)),'(\W)CUO'||p_object_id||'($|\W)','\1o'||p_object_id||'\2')),'(^|\W)apps\.','\1',1,0,'i');
  l_text:=regexp_replace(l_text,'^\((( )*\w)','('||chr(10)||'\1');
  return l_text;
end dis_folder_sql2;


function dis_folder_sql3(p_object_id in number, p_eul in varchar2) return clob is
begin
  return 'select * from '||dis_folder_sql2(p_object_id, p_eul);
end dis_folder_sql3;


function dis_lov_query(p_exp_id in pls_integer, p_eul in varchar2) return clob is
type cur_type is ref cursor;
l_cur cur_type;
l_text clob;
c_object_id pls_integer;
c_obj_type varchar2(10);
c_sobj_ext_table varchar2(128);
c_new_alias varchar2(100);
c_column_name varchar2(4000);
l_query_length pls_integer;
begin
  if p_exp_id is not null then
    open l_cur for '
    select
    x.it_obj_id,
    x.obj_type,
    x.sobj_ext_table,
    x.alias||case when xxen_api.is_reserved_word(x.alias)=''Y'' then ''x'' end new_alias,
    x.column_name
    from
    (
    select
    ee.it_obj_id,
    eo.obj_type,
    lower(eo.owner||nvl2(eo.owner,''.'',null)||eo.sobj_ext_table||nvl2(eo.obj_ext_db_link,''@''||eo.obj_ext_db_link,null)) sobj_ext_table,
    lower(replace(regexp_replace(nvl(eo.sobj_ext_table,xxen_report.space_to_underscore(eo.obj_name)),''([^_]{1})[^_]*'',''\1''),''_'')) alias,
    case when ee.exp_type=''CO'' then ''o''||ee.it_obj_id||''.''||xxen_xdo.column_name(
    case when ee.it_ext_column like ''%#1'' and ee.it_ext_column=upper(ee.it_ext_column) then substr(ee.it_ext_column,1,length(ee.it_ext_column)-2) else ee.it_ext_column end
    ) else
    xxen_api.dis_formula_sql(ee.exp_id,:p_eul,''Y'')
    end column_name
    from
    '||p_eul||'.eul5_expressions ee,
    (select xxen_xdo.owner(eo.obj_ext_owner,eo.sobj_ext_table) owner, eo.* from '||p_eul||'.eul5_objs eo) eo
    where
    ee.exp_id=:p_exp_id and
    ee.it_obj_id=eo.obj_id
    ) x
    ' using p_eul, p_exp_id;
    loop
      fetch l_cur into c_object_id, c_obj_type, c_sobj_ext_table, c_new_alias, c_column_name;
      exit when l_cur%notfound;
    end loop;
    close l_cur;
    if c_obj_type='SOBJ' then --Standard (view or table)
      l_text:=c_sobj_ext_table||' o'||c_object_id;
    else --Custom SQL or Complex view
      l_text:=dis_folder_sql2(c_object_id, p_eul);
      l_query_length:=length(l_text);
      l_text:=remove_empty_lines(xxen_report.clear_text_transform(
      p_text=>l_text,
      p_remove_comments=>case when l_query_length>32767 then 'all' else 'line' end,
      p_remove_whitespace=>case when l_query_length>32767 then true else false end,
      p_lowercase=>true
      ));
    end if;
    l_text:='select distinct'||chr(10)||c_column_name||' value,'||chr(10)||'null description'||chr(10)||'from'||chr(10)||l_text||chr(10)||'order by'||chr(10)||'value';
  end if;
  return replace(l_text,'o'||c_object_id,c_new_alias);
end dis_lov_query;


function dis_worksheet_sql(p_workbook_owner_name in varchar2, p_workbook_name in varchar2, p_worksheet_name in varchar2) return clob is
l_sql_text clob;
begin
  for c in (
  select
  ads.sql_string
  from
  ams_discoverer_sql ads
  where
  ads.workbook_owner_name=p_workbook_owner_name and
  ads.workbook_name=p_workbook_name and
  ads.worksheet_name=p_worksheet_name
  order by
  ads.sequence_order
  ) loop
    l_sql_text:=l_sql_text||c.sql_string;
  end loop;
  return replace(l_sql_text,chr(13)||chr(10),chr(10));
end dis_worksheet_sql;


function dis_folder_exists(p_eul varchar2) return varchar2 is
l_result varchar2(1);
type cur_type is ref cursor;
c_cur cur_type;
begin
  open c_cur for '
  select
  ''Y''
  from
  '||p_eul||'.eul5_qpp_stats eqs
  where
  rownum=1';
  loop
    fetch c_cur into l_result;
    exit when c_cur%notfound;
  end loop;
  close c_cur;
  return l_result;
exception
  when others then
    close c_cur;
    return null;
end dis_folder_exists;


function dis_qs_exp_ids(p_qs_id in number, p_eul in varchar2, p_type in varchar2 default null) return clob is
itmid clob;
startpt binary_integer:=1;
bmp long raw;
pos binary_integer:=0;
hexstring varchar2(10);
hexid binary_integer:=0;
decnibble1 number;
decnibble2 binary_integer;
decnibble3 binary_integer;
decnibble4 binary_integer;
decnibble5 binary_integer;
decnibble6 binary_integer;
decnibble7 binary_integer;
decnibble8 binary_integer;
decnibble9 binary_integer;
decnibble10 binary_integer;
hexchar varchar2(1);
expid number;
nibblezero boolean;
type it_type is table of varchar2(1);
itype it_type:=it_type('D','M','J','F');  --dimensions, measures, joins, filters
-- occasionally, due to a bug, the first 5 bytes of the string are not always populated with id of
-- the item so rather than go all the way down the string looking a every 5 bytes until it reaches
-- the end (a slow process) i count the number of empy stings i have found so far and when it
-- reaches the the value held in 'noemptyblocks'  it moves on to the next string
noemptyblks binary_integer:=10;
begin
  for i in 1..4 loop --loop through dimensions, measures, joins, filters
    if p_type is null or p_type='items' and i in (1,2) or p_type='joins' and i=3 or p_type='filters' and i=4 then
      hexid:=0;

      if i=1 then
        execute immediate 'select eqs.qs_dbmp0||eqs.qs_dbmp1||eqs.qs_dbmp2||eqs.qs_dbmp3||eqs.qs_dbmp4||eqs.qs_dbmp5||eqs.qs_dbmp6||eqs.qs_dbmp7 from '||p_eul||'.eul5_qpp_stats eqs where eqs.qs_id=:p_qs_id' into bmp using p_qs_id;
      elsif i=2 then
        execute immediate 'select eqs.qs_mbmp0||eqs.qs_mbmp1||eqs.qs_mbmp2||eqs.qs_mbmp3||eqs.qs_mbmp4||eqs.qs_mbmp5||eqs.qs_mbmp6||eqs.qs_mbmp7 from '||p_eul||'.eul5_qpp_stats eqs where eqs.qs_id=:p_qs_id' into bmp using p_qs_id;
      elsif i=3 then
        execute immediate 'select eqs.qs_jbmp0||eqs.qs_jbmp1||eqs.qs_jbmp2||eqs.qs_jbmp3||eqs.qs_jbmp4||eqs.qs_jbmp5||eqs.qs_jbmp6||eqs.qs_jbmp7 from '||p_eul||'.eul5_qpp_stats eqs where eqs.qs_id=:p_qs_id' into bmp using p_qs_id;
      else
        execute immediate 'select eqs.qs_fbmp0||eqs.qs_fbmp1||eqs.qs_fbmp2||eqs.qs_fbmp3||eqs.qs_fbmp4||eqs.qs_fbmp5||eqs.qs_fbmp6||eqs.qs_fbmp7 from '||p_eul||'.eul5_qpp_stats eqs where eqs.qs_id=:p_qs_id' into bmp using p_qs_id;
      end if;

      -- this bit takes a five byte chunk in the string.
      -- it then loops until it reaches the end of the string or it find no more values
      while hexid<>noemptyblks loop
        pos:=pos+10;
        if pos=4090 then
          hexid:=noemptyblks;
          startpt:=1;
          pos:=0;
        else
          hexstring:=nvl(substr(rawtohex(bmp),startpt,10),'0000000000');
          if hexstring='0000000000' then
            hexid:=hexid+1;
            decnibble1:=0;
            decnibble2:=0;
            decnibble3:=0;
            decnibble4:=0;
            decnibble5:=0;
            decnibble6:=0;
            decnibble7:=0;
            decnibble8:=0;
            decnibble9:=0;
            decnibble10:=0;
            nibblezero:=true;
            if hexid=noemptyblks then
              startpt:=1;
              pos:=0;
            end if;
          else -- converts hex nibble into decimal value.
            nibblezero:=false;
            hexchar:=substr(rawtohex(bmp),startpt,1);
            if hexchar='0' then decnibble1:=0;
            elsif hexchar='A' then decnibble1:=10;
            elsif hexchar='B' then decnibble1:=11;
            elsif hexchar='C' then decnibble1:=12;
            elsif hexchar='D' then decnibble1:=13;
            elsif hexchar='E' then decnibble1:=14;
            elsif hexchar='F' then decnibble1:=15;
            else decnibble1:=to_number(hexchar);
            end if;
            hexchar:=substr(rawtohex(bmp),startpt+1,1);
            if hexchar='0' then decnibble2:=0;
            elsif hexchar='A' then decnibble2:=10;
            elsif hexchar='B' then decnibble2:=11;
            elsif hexchar='C' then decnibble2:=12;
            elsif hexchar='D' then decnibble2:=13;
            elsif hexchar='E' then decnibble2:=14;
            elsif hexchar='F' then decnibble2:=15;
            else decnibble2:=to_number(hexchar);
            end if;
            hexchar:=substr(rawtohex(bmp),startpt+2,1);
            if hexchar='0' then decnibble3:=0;
            elsif hexchar='A' then decnibble3:=10;
            elsif hexchar='B' then decnibble3:=11;
            elsif hexchar='C' then decnibble3:=12;
            elsif hexchar='D' then decnibble3:=13;
            elsif hexchar='E' then decnibble3:=14;
            elsif hexchar='F' then decnibble3:=15;
            else decnibble3:=to_number(hexchar);
            end if;
            hexchar:=substr(rawtohex(bmp),startpt+3,1);
            if hexchar='0' then decnibble4:=0;
            elsif  hexchar='A' then decnibble4:=10;
            elsif hexchar='B' then decnibble4:=11;
            elsif hexchar='C' then decnibble4:=12;
            elsif hexchar='D' then decnibble4:=13;
            elsif hexchar='E' then decnibble4:=14;
            elsif hexchar='F' then decnibble4:=15;
            else decnibble4:=to_number(hexchar);
            end if;
            hexchar:=substr(rawtohex(bmp),startpt+4,1);
            if hexchar='0' then decnibble5:=0;
            elsif hexchar='A' then decnibble5:=10;
            elsif hexchar='B' then decnibble5:=11;
            elsif hexchar='C' then decnibble5:=12;
            elsif hexchar='D' then decnibble5:=13;
            elsif hexchar='E' then decnibble5:=14;
            elsif hexchar='F' then decnibble5:=15;
            else decnibble5:=to_number(hexchar );
            end if;
            hexchar:=substr(rawtohex(bmp),startpt+5,1);
            if hexchar='0' then decnibble6:=0;
            elsif hexchar='A' then decnibble6:=10;
            elsif hexchar='B' then decnibble6:=11;
            elsif hexchar='C' then decnibble6:=12;
            elsif hexchar='D' then decnibble6:=13;
            elsif hexchar='E' then decnibble6:=14;
            elsif hexchar='F' then decnibble6:=15;
            else decnibble6:=to_number(hexchar);
            end if;
            hexchar:=substr(rawtohex(bmp),startpt+6,1);
            if hexchar='0' then decnibble7:=0;
            elsif hexchar='A' then decnibble7:=10;
            elsif hexchar='B' then decnibble7:=11;
            elsif hexchar='C' then decnibble7:=12;
            elsif hexchar='D' then decnibble7:=13;
            elsif hexchar='E' then decnibble7:=14;
            elsif hexchar='F' then decnibble7:=15;
            else decnibble7:=to_number(hexchar);
            end if;
            hexchar:=substr(rawtohex(bmp),startpt+7,1);
            if hexchar='0' then decnibble8:=0;
            elsif hexchar='A' then decnibble8:=10;
            elsif hexchar='B' then decnibble8:=11;
            elsif hexchar='C' then decnibble8:=12;
            elsif hexchar='D' then decnibble8:=13;
            elsif hexchar='E' then decnibble8:=14;
            elsif hexchar='F' then decnibble8:=15;
            else decnibble8:=to_number(hexchar);
            end if;
            hexchar:=substr(rawtohex(bmp),startpt+8,1);
            if hexchar='0' then decnibble9:=0;
            elsif hexchar='A' then decnibble9:=10;
            elsif hexchar='B' then decnibble9:=11;
            elsif hexchar='C' then decnibble9:=12;
            elsif hexchar='D' then decnibble9:=13;
            elsif hexchar='E' then decnibble9:=14;
            elsif hexchar='F' then decnibble9:=15;
            else decnibble9:=to_number(hexchar);
            end if;
            hexchar:=substr(rawtohex(bmp),startpt+9,1);
            if hexchar='0' then decnibble10:=0;
            elsif hexchar='A' then decnibble10:=10;
            elsif hexchar='B' then decnibble10:=11;
            elsif hexchar='C' then decnibble10:=12;
            elsif hexchar='D' then decnibble10:=13;
            elsif hexchar='E' then decnibble10:=14;
            elsif hexchar='F' then decnibble10:=15;
            else decnibble10:=to_number(hexchar);
            end if;

            -- off set the nibble by one byte, then calculate the item id
            if nibblezero=false then
              decnibble1:=decnibble1*2;
              if decnibble2>7 then
                decnibble1:=decnibble1+1;
                decnibble2:=decnibble2-8;
              end if;
              decnibble1:=decnibble1*268435456;
              decnibble2:=decnibble2*2;
              if decnibble3>7 then
                decnibble2:=decnibble2+1;
                decnibble3:=decnibble3-8;
              end if;
              decnibble2:=decnibble2*16777216;
              decnibble3:=decnibble3*2;
              if decnibble4>7 then
                decnibble3:=decnibble3+1;
                decnibble4:=decnibble4-8;
              end if;
              decnibble3:=decnibble3*1048576;
              decnibble4:=decnibble4*2;
              if decnibble5>7 then
                decnibble4:=decnibble4+1;
                decnibble5:=decnibble5-8;
              end if;
              decnibble4:=decnibble4*65536;
              decnibble5:=decnibble5*2;
              if decnibble6>7 then
                decnibble5:=decnibble5+1;
                decnibble6:=decnibble6-8;
              end if;
              decnibble5:=decnibble5*4096;
              decnibble6:=decnibble6*2;
              if decnibble7>7 then
                decnibble6:=decnibble6+1;
                decnibble7:=decnibble7-8;
              end if;
              decnibble6:=decnibble6*256;
              decnibble7:=decnibble7*2;
              if decnibble8>7 then
                decnibble7:=decnibble7+1;
                decnibble8:=decnibble8-8;
              end if;
              decnibble7:=decnibble7*16;
              decnibble8:=decnibble8*2;
              if decnibble9>7 then
                decnibble8:=decnibble8+1;
                decnibble9:=decnibble9-8;
              end if;
              if decnibble9>0 then
                decnibble9:=(decnibble9-2)*8;
              end if;
              decnibble10:=decnibble9+(decnibble10/2);
              expid:=decnibble1+decnibble2+decnibble3+decnibble4+decnibble5+decnibble6+decnibble7+decnibble8;
            end if;
          end if;
        end if;
        startpt:=pos+1;
        if nibblezero=false then
          itmid:=itmid||case when p_type is null then itype(i) end||expid||',';
        end if;
      end loop;
    end if;
  end loop;
  return itmid;
end dis_qs_exp_ids;


function dis_obj_type(p_obj_id in varchar2, p_eul in varchar2) return varchar2 result_cache is
type cur_type is ref cursor;
l_cur cur_type;
c_obj_type varchar2(10);
begin
  open l_cur for 'select eo.obj_type from '||p_eul||'.eul5_objs eo where eo.obj_id=:p_obj_id' using p_obj_id;
  loop
    fetch l_cur into c_obj_type;
    exit when l_cur%notfound;
  end loop;
  close l_cur;
  return c_obj_type;
end dis_obj_type;


function dis_obj_id(p_object_key in varchar2, p_eul in varchar2) return number result_cache is
type cur_type is ref cursor;
l_cur cur_type;
c_obj_id number;
begin
  open l_cur for 'select eo.obj_id from '||p_eul||'.eul5_objs eo where eo.obj_developer_key=:p_object_key' using p_object_key;
  loop
    fetch l_cur into c_obj_id;
    exit when l_cur%notfound;
  end loop;
  close l_cur;
  return c_obj_id;
end dis_obj_id;


function dis_exp_id(p_object_key in varchar2, p_item_name in varchar2, p_eul in varchar2) return pls_integer result_cache is
type cur_type is ref cursor;
l_cur cur_type;
c_exp_id pls_integer;
begin
  open l_cur for 'select ee.exp_id from '||p_eul||'.eul5_objs eo, '||p_eul||'.eul5_expressions ee where eo.obj_developer_key=:p_object_key and eo.obj_id=ee.it_obj_id and ee.exp_name=:p_item_name' using p_object_key, p_item_name;
  loop
    fetch l_cur into c_exp_id;
    exit when l_cur%notfound;
  end loop;
  close l_cur;
  return c_exp_id;
end dis_exp_id;


function dis_exp_data_type(p_object_key in varchar2, p_item_name in varchar2, p_eul in varchar2) return varchar2 result_cache is
type cur_type is ref cursor;
l_cur cur_type;
c_data_type varchar2(6);
begin
  open l_cur for 'select decode(ee.exp_data_type,2,''Number'',4,''Date'',''Char'') data_type from '||p_eul||'.eul5_objs eo, '||p_eul||'.eul5_expressions ee where eo.obj_developer_key=:p_object_key and eo.obj_id=ee.it_obj_id and ee.exp_name=:p_item_name' using p_object_key, p_item_name;
  loop
    fetch l_cur into c_data_type;
    exit when l_cur%notfound;
  end loop;
  close l_cur;
  return c_data_type;
end dis_exp_data_type;


function compile_designator(p_org_id in pls_integer) return varchar2 is
function compile_designator(p_org_id in pls_integer, p_mrp_default_plan in varchar2, p_sysdate in date) return varchar2 result_cache is
l_plan varchar2(10);
begin
  for c in (
  select distinct
  min(mpsv.compile_designator) keep (dense_rank first order by decode(mpsv.compile_designator,p_mrp_default_plan,1,2)) over (partition by mpsv.planned_organization) compile_designator
  from
  mrp_plans_sc_v mpsv
  where
  mpsv.data_completion_date is not null and
  mpsv.planned_organization=p_org_id and
  nvl(mpsv.plan_type,mpsv.curr_plan_type)=1 and
  nvl(mpsv.disable_date,p_sysdate)>=p_sysdate
  ) loop
    l_plan:=c.compile_designator;
  end loop;
  return l_plan;
end compile_designator;
begin
  return compile_designator(p_org_id,fnd_profile.value('MRP_DEFAULT_PLAN'),trunc(sysdate));
end compile_designator;


function calendar_date_offset(p_date in date, p_calendar_code in varchar2, p_offset_days in number default 0, p_calendar_exception_set_id in number default -1) return date is
l_date date;
begin
  if p_offset_days>=0 then
    for c in (
    select
    bcd1.calendar_date
    from
    bom_calendar_dates bcd0,
    bom_calendar_dates bcd1
    where
    bcd0.calendar_date=trunc(p_date) and
    nvl(bcd0.seq_num,bcd0.next_seq_num)+ceil(p_offset_days)=bcd1.seq_num and
    bcd0.calendar_code=p_calendar_code and
    bcd1.calendar_code=p_calendar_code and
    bcd0.exception_set_id=p_calendar_exception_set_id and
    bcd1.exception_set_id=p_calendar_exception_set_id
    ) loop
      l_date:=c.calendar_date;
    end loop;
  elsif p_offset_days<0 then
    for c in (
    select
    bcd1.calendar_date
    from
    bom_calendar_dates bcd0,
    bom_calendar_dates bcd1
    where
    bcd0.calendar_date=trunc(p_date) and
    nvl(bcd0.seq_num,bcd0.prior_seq_num)+floor(p_offset_days)=bcd1.seq_num and
    bcd0.calendar_code=p_calendar_code and
    bcd1.calendar_code=p_calendar_code and
    bcd0.exception_set_id=p_calendar_exception_set_id and
    bcd1.exception_set_id=p_calendar_exception_set_id
    ) loop
      l_date:=c.calendar_date;
    end loop;
  end if;
  return l_date;
end calendar_date_offset;


function sequence_nextval(p_sequence_name in varchar2) return number is
l_value number;
begin
  execute immediate 'begin :l_value:='||p_sequence_name||'.nextval; end;' using out l_value;
  return l_value;
end sequence_nextval;


function bcp47_language(p_language_code in varchar2) return varchar result_cache is
begin
  if    p_language_code='ESM' then return 'es-MX';
  elsif p_language_code='FRC' then return 'fr-CA';
  elsif p_language_code='GB' then return 'en-GB';
  elsif p_language_code='PTB' then return 'pt-BR';
  elsif p_language_code='ZHS' then return 'zh-Hans';
  elsif p_language_code='ZHT' then return 'zh-Hant';
  end if;
  for c in (select lower(fl.iso_language) bcp47_language from fnd_languages fl where fl.language_code=p_language_code) loop
    return c.bcp47_language;
  end loop;
end bcp47_language;


function geolocation(p_service_url in varchar2, p_ip_address in varchar2, p_path in varchar2, p_wallet_path in varchar2 default null) return varchar2 result_cache is
l_text varchar2(32767);
l_value varchar2(100);
function http_response(p_url in varchar2, p_wallet_path in varchar2) return varchar2 result_cache is
l_http_request utl_http.req;
l_http_response utl_http.resp;
l_text0 varchar2(32767);
begin
  utl_http.set_body_charset('UTF-8');
  if p_wallet_path is not null then --If using HTTPS, open the wallet with the trusted root certificate.
    utl_http.set_wallet('file:'||p_wallet_path); --Setting a path for a wallet containing geolocation API site root certificate
  end if;
  l_http_request:=utl_http.begin_request(p_url); --Make a HTTP request and get the response
  l_http_response:=utl_http.get_response(l_http_request);
  loop --Loop through the response and get the geolocation information
    utl_http.read_text(l_http_response,l_text0,32766);
    l_text:=l_text0;
  end loop;
exception --The above request ends in an exception once it finishes reading all the information
  when utl_http.end_of_body then --So when it occurs, just return the obtained information
    utl_http.end_response(l_http_response);
    return l_text;
end http_response;
begin
  if p_ip_address is not null then
    l_text:=http_response(p_service_url||p_ip_address, p_wallet_path);
    if l_text like '<%' then
      execute immediate 'select x.value from xmltable('''||substr(p_path,1,instr(p_path,'/',-1)-1)||''' passing xmltype(:l_text) columns value varchar2(100) path '''||substr(p_path,instr(p_path,'/',-1)+1)||''') x where rownum=1'
      into l_value using l_text;
    elsif l_text like '{%' then
      execute immediate 'select x.* from json_table(:l_text,''$'' columns ('||p_path||' varchar2(4000))) x where rownum=1'
      into l_value using l_text;
    end if;
  end if;
  return l_value;
end geolocation;


function parameter_value(p_parameter_name in varchar2 default null, p_parameter_bind in varchar2 default null) return varchar2 is
l_run_id number:=xxen_xdo.run_id;
l_value varchar2(32767);
begin
  for c in (
  select
  dbms_lob.substr(clob_substrb(xrrpv.value,4000,1)) value
  from
  xxen_report_run_param_values xrrpv,
  xxen_report_parameters xrp,
  xxen_report_parameters_tl xrpt
  where
  xrrpv.run_id=l_run_id and
  xrrpv.parameter_id=xrp.parameter_id and
  xrrpv.parameter_id=xrpt.parameter_id and
  xrpt.language='US' and
  (xrpt.parameter_name=p_parameter_name or xxen_api.bindvar_name(xrp.parameter_id)=':'||p_parameter_bind)
  order by
  value
  ) loop
    l_value:=case when l_value not like '<multiple_values>%' then '<multiple_values>' end||l_value||case when l_value is not null then ';' end||c.value;
  end loop;
  return l_value;
end parameter_value;


function orig_order_line_id(p_split_from_line_id in number) return number is
l_orig_line_id number;
begin
  for c in (
  select
  decode(connect_by_isleaf,1,oola2.line_id) orig_line_id
  from
  oe_order_lines_all oola2
  where
  decode(connect_by_isleaf,1,oola2.line_id) is not null
  connect by prior oola2.split_from_line_id=oola2.line_id
  start with p_split_from_line_id=oola2.line_id
  ) loop
    l_orig_line_id:=c.orig_line_id;
  end loop;
  return l_orig_line_id;
end orig_order_line_id;


function default_ledger return varchar2 is
l_result varchar2(30);
type cur_type is ref cursor;
c_cur cur_type;
begin
  open c_cur for '
  select
  z.name
  from
  (
  select
  y.*,
  count(*) over () count
  from
  (
  select
  x.*,
  min(x.priority) over () min_priority
  from
  (
  select
  gl.name,
  decode(gl.ledger_category_code,''PRIMARY'',1,''SECONDARY'',2,''ALC'',3,''NONE'',4)-decode(gl.'||case when fnd_release.major_version=11 then 'set_of_books_id' else 'ledger_id' end||',(select hou.set_of_books_id from hr_operating_units hou where hou.name=xxen_util.default_operating_unit and hou.business_group_id=fnd_global.per_business_group_id),0.1,0) priority
  from
  '||case when fnd_release.major_version=11 then 'xxen_gl_ledgers_v gl
  where
  gl.ledger_id=fnd_profile.value(''GL_SET_OF_BKS_ID'')' --11i has no data access sets: one set of books per GL responsibility; the GL_ACCESS_SET_ID profile does not exist on 11i
  else 'gl_ledgers gl
  where
  gl.ledger_id in (select nvl(glsnav.ledger_id,gasna.ledger_id) from gl_access_set_norm_assign gasna, gl_ledger_set_norm_assign_v glsnav where gasna.access_set_id=fnd_profile.value(''GL_ACCESS_SET_ID'') and gasna.ledger_id=glsnav.ledger_set_id(+))'
  end||'
  ) x
  ) y
  where
  y.priority=y.min_priority
  ) z
  where
  z.count=1';
  loop
    fetch c_cur into l_result;
    exit when c_cur%notfound;
  end loop;
  close c_cur;
  return l_result;
end default_ledger;


function default_operating_unit return varchar2 is
begin
  for c in (
  select
  x.name
  from
  (
  select
  count(*) over () count,
  hou.name
  from
  hr_operating_units hou
  where
  sysdate between hou.date_from and nvl(hou.date_to,sysdate) and
  hou.organization_id in (
  select mgoat.organization_id from mo_glob_org_access_tmp mgoat where mgoat.organization_id=nvl(fnd_profile.value('DEFAULT_ORG_ID'),mgoat.organization_id) union
  select fnd_global.org_id from dual where fnd_release.major_version=11
  )
  ) x
  where
  x.count=1
  ) loop
    return c.name;
  end loop;
  return null;
end default_operating_unit;


function previous_parameter_value(p_parameter_id in pls_integer) return varchar2 is
begin
  for c in (
  select
  dbms_lob.substr(xxen_util.clob_substrb(xrrpv.value,4000,1)) value
  from
  (
  select
  max(xrr.run_id) run_id
  from
  xxen_report_parameters xrp,
  xxen_report_runs xrr
  where
  xrp.parameter_id=p_parameter_id and
  xrp.report_id=xrr.report_id and
  xrr.responsibility_application_id=fnd_global.resp_appl_id and
  xrr.responsibility_id=fnd_global.resp_id and
  xrr.created_by=fnd_global.user_id and
  xrr.creation_date>sysdate-60
  ) xrr,
  xxen_report_run_param_values xrrpv
  where
  xrr.run_id=xrrpv.run_id and
  xrrpv.parameter_id=p_parameter_id
  ) loop
    return c.value;
  end loop;
  return null;
end previous_parameter_value;


function dff_columns(
p_table_name in varchar2,
p_table_alias in varchar2 default null,
p_descr_flex_context_code in varchar2 default null,
p_column_name_prefix in varchar2 default null,
p_prefix in varchar2 default null,
p_hide_column_name in varchar2 default null,
p_row_id in varchar2 default null,
p_regional_localization in varchar2 default null,
p_org_id in number default null,
p_display_mode in varchar2 default null,
p_scalar_subquery in varchar2 default 'Y'
) return clob is
l_value_text varchar2(32767);
l_text clob;
begin
  for c in (
  select
  rownum,
  u.*
  from
  (
  select
  z.context_column_,
  case when z.is_case='Y' and z.sort_order=min(z.sort_order) over (partition by z.name_text) then 'case ' end||
  z.value_text||
  case when z.is_case='Y' and z.sort_order=max(z.sort_order) over (partition by z.name_text) then 'end ' end value_text,
  case when z.sort_order=max(z.sort_order) over (partition by z.name_text) then name_text end name_text,
  case when z.sort_order=max(z.sort_order) over (partition by z.name_text) then z.has_description end has_description
  from
  (
  select distinct
  nvl(p_prefix,case when p_hide_column_name='Y' then y.context_column else '(select fdfcv.descriptive_flex_context_name from fnd_descr_flex_contexts_vl fdfcv where '||y.context_column||'=fdfcv.descriptive_flex_context_code and fdfcv.application_id='||y.application_id||' and fdfcv.descriptive_flexfield_name='''||y.descriptive_flexfield_name||''')' end||' ')||case when nvl(p_hide_column_name,'N')='N' then '"'||substrb(p_column_name_prefix||'DFF Context',1,xxen_report.max_column_length)||'"' end||','||chr(10) context_column_,
  nvl2(y.descriptive_flex_context_code,
  'when '||y.context_column||case
  when count(distinct y.descriptive_flex_context_code) over (partition by y.form_left_prompt__,y.value_text)>1 then ' in ('||listagg(''''||y.descriptive_flex_context_code||'''',',') within group (order by y.descriptive_flex_context_code) over (partition by y.form_left_prompt__,y.value_text)||')'
  else '='''||y.descriptive_flex_context_code||''''
  end||' then ',
  nvl2(y.is_case,'else ',null))
  ||y.value_text||' ' value_text,
  y.form_left_prompt__ name_text,
  min(y.sort_order) over (partition by y.form_left_prompt__,y.value_text) sort_order,
  y.is_case,
  max(y.has_description) over (partition by y.form_left_prompt__) has_description
  from
  (
  select
  decode(x.has_lov,'Y',case when nvl(p_scalar_subquery,'Y')='Y' then '(select ' end||'xxen_util.display_flexfield_value('||x.application_id||','''||x.descriptive_flexfield_name||''',nvl('||x.table_alias||x.context_column_name||',''Global Data Elements''),'''||x.application_column_name||''','||x.table_alias||nvl(p_row_id,'rowid')||',')
  ||x.table_alias||lower(x.application_column_name)||
  decode(x.has_lov,'Y',case when p_display_mode='C' then ',p_display_mode=>''C''' end||')'||case when nvl(p_scalar_subquery,'Y')='Y' then ' from dual)' end) value_text,
  x.table_alias,
  row_number() over (order by
  case when x.descriptive_flex_context_count>1 then 1 else 2 end,
  case when x.descriptive_flex_context_count>1 then x.min_column_seq_num end,
  case when x.descriptive_flex_context_count>1 then x.form_left_prompt__ end,
  case when x.descriptive_flex_context_count>1 then x.descriptive_flex_context_code end,
  x.descriptive_flex_context_code nulls first,
  x.column_seq_num) sort_order,
  x.application_id,
  x.descriptive_flexfield_name,
  x.table_alias||x.context_column_name context_column,
  x.descriptive_flex_context_code,
  x.has_lov,
  x.has_description,
  x.application_column_name,
  x.form_left_prompt__,
  x.is_case
  from
  (
  select
  nvl(p_table_alias,replace(regexp_replace(p_table_name,'([^_]{1})[^_]*','\1'),'_'))||'.' table_alias,
  fdfcuv.application_id,
  fdfcuv.descriptive_flexfield_name,
  lower(fdf.context_column_name) context_column_name,
  case when fdfcuv.descriptive_flex_context_code<>'Global Data Elements' then replace(fdfc.descriptive_flex_context_code,'''','''''') end descriptive_flex_context_code,
  count(distinct fdfc.descriptive_flex_context_code) over (partition by fdfcuv.form_left_prompt__) descriptive_flex_context_count,
  min(fdfcuv.column_seq_num) over (partition by fdfcuv.form_left_prompt__) min_column_seq_num,
  case when ffvs.validation_type in ('D','I','X','Y','F') then 'Y' end has_lov,
  case
  when ffvs.validation_type in ('D','I') and exists (select null from fnd_flex_values_vl ffvv where ffvv.flex_value_set_id=ffvs.flex_value_set_id and ffvv.description is not null and rownum=1) then 'Y'
  when ffvs.validation_type='F' and exists (select null from fnd_flex_validation_tables ffvt where ffvt.flex_value_set_id=ffvs.flex_value_set_id and ffvt.meaning_column_name is not null and ffvt.meaning_column_name<>ffvt.value_column_name) then 'Y'
  end has_description,
  fdfcuv.column_seq_num,
  fdfcuv.application_column_name,
  fdfcuv.form_left_prompt__,
  case when count(*) over (partition by fdfcuv.form_left_prompt__)>1 or fdfcuv.descriptive_flex_context_code<>'Global Data Elements' then 'Y' end is_case
  from
  fnd_descriptive_flexs fdf,
  fnd_descr_flex_contexts fdfc,
  (
  select
  xxen_xdo.column_name(
  case
  when fdfcuv.row_count=1 then fdfcuv.form_left_prompt_
  else substrb(fdfcuv.form_left_prompt_,1,xxen_report.max_column_length-length(fdfcuv.row_count))||fdfcuv.row_number
  end) form_left_prompt__,
  fdfcuv.*
  from
  (
  select
  row_number() over (partition by fdfcuv.application_id,fdfcuv.descriptive_flexfield_name,fdfcuv.descriptive_flex_context_code,fdfcuv.form_left_prompt_ order by fdfcuv.column_seq_num) row_number,
  count(*) over (partition by fdfcuv.application_id,fdfcuv.descriptive_flexfield_name,fdfcuv.descriptive_flex_context_code,fdfcuv.form_left_prompt_) row_count,
  fdfcuv.*
  from
  (
  select
  substrb(xxen_util.init_cap(replace(p_column_name_prefix||fdfcuv.form_left_prompt,'"')),1,xxen_report.max_column_length) form_left_prompt_,
  fdfcuv.*
  from
  fnd_descr_flex_col_usage_vl fdfcuv
  where
  fdfcuv.application_column_name like 'ATTRIBUTE%' and
  fdfcuv.enabled_flag='Y' and
  p_regional_localization is null
  $if $$is_11i is null $then
  union all
  select
  substrb(xxen_util.init_cap(replace(p_column_name_prefix||fdfcuv.form_left_prompt,'"')),1,xxen_report.max_column_length) form_left_prompt_,
  fdfcuv.*
  from
  fnd_descr_flex_col_usage_vl fdfcuv
  where
  regexp_like(fdfcuv.application_column_name, '^GLOBAL.*ATTRIBUTE') and
  fdfcuv.application_id=7003 and
  fdfcuv.descriptive_flex_context_code like '%.'||(
  select
  hla.country
  from
  hr_operating_units hou,
  xle_entity_profiles xep,
  xle_registrations xr,
  hr_locations_all hla
  where
  (hou.name=xxen_util.default_operating_unit or hou.organization_id=p_org_id) and
  hou.default_legal_context_id=xep.legal_entity_id and
  xep.legal_entity_id=xr.source_id and
  xr.source_table='XLE_ENTITY_PROFILES' and
  xr.identifying_flag='Y' and
  xr.location_id=hla.location_id and
  rownum=1
  )||'.%' and
  p_regional_localization='Y' and
  fdfcuv.enabled_flag='Y' and
  fdfcuv.display_flag='Y'
  $end
  ) fdfcuv
  ) fdfcuv
  ) fdfcuv,
  fnd_flex_value_sets ffvs
  where
  fdf.application_table_name=upper(p_table_name) and
  (nvl(p_descr_flex_context_code,'All')='All' or fdfc.descriptive_flex_context_code=p_descr_flex_context_code) and
  fdf.application_id=fdfc.application_id and
  fdf.descriptive_flexfield_name=fdfc.descriptive_flexfield_name and
  fdfc.enabled_flag='Y' and
  fdfc.application_id=fdfcuv.application_id and
  fdfc.descriptive_flexfield_name=fdfcuv.descriptive_flexfield_name and
  fdfc.descriptive_flex_context_code=fdfcuv.descriptive_flex_context_code and
  fdfcuv.flex_value_set_id=ffvs.flex_value_set_id(+)
  ) x
  ) y
  order by sort_order
  ) z
  order by
  z.sort_order
  ) u
  where
  p_prefix is null or u.name_text is not null
  ) loop
    if c.rownum=1 then
      l_text:=c.context_column_;
    end if;
    l_value_text:=l_value_text||nvl(p_prefix,c.value_text);
    if c.name_text is not null then
      l_text:=rtrim(l_text||l_value_text||case when nvl(p_hide_column_name,'N')='N' then c.name_text end)||','||chr(10);
      if p_display_mode='S' and c.has_description='Y' then
        if p_prefix is not null then
          l_text:=l_text||rtrim(p_prefix||case when nvl(p_hide_column_name,'N')='N' then substrb(substr(c.name_text,1,length(c.name_text)-1)||' Descr',1,xxen_report.max_column_length+1)||'"' end)||','||chr(10);
        elsif instr(l_value_text,'xxen_util.display_flexfield_value(')>0 then
          l_text:=l_text||rtrim(regexp_replace(l_value_text,'(\w*attribute\d+)\)','\1,p_display_mode=>''D'')')||
          case when nvl(p_hide_column_name,'N')='N' then substrb(substr(c.name_text,1,length(c.name_text)-1)||' Descr',1,xxen_report.max_column_length+1)||'"' end)||','||chr(10);
        end if;
      end if;
      l_value_text:=null;
    end if;
  end loop;
  return l_text;
end dff_columns;


function item_category_columns(p_category_set_name in varchar2, p_table_alias in varchar2 default 'msiv', p_item_id_column in varchar2 default 'inventory_item_id', p_org_id_column in varchar2 default 'organization_id', p_column_name_prefix in varchar2 default null) return clob is
l_text clob;
begin
  for c in (
  select x.* from (
  select
  '(select min(mcb.'||lower(fifsv.application_column_name)||') keep (dense_rank first order by mic.category_id) from mtl_item_categories mic, mtl_categories_b mcb where mic.category_set_id='||mcsv.category_set_id||' and '||p_table_alias||'.'||p_org_id_column||'=mic.organization_id and '||p_table_alias||'.'||p_item_id_column||'=mic.inventory_item_id and mic.category_id=mcb.category_id) "'||substrb(p_column_name_prefix||fifsv.form_left_prompt_,1,xxen_report.max_column_length)||'",' sql_text
  from
  mtl_category_sets_vl mcsv,
  (select xxen_util.init_cap(replace(fifsv.form_left_prompt,'"','''''')) form_left_prompt_, fifsv.* from fnd_id_flex_segments_vl fifsv) fifsv
  where
  mcsv.category_set_name=p_category_set_name and
  mcsv.structure_id=fifsv.id_flex_num and
  fifsv.application_id=401 and
  fifsv.id_flex_code='MCAT' and
  fifsv.enabled_flag='Y'
  order by
  fifsv.id_flex_num,
  fifsv.segment_num
  ) x
  union all
  select
  '(select min(mct.description) keep (dense_rank first order by mic.category_id) from mtl_item_categories mic, mtl_categories_tl mct where mic.category_set_id='||mcsv.category_set_id||' and '||p_table_alias||'.'||p_org_id_column||'=mic.organization_id and '||p_table_alias||'.'||p_item_id_column||'=mic.inventory_item_id and mic.category_id=mct.category_id and mct.language=userenv(''lang'')) "'||substrb(p_column_name_prefix||mcsv.category_set_name||' '||xxen_report.parameter_translation('Description'),1,xxen_report.max_column_length)||'",' sql_text
  from
  mtl_category_sets_vl mcsv
  where
  mcsv.category_set_name=p_category_set_name
  ) loop
    l_text:=l_text||case when l_text is not null then chr(10) end||c.sql_text;
  end loop;
  return l_text;
end item_category_columns;


function wait_for_request(p_conc_request_id in number, x_status out varchar2, x_message out varchar2) return varchar2 is
  l_phase varchar2(50);
  l_dev_status varchar2(50);
  l_dev_phase varchar2(50);
  l_req_return_status boolean;
begin
  l_req_return_status:=fnd_concurrent.wait_for_request(
  request_id=>p_conc_request_id,
  interval =>0.5,
  phase=>l_phase,
  status=>x_status,
  dev_phase=>l_dev_phase,
  dev_status=>l_dev_status,
  message=>x_message
  );
  if l_dev_phase='COMPLETE' and l_dev_status in ('NORMAL','WARNING') then
    return 'Success';
  else
    return 'Error';
  end if;
end wait_for_request;


function functional_currency_code(p_ledger_name in varchar2) return varchar2 is
l_functional_currency_code varchar2(15);
begin
  if fnd_release.major_version=11 then
    execute immediate 'select gsob.currency_code from gl_sets_of_books gsob where gsob.name=:p_ledger_name' into l_functional_currency_code using p_ledger_name;
  else
    execute immediate 'select gl.currency_code from gl_ledgers gl where gl.name=:p_ledger_name' into l_functional_currency_code using p_ledger_name;
  end if;
  return l_functional_currency_code;
end functional_currency_code;


function latest_open_period(p_ledger_name in varchar2) return varchar2 is
l_latest_open_period varchar2(15);
begin
  if fnd_release.major_version=11 then
    execute immediate '
    select
    max(gps.period_name) keep (dense_rank last order by gps.effective_period_num) period_name
    from
    gl_period_statuses gps
    where
    gps.set_of_books_id=(select gsob.set_of_books_id from gl_sets_of_books gsob where gsob.name=:p_ledger_name) and
    gps.application_id=101 and
    gps.closing_status in (''P'',''C'',''O'')' into l_latest_open_period using p_ledger_name;
  else
    execute immediate '
    select
    max(gps.period_name) keep (dense_rank last order by gps.effective_period_num) period_name
    from
    gl_period_statuses gps
    where
    gps.ledger_id=(select gl.ledger_id from gl_ledgers gl where gl.name=:p_ledger_name) and
    gps.application_id=101 and
    gps.closing_status in (''P'',''C'',''O'')' into l_latest_open_period using p_ledger_name;
  end if;
  return l_latest_open_period;
end latest_open_period;


function segment_name(p_ledger_name in varchar2, p_segment_prop_value in varchar2, p_segment_num in number) return varchar2 is
l_segment_name varchar2(30);
l_coa_id_query varchar2(200):=case when fnd_release.major_version=11 then '(select gsob.chart_of_accounts_id from gl_sets_of_books gsob where gsob.name=:p_ledger_name)' else '(select gl.chart_of_accounts_id from gl_ledgers gl where gl.name=:p_ledger_name)' end;
begin
  execute immediate '
  select x.segment_name from (
  select
  fifsv.form_left_prompt||'' (''||fifsv.segment_num||'')'' segment_name
  from
  fnd_id_flex_segments_vl fifsv
  where
  fifsv.application_id=101 and
  fifsv.id_flex_code=''GL#'' and
  fifsv.id_flex_num='||l_coa_id_query||' and
  (fifsv.form_left_prompt||'' (''||fifsv.segment_num||'')''=:p_segment_prop_value or fifsv.segment_num=:p_segment_num)
  order by
  decode(fifsv.form_left_prompt||'' (''||fifsv.segment_num||'')'',:p_segment_prop_value,1,2)
  ) x
  where
  rownum=1' into l_segment_name using p_ledger_name, p_segment_prop_value, p_segment_num, p_segment_prop_value;

  return l_segment_name;
end segment_name;


function ledger_id(p_ledger_name in varchar2) return number result_cache is
l_ledger_id number;
begin
  if fnd_release.major_version=11 then
    execute immediate 'select gsob.set_of_books_id from gl_sets_of_books gsob where gsob.name=:p_ledger_name' into l_ledger_id using p_ledger_name;
  else
    execute immediate 'select gl.ledger_id from gl_ledgers gl where gl.name=:p_ledger_name' into l_ledger_id using p_ledger_name;
  end if;
  return l_ledger_id;
end ledger_id;


function coa_id(p_ledger_name in varchar2) return number result_cache is
l_coa_id number;
begin
  if fnd_release.major_version=11 then
    execute immediate 'select gsob.chart_of_accounts_id from gl_sets_of_books gsob where gsob.name=:p_ledger_name' into l_coa_id using p_ledger_name;
  else
    execute immediate 'select gl.chart_of_accounts_id from gl_ledgers gl where gl.name=:p_ledger_name' into l_coa_id using p_ledger_name;
  end if;
  return l_coa_id;
end coa_id;


function has_flex_value_security return varchar2 is
function has_flex_value_security_(p_application_id in pls_integer, p_responsibility_id in pls_integer) return varchar2 result_cache is
begin
  for c in (select 'Y' from fnd_flex_value_rule_usages ffvru where ffvru.application_id=p_application_id and ffvru.responsibility_id=p_responsibility_id and rownum=1) loop
    return 'Y';
  end loop;
  return null;
end has_flex_value_security_;
begin
  if fnd_profile.value('XXEN_REPORT_DISABLE_GL_FLEX_VALUE_SECURITY')='Y' then
    return null;
  else
    return has_flex_value_security_(fnd_global.resp_appl_id,fnd_global.resp_id);
  end if;
end has_flex_value_security;


procedure set_security_resp(p_resp_appl_id in number, p_resp_id in number) is
begin
  --the security caches hold one responsibility's results, and forms and pooled webservice sessions switch responsibility
  if g_security_resp<>p_resp_appl_id||'.'||p_resp_id then
    g_value_set_security.delete;
    g_value_access.delete;
    g_ccid_access.delete;
    g_security_resp:=p_resp_appl_id||'.'||p_resp_id;
  end if;
end set_security_resp;


function value_set_security(p_resp_appl_id in number, p_resp_id in number, p_flex_value_set_id in number) return varchar2 is
l_security_type varchar2(1):='N';
begin
  --how the responsibility's rules secure the value set: H also through the value hierarchy, Y directly, null not at all. the AOL flexfield engine secures independent, dependent and table validated value sets, a dependent one without hierarchy
  if p_flex_value_set_id is null then
    return null;
  end if;
  set_security_resp(p_resp_appl_id,p_resp_id);
  if g_value_set_security.exists(p_flex_value_set_id) then
    l_security_type:=g_value_set_security(p_flex_value_set_id);
  else
    for c in (
    select
    decode(ffvs.validation_type,'D','Y',ffvs.security_enabled_flag) security_type
    from
    fnd_flex_value_sets ffvs
    where
    ffvs.flex_value_set_id=p_flex_value_set_id and
    ffvs.security_enabled_flag in ('Y','H') and
    ffvs.validation_type in ('I','D','F') and
    ffvs.flex_value_set_id in (select ffvru.flex_value_set_id from fnd_flex_value_rule_usages ffvru where ffvru.application_id=p_resp_appl_id and ffvru.responsibility_id=p_resp_id)
    ) loop
      l_security_type:=c.security_type;
    end loop;
    g_value_set_security(p_flex_value_set_id):=l_security_type;
  end if;
  return nullif(l_security_type,'N');
end value_set_security;


function flex_value_accessible(p_resp_appl_id in number, p_resp_id in number, p_flex_value_set_id in number, p_flex_value in varchar2) return varchar2 is
l_security varchar2(1):=value_set_security(p_resp_appl_id,p_resp_id,p_flex_value_set_id);
l_key varchar2(4011):=p_flex_value_set_id||'|'||p_flex_value;
l_access varchar2(1):='Y';
begin
  --value security as fnd_flex_server.check_value_security applies it for the AOL flexfield engine: denied when a rule of the responsibility excludes the value, or a rule does not include it, directly or with hierarchical security through a parent value. rules of a dependent value set apply regardless of their parent value. returns 'Y' when accessible, null when not
  --cached per session: a result_cache would hold every value of a large secured value set per responsibility
  if l_security is null or p_flex_value is null then
    return 'Y';
  end if;
  if g_value_access.exists(l_key) then
    l_access:=g_value_access(l_key);
  else
    for c in (
    select
    null
    from
    dual
    where
    exists (
    select
    null
    from
    fnd_flex_value_rule_usages ffvru,
    fnd_flex_value_rule_lines ffvrl
    where
    ffvru.application_id=p_resp_appl_id and
    ffvru.responsibility_id=p_resp_id and
    ffvru.flex_value_set_id=p_flex_value_set_id and
    ffvru.flex_value_rule_id=ffvrl.flex_value_rule_id and
    ffvrl.include_exclude_indicator='E' and
    p_flex_value between nvl(ffvrl.flex_value_low,p_flex_value) and nvl(ffvrl.flex_value_high,p_flex_value)
    ) or
    l_security='H' and
    exists (
    select
    null
    from
    fnd_flex_value_rule_usages ffvru,
    fnd_flex_value_rule_lines ffvrl,
    fnd_flex_value_hier_all ffvha
    where
    ffvru.application_id=p_resp_appl_id and
    ffvru.responsibility_id=p_resp_id and
    ffvru.flex_value_set_id=p_flex_value_set_id and
    ffvru.flex_value_rule_id=ffvrl.flex_value_rule_id and
    ffvrl.include_exclude_indicator='E' and
    ffvha.flex_value_set_id=p_flex_value_set_id and
    p_flex_value between ffvha.child_flex_value_low and ffvha.child_flex_value_high and
    ffvha.parent_flex_value between nvl(ffvrl.flex_value_low,ffvha.parent_flex_value) and nvl(ffvrl.flex_value_high,ffvha.parent_flex_value)
    ) or
    exists (
    select
    null
    from
    fnd_flex_value_rule_usages ffvru
    where
    ffvru.application_id=p_resp_appl_id and
    ffvru.responsibility_id=p_resp_id and
    ffvru.flex_value_set_id=p_flex_value_set_id and
    ffvru.flex_value_rule_id not in (
    select
    ffvrl.flex_value_rule_id
    from
    fnd_flex_value_rule_lines ffvrl
    where
    ffvrl.flex_value_set_id=p_flex_value_set_id and
    ffvrl.include_exclude_indicator='I' and
    p_flex_value between nvl(ffvrl.flex_value_low,p_flex_value) and nvl(ffvrl.flex_value_high,p_flex_value)
    )
    ) and
    (
    l_security='Y' or
    exists (
    select
    null
    from
    fnd_flex_value_rule_usages ffvru
    where
    ffvru.application_id=p_resp_appl_id and
    ffvru.responsibility_id=p_resp_id and
    ffvru.flex_value_set_id=p_flex_value_set_id and
    ffvru.flex_value_rule_id not in (
    select
    ffvrl.flex_value_rule_id
    from
    fnd_flex_value_rule_lines ffvrl,
    fnd_flex_value_hier_all ffvha
    where
    ffvrl.flex_value_set_id=p_flex_value_set_id and
    ffvrl.include_exclude_indicator='I' and
    ffvha.flex_value_set_id=p_flex_value_set_id and
    p_flex_value between ffvha.child_flex_value_low and ffvha.child_flex_value_high and
    ffvha.parent_flex_value between nvl(ffvrl.flex_value_low,ffvha.parent_flex_value) and nvl(ffvrl.flex_value_high,ffvha.parent_flex_value)
    )
    )
    )
    ) loop
      l_access:='N';
    end loop;
    if g_value_access.count<c_security_cache_size then
      g_value_access(l_key):=l_access;
    end if;
  end if;
  return nullif(l_access,'N');
end flex_value_accessible;


function flex_ccid_accessible(p_resp_appl_id in number, p_resp_id in number, p_code_combination_id in number) return varchar2 is
l_key varchar2(15):=p_code_combination_id;
l_access varchar2(1):='Y';
begin
  --whole code-combination value security (replaces gl_security_pkg.validate_access): denied when any security-enabled segment value of the combination is not accessible. returns 'Y' or null
  --cached per session: a result_cache would hold every combination per responsibility and be invalidated by each new combination
  if p_code_combination_id is null then
    return 'Y';
  end if;
  set_security_resp(p_resp_appl_id,p_resp_id);
  if g_ccid_access.exists(l_key) then
    l_access:=g_ccid_access(l_key);
  else
    for c in (
    select
    fifs.flex_value_set_id,
    decode(fifs.application_column_name,
    'SEGMENT1',gcc.segment1,'SEGMENT2',gcc.segment2,'SEGMENT3',gcc.segment3,'SEGMENT4',gcc.segment4,'SEGMENT5',gcc.segment5,
    'SEGMENT6',gcc.segment6,'SEGMENT7',gcc.segment7,'SEGMENT8',gcc.segment8,'SEGMENT9',gcc.segment9,'SEGMENT10',gcc.segment10,
    'SEGMENT11',gcc.segment11,'SEGMENT12',gcc.segment12,'SEGMENT13',gcc.segment13,'SEGMENT14',gcc.segment14,'SEGMENT15',gcc.segment15,
    'SEGMENT16',gcc.segment16,'SEGMENT17',gcc.segment17,'SEGMENT18',gcc.segment18,'SEGMENT19',gcc.segment19,'SEGMENT20',gcc.segment20,
    'SEGMENT21',gcc.segment21,'SEGMENT22',gcc.segment22,'SEGMENT23',gcc.segment23,'SEGMENT24',gcc.segment24,'SEGMENT25',gcc.segment25,
    'SEGMENT26',gcc.segment26,'SEGMENT27',gcc.segment27,'SEGMENT28',gcc.segment28,'SEGMENT29',gcc.segment29,'SEGMENT30',gcc.segment30) flex_value
    from
    gl_code_combinations gcc,
    fnd_id_flex_segments fifs
    where
    gcc.code_combination_id=p_code_combination_id and
    fifs.application_id=101 and
    fifs.id_flex_code='GL#' and
    fifs.id_flex_num=gcc.chart_of_accounts_id and
    fifs.enabled_flag='Y' and
    fifs.security_enabled_flag='Y'
    ) loop
      if flex_value_accessible(p_resp_appl_id,p_resp_id,c.flex_value_set_id,c.flex_value) is null then
        l_access:='N';
        exit;
      end if;
    end loop;
    if g_ccid_access.count<c_security_cache_size then
      g_ccid_access(l_key):=l_access;
    end if;
  end if;
  return nullif(l_access,'N');
end flex_ccid_accessible;


function has_po_document_security(p_document_type in varchar2) return varchar2 is
function has_po_document_security_(p_document_type in varchar2) return varchar2 result_cache is
begin
  for c in (select null from po_document_types_all_b pdtab where pdtab.document_type_code in (p_document_type,decode(p_document_type,'PO','PA')) and pdtab.security_level_code<>'PUBLIC' and rownum=1) loop
    return 'Y';
  end loop;
  return null;
end has_po_document_security_;
begin
  if fnd_profile.value('XXEN_REPORT_DISABLE_PO_DOCUMENT_SECURITY')='Y' then
    return null;
  else
    return has_po_document_security_(p_document_type);
  end if;
end has_po_document_security;


function po_document_security(p_document_type in varchar2, p_alias in varchar2) return varchar2 is
l_employee varchar2(41):='(select fnd_global.employee_id from dual)';
l_owner varchar2(100):=p_alias||case when p_document_type='REQUISITION' then '.preparer_id' else '.agent_id' end;
l_subtype varchar2(100):=p_alias||case when p_document_type='RELEASE' then '.release_type' else '.type_lookup_code' end;

function level_in(p_levels in varchar2) return varchar2 is
begin
  return '('||p_alias||'.org_id,'||l_subtype||') in (select pdtab.org_id,pdtab.document_subtype from po_document_types_all_b pdtab where pdtab.document_type_code in ('''||p_document_type||''''||case when p_document_type='PO' then ',''PA''' end||') and pdtab.security_level_code in ('||p_levels||'))';
end level_in;
begin
  return '('||
  case when p_document_type='PO' then l_subtype||' not in (''STANDARD'',''PLANNED'',''BLANKET'',''CONTRACT'') or ' end|| --rows outside the secured document types, such as rfqs and quotations, stay visible as in the forms
  l_owner||'='||l_employee||' or '||
  level_in('''PUBLIC''')||' or '||
  level_in('''HIERARCHY''')||' and ('||p_alias||'.org_id,'||l_owner||') in (select pspa.org_id,peh.employee_id from po_system_parameters_all pspa, po_employee_hierarchies_all peh where pspa.security_position_structure_id=peh.position_structure_id and peh.superior_id='||l_employee||') or '||
  level_in('''PURCHASING''')||' and '||l_employee||' in (select pa.agent_id from po_agents pa where sysdate between nvl(pa.start_date_active,sysdate) and nvl(pa.end_date_active,sysdate+1))'||
  case when p_document_type<>'REQUISITION' then
  ' or '||level_in('''HIERARCHY'',''PURCHASING''')||' and '||p_alias||case when p_document_type='RELEASE' then '.po_release_id' else '.po_header_id' end||' in (select pah.object_id from po_action_history pah where pah.object_type_code='||case when p_document_type='RELEASE' then '''RELEASE''' else 'decode('||p_alias||'.type_lookup_code,''STANDARD'',''PO'',''PLANNED'',''PO'',''BLANKET'',''PA'',''CONTRACT'',''PA'')' end||' and pah.employee_id='||l_employee||')'
  end||
  ')';
end po_document_security;


function xml_escape(p_text in varchar2) return varchar2 is
begin
  return substrb(translate(
  replace(
  replace(
  replace(
  replace(
  case when p_text like '="%"' then substr(p_text,3,length(p_text)-3) else p_text end,
  '&','&amp;'),
  '<','&lt;'),
  '>','&gt;'),
  '"','&quot;'),
  chr(00)||chr(01)||chr(02)||chr(03)||chr(04)||chr(05)||chr(06)||chr(07)||
  chr(08)||chr(9)||chr(10)||chr(11)||chr(12)||chr(13)||chr(14)||chr(15)||
  chr(16)||chr(17)||chr(18)||chr(19)||chr(20)||chr(21)||chr(22)||chr(23)||
  chr(24)||chr(25)||chr(26)||chr(27)||chr(28)||chr(29)||chr(30)||chr(31),' '),1,4000);
end xml_escape;


function xml_unescape(p_text in varchar2) return varchar2 is
begin
  return
  replace(
  replace(
  replace(
  replace(
  p_text,
  '&amp;','&'),
  '&lt;','<'),
  '&gt;','>'),
  '&quot;','"');
end xml_unescape;


function xml_unescape_clob(p_text in clob) return clob is
begin
  return
  replace(
  replace(
  replace(
  replace(
  p_text,
  '&amp;','&'),
  '&lt;','<'),
  '&gt;','>'),
  '&quot;','"');
end xml_unescape_clob;


function xml_attribute_value(p_vchr in varchar2) return varchar2 is
begin
  return translate(
  replace(
  replace(
  replace(
  case when p_vchr like '="%"' then substr(p_vchr,3,length(p_vchr)-3) else p_vchr end,
  '&','&amp;'),
  '<','&lt;'),
  '>','&gt;'),
  chr(00)||chr(01)||chr(02)||chr(03)||chr(04)||chr(05)||chr(06)||chr(07)||
  chr(08)||chr(11)||chr(12)||chr(14)||chr(15)||
  chr(16)||chr(17)||chr(18)||chr(19)||chr(20)||chr(21)||chr(22)||chr(23)||
  chr(24)||chr(25)||chr(26)||chr(27)||chr(28)||chr(29)||chr(30)||chr(31),' ');
end xml_attribute_value;


function remove_order_by(p_text in clob) return clob is
l_remove_text clob:=regexp_substr(p_text,'(^|\s+)order\s+by\s+.+$',1,1,'in');
begin
  if not regexp_like(l_remove_text,'\s+(from|where|select)\s+','i') and regexp_count(l_remove_text,'\(')=regexp_count(l_remove_text,'\)') then
    return to_clob(dbms_lob.substr(p_text,length(p_text)-length(l_remove_text)));
  else
    return p_text;
  end if;
end remove_order_by;


function is_ebs_database return boolean is
begin
  for c in (select null from all_users au where au.username='APPLSYS') loop
    return true;
  end loop;
  return false;
end is_ebs_database;


function jai_installed return varchar2 result_cache is
l_result varchar2(1);
begin
  if is_ebs_database then
    execute immediate 'begin if ad_event_registry_pkg.is_event_done(p_owner=>''JA'', p_event_name=>''JAI_EXISTENCE_OF_TABLES'') then :r:=''Y''; end if; end;' using out l_result;
    if l_result='Y' then
      l_result:=null;
      for c in (
      select
      null
      from
      all_objects ao
      where
      ao.object_name='JAI_PARTY_REGS_PKG' and
      ao.object_type='PACKAGE BODY' and
      ao.status='VALID' and
      exists (select null from all_arguments aa where aa.object_id in (select ao_regs.object_id from all_objects ao_regs where ao_regs.object_name='JAI_PARTY_REGS_PKG' and ao_regs.object_type='PACKAGE') and aa.object_name='INSERT_ROW' and aa.argument_name='X_RECORD_TYPE_CODE') and
      exists (select null from all_arguments aa where aa.object_id in (select ao_lines.object_id from all_objects ao_lines where ao_lines.object_name='JAI_PARTY_REG_LINES_PKG' and ao_lines.object_type='PACKAGE') and aa.object_name='INSERT_ROW' and aa.argument_name='X_RECORD_TYPE_CODE')
      ) loop
        l_result:='Y';
      end loop;
    end if;
  end if;
  return l_result;
end jai_installed;


function jai_gst_message return varchar2 is
begin
  if jai_installed is null then
    return 'India Localization is not installed, so the India columns must be blank.';
  end if;
  for c in (
  select
  null
  from
  user_objects uo
  where
  uo.object_name='XXEN_JAI_GST_UPLOAD' and
  uo.object_type='PACKAGE BODY'
  ) loop
    return null;
  end loop;
  return 'India Localization is installed, but its patch level is older than required by Blitz Report package XXEN_JAI_GST_UPLOAD, so the India columns must be blank.';
end jai_gst_message;


function concurrent_request_file_url(p_file_type in varchar2, p_request_id in number) return varchar2 is
begin
  return fnd_webfile.get_url(
  file_type=>case when p_file_type='O' then fnd_webfile.request_out else fnd_webfile.request_log end,
  id=>p_request_id,
  gwyuid=>fnd_profile.value('GWYUID'),
  two_task=>fnd_profile.value('TWO_TASK'),
  expire_time=>500
  );
end concurrent_request_file_url;


function colname(p_col in pls_integer) return varchar2 is
begin
  return case
  when p_col<=26 then chr(64+p_col)
  when p_col<=702 then chr(64+trunc((p_col-1)/26))||chr(65+mod(p_col-1,26))
  else chr(64+trunc((p_col-27)/676))||chr(65+mod(trunc((p_col-1)/26)-1,26))||chr(65+mod(p_col-1,26))
  end;
end colname;


function colnum(p_column_name in varchar2) return pls_integer is
begin
  return case
  when length(p_column_name)=1 then ascii(p_column_name)-64
  when length(p_column_name)=2 then (ascii(p_column_name)-64)*26+ascii(substr(p_column_name,2))-64
  when length(p_column_name)=3 then (ascii(p_column_name)-64)*676+(ascii(substr(p_column_name,2))-64)*26+ascii(substr(p_column_name,3))-64
  end;
end colnum;


function date_to_excel_date(p_date in date) return varchar2 deterministic is
begin
  return to_char(round(p_date-to_date('01.01.1900','DD.MM.YYYY')+2,12),'TM9','nls_numeric_characters=.,');
end date_to_excel_date;


function excel_date_to_date(p_excel_date in varchar2) return date deterministic is
begin
  return to_date('01.01.1900','DD.MM.YYYY')+fnd_number.canonical_to_number(p_excel_date)-2;
end excel_date_to_date;


function file_content_type(p_file_name in varchar2) return varchar2 is
type l_file_content_tab_type is table of varchar2(100) index by varchar2(20);
l_file_content_tab l_file_content_tab_type;
l_file_extension varchar2(20);
l_file_content_type varchar2(100):='application/octet-stream';
procedure init_file_content_types is
begin
  l_file_content_tab.delete;
  l_file_content_tab('123'):='application/vnd.lotus-1-2-3';
  l_file_content_tab('3dml'):='text/vnd.in3d.3dml';
  l_file_content_tab('3ds'):='image/x-3ds';
  l_file_content_tab('3g2'):='video/3gpp2';
  l_file_content_tab('3gp'):='video/3gpp';
  l_file_content_tab('7z'):='application/x-7z-compressed';
  l_file_content_tab('aab'):='application/x-authorware-bin';
  l_file_content_tab('aac'):='audio/x-aac';
  l_file_content_tab('aam'):='application/x-authorware-map';
  l_file_content_tab('aas'):='application/x-authorware-seg';
  l_file_content_tab('abw'):='application/x-abiword';
  l_file_content_tab('ac'):='application/pkix-attr-cert';
  l_file_content_tab('acc'):='application/vnd.americandynamics.acc';
  l_file_content_tab('ace'):='application/x-ace-compressed';
  l_file_content_tab('acu'):='application/vnd.acucobol';
  l_file_content_tab('acutc'):='application/vnd.acucorp';
  l_file_content_tab('adp'):='audio/adpcm';
  l_file_content_tab('aep'):='application/vnd.audiograph';
  l_file_content_tab('afm'):='application/x-font-type1';
  l_file_content_tab('afp'):='application/vnd.ibm.modcap';
  l_file_content_tab('ahead'):='application/vnd.ahead.space';
  l_file_content_tab('ai'):='application/postscript';
  l_file_content_tab('aif'):='audio/x-aiff';
  l_file_content_tab('aifc'):='audio/x-aiff';
  l_file_content_tab('aiff'):='audio/x-aiff';
  l_file_content_tab('air'):='application/vnd.adobe.air-application-installer-package+zip';
  l_file_content_tab('ait'):='application/vnd.dvb.ait';
  l_file_content_tab('ami'):='application/vnd.amiga.ami';
  l_file_content_tab('apk'):='application/vnd.android.package-archive';
  l_file_content_tab('appcache'):='text/cache-manifest';
  l_file_content_tab('application'):='application/x-ms-application';
  l_file_content_tab('apr'):='application/vnd.lotus-approach';
  l_file_content_tab('arc'):='application/x-freearc';
  l_file_content_tab('asc'):='application/pgp-signature';
  l_file_content_tab('asf'):='video/x-ms-asf';
  l_file_content_tab('asm'):='text/x-asm';
  l_file_content_tab('aso'):='application/vnd.accpac.simply.aso';
  l_file_content_tab('asx'):='video/x-ms-asf';
  l_file_content_tab('atc'):='application/vnd.acucorp';
  l_file_content_tab('atom'):='application/atom+xml';
  l_file_content_tab('atomcat'):='application/atomcat+xml';
  l_file_content_tab('atomsvc'):='application/atomsvc+xml';
  l_file_content_tab('atx'):='application/vnd.antix.game-component';
  l_file_content_tab('au'):='audio/basic';
  l_file_content_tab('avi'):='video/x-msvideo';
  l_file_content_tab('aw'):='application/applixware';
  l_file_content_tab('azf'):='application/vnd.airzip.filesecure.azf';
  l_file_content_tab('azs'):='application/vnd.airzip.filesecure.azs';
  l_file_content_tab('azw'):='application/vnd.amazon.ebook';
  l_file_content_tab('bat'):='application/x-msdownload';
  l_file_content_tab('bcpio'):='application/x-bcpio';
  l_file_content_tab('bdf'):='application/x-font-bdf';
  l_file_content_tab('bdm'):='application/vnd.syncml.dm+wbxml';
  l_file_content_tab('bed'):='application/vnd.realvnc.bed';
  l_file_content_tab('bh2'):='application/vnd.fujitsu.oasysprs';
  l_file_content_tab('bin'):='application/octet-stream';
  l_file_content_tab('blb'):='application/x-blorb';
  l_file_content_tab('blorb'):='application/x-blorb';
  l_file_content_tab('bmi'):='application/vnd.bmi';
  l_file_content_tab('bmp'):='image/bmp';
  l_file_content_tab('book'):='application/vnd.framemaker';
  l_file_content_tab('box'):='application/vnd.previewsystems.box';
  l_file_content_tab('boz'):='application/x-bzip2';
  l_file_content_tab('bpk'):='application/octet-stream';
  l_file_content_tab('btif'):='image/prs.btif';
  l_file_content_tab('bz'):='application/x-bzip';
  l_file_content_tab('bz2'):='application/x-bzip2';
  l_file_content_tab('c'):='text/x-c';
  l_file_content_tab('c11amc'):='application/vnd.cluetrust.cartomobile-config';
  l_file_content_tab('c11amz'):='application/vnd.cluetrust.cartomobile-config-pkg';
  l_file_content_tab('c4d'):='application/vnd.clonk.c4group';
  l_file_content_tab('c4f'):='application/vnd.clonk.c4group';
  l_file_content_tab('c4g'):='application/vnd.clonk.c4group';
  l_file_content_tab('c4p'):='application/vnd.clonk.c4group';
  l_file_content_tab('c4u'):='application/vnd.clonk.c4group';
  l_file_content_tab('cab'):='application/vnd.ms-cab-compressed';
  l_file_content_tab('caf'):='audio/x-caf';
  l_file_content_tab('cap'):='application/vnd.tcpdump.pcap';
  l_file_content_tab('car'):='application/vnd.curl.car';
  l_file_content_tab('cat'):='application/vnd.ms-pki.seccat';
  l_file_content_tab('cb7'):='application/x-cbr';
  l_file_content_tab('cba'):='application/x-cbr';
  l_file_content_tab('cbr'):='application/x-cbr';
  l_file_content_tab('cbt'):='application/x-cbr';
  l_file_content_tab('cbz'):='application/x-cbr';
  l_file_content_tab('cc'):='text/x-c';
  l_file_content_tab('cct'):='application/x-director';
  l_file_content_tab('ccxml'):='application/ccxml+xml';
  l_file_content_tab('cdbcmsg'):='application/vnd.contact.cmsg';
  l_file_content_tab('cdf'):='application/x-netcdf';
  l_file_content_tab('cdkey'):='application/vnd.mediastation.cdkey';
  l_file_content_tab('cdmia'):='application/cdmi-capability';
  l_file_content_tab('cdmic'):='application/cdmi-container';
  l_file_content_tab('cdmid'):='application/cdmi-domain';
  l_file_content_tab('cdmio'):='application/cdmi-object';
  l_file_content_tab('cdmiq'):='application/cdmi-queue';
  l_file_content_tab('cdx'):='chemical/x-cdx';
  l_file_content_tab('cdxml'):='application/vnd.chemdraw+xml';
  l_file_content_tab('cdy'):='application/vnd.cinderella';
  l_file_content_tab('cer'):='application/pkix-cert';
  l_file_content_tab('cfs'):='application/x-cfs-compressed';
  l_file_content_tab('cgm'):='image/cgm';
  l_file_content_tab('chat'):='application/x-chat';
  l_file_content_tab('chm'):='application/vnd.ms-htmlhelp';
  l_file_content_tab('chrt'):='application/vnd.kde.kchart';
  l_file_content_tab('cif'):='chemical/x-cif';
  l_file_content_tab('cii'):='application/vnd.anser-web-certificate-issue-initiation';
  l_file_content_tab('cil'):='application/vnd.ms-artgalry';
  l_file_content_tab('cla'):='application/vnd.claymore';
  l_file_content_tab('class'):='application/java-vm';
  l_file_content_tab('clkk'):='application/vnd.crick.clicker.keyboard';
  l_file_content_tab('clkp'):='application/vnd.crick.clicker.palette';
  l_file_content_tab('clkt'):='application/vnd.crick.clicker.template';
  l_file_content_tab('clkw'):='application/vnd.crick.clicker.wordbank';
  l_file_content_tab('clkx'):='application/vnd.crick.clicker';
  l_file_content_tab('clp'):='application/x-msclip';
  l_file_content_tab('cmc'):='application/vnd.cosmocaller';
  l_file_content_tab('cmdf'):='chemical/x-cmdf';
  l_file_content_tab('cml'):='chemical/x-cml';
  l_file_content_tab('cmp'):='application/vnd.yellowriver-custom-menu';
  l_file_content_tab('cmx'):='image/x-cmx';
  l_file_content_tab('cod'):='application/vnd.rim.cod';
  l_file_content_tab('com'):='application/x-msdownload';
  l_file_content_tab('conf'):='text/plain';
  l_file_content_tab('cpio'):='application/x-cpio';
  l_file_content_tab('cpp'):='text/x-c';
  l_file_content_tab('cpt'):='application/mac-compactpro';
  l_file_content_tab('crd'):='application/x-mscardfile';
  l_file_content_tab('crl'):='application/pkix-crl';
  l_file_content_tab('crt'):='application/x-x509-ca-cert';
  l_file_content_tab('cryptonote'):='application/vnd.rig.cryptonote';
  l_file_content_tab('csh'):='application/x-csh';
  l_file_content_tab('csml'):='chemical/x-csml';
  l_file_content_tab('csp'):='application/vnd.commonspace';
  l_file_content_tab('css'):='text/css';
  l_file_content_tab('cst'):='application/x-director';
  l_file_content_tab('csv'):='text/csv';
  l_file_content_tab('cu'):='application/cu-seeme';
  l_file_content_tab('curl'):='text/vnd.curl';
  l_file_content_tab('cww'):='application/prs.cww';
  l_file_content_tab('cxt'):='application/x-director';
  l_file_content_tab('cxx'):='text/x-c';
  l_file_content_tab('dae'):='model/vnd.collada+xml';
  l_file_content_tab('daf'):='application/vnd.mobius.daf';
  l_file_content_tab('dart'):='application/vnd.dart';
  l_file_content_tab('dataless'):='application/vnd.fdsn.seed';
  l_file_content_tab('davmount'):='application/davmount+xml';
  l_file_content_tab('dbk'):='application/docbook+xml';
  l_file_content_tab('dcr'):='application/x-director';
  l_file_content_tab('dcurl'):='text/vnd.curl.dcurl';
  l_file_content_tab('dd2'):='application/vnd.oma.dd2+xml';
  l_file_content_tab('ddd'):='application/vnd.fujixerox.ddd';
  l_file_content_tab('deb'):='application/x-debian-package';
  l_file_content_tab('def'):='text/plain';
  l_file_content_tab('deploy'):='application/octet-stream';
  l_file_content_tab('der'):='application/x-x509-ca-cert';
  l_file_content_tab('dfac'):='application/vnd.dreamfactory';
  l_file_content_tab('dgc'):='application/x-dgc-compressed';
  l_file_content_tab('dic'):='text/x-c';
  l_file_content_tab('dir'):='application/x-director';
  l_file_content_tab('dis'):='application/vnd.mobius.dis';
  l_file_content_tab('dist'):='application/octet-stream';
  l_file_content_tab('distz'):='application/octet-stream';
  l_file_content_tab('djv'):='image/vnd.djvu';
  l_file_content_tab('djvu'):='image/vnd.djvu';
  l_file_content_tab('dll'):='application/x-msdownload';
  l_file_content_tab('dmg'):='application/x-apple-diskimage';
  l_file_content_tab('dmp'):='application/vnd.tcpdump.pcap';
  l_file_content_tab('dms'):='application/octet-stream';
  l_file_content_tab('dna'):='application/vnd.dna';
  l_file_content_tab('doc'):='application/msword';
  l_file_content_tab('docm'):='application/vnd.ms-word.document.macroenabled.12';
  l_file_content_tab('docx'):='application/vnd.openxmlformats-officedocument.wordprocessingml.document';
  l_file_content_tab('dot'):='application/msword';
  l_file_content_tab('dotm'):='application/vnd.ms-word.template.macroenabled.12';
  l_file_content_tab('dotx'):='application/vnd.openxmlformats-officedocument.wordprocessingml.template';
  l_file_content_tab('dp'):='application/vnd.osgi.dp';
  l_file_content_tab('dpg'):='application/vnd.dpgraph';
  l_file_content_tab('dra'):='audio/vnd.dra';
  l_file_content_tab('dsc'):='text/prs.lines.tag';
  l_file_content_tab('dssc'):='application/dssc+der';
  l_file_content_tab('dtb'):='application/x-dtbook+xml';
  l_file_content_tab('dtd'):='application/xml-dtd';
  l_file_content_tab('dts'):='audio/vnd.dts';
  l_file_content_tab('dtshd'):='audio/vnd.dts.hd';
  l_file_content_tab('dump'):='application/octet-stream';
  l_file_content_tab('dvb'):='video/vnd.dvb.file';
  l_file_content_tab('dvi'):='application/x-dvi';
  l_file_content_tab('dwf'):='model/vnd.dwf';
  l_file_content_tab('dwg'):='image/vnd.dwg';
  l_file_content_tab('dxf'):='image/vnd.dxf';
  l_file_content_tab('dxp'):='application/vnd.spotfire.dxp';
  l_file_content_tab('dxr'):='application/x-director';
  l_file_content_tab('ecelp4800'):='audio/vnd.nuera.ecelp4800';
  l_file_content_tab('ecelp7470'):='audio/vnd.nuera.ecelp7470';
  l_file_content_tab('ecelp9600'):='audio/vnd.nuera.ecelp9600';
  l_file_content_tab('ecma'):='application/ecmascript';
  l_file_content_tab('edm'):='application/vnd.novadigm.edm';
  l_file_content_tab('edx'):='application/vnd.novadigm.edx';
  l_file_content_tab('efif'):='application/vnd.picsel';
  l_file_content_tab('ei6'):='application/vnd.pg.osasli';
  l_file_content_tab('elc'):='application/octet-stream';
  l_file_content_tab('emf'):='application/x-msmetafile';
  l_file_content_tab('eml'):='message/rfc822';
  l_file_content_tab('emma'):='application/emma+xml';
  l_file_content_tab('emz'):='application/x-msmetafile';
  l_file_content_tab('eol'):='audio/vnd.digital-winds';
  l_file_content_tab('eot'):='application/vnd.ms-fontobject';
  l_file_content_tab('eps'):='application/postscript';
  l_file_content_tab('epub'):='application/epub+zip';
  l_file_content_tab('es3'):='application/vnd.eszigno3+xml';
  l_file_content_tab('esa'):='application/vnd.osgi.subsystem';
  l_file_content_tab('esf'):='application/vnd.epson.esf';
  l_file_content_tab('et3'):='application/vnd.eszigno3+xml';
  l_file_content_tab('etx'):='text/x-setext';
  l_file_content_tab('eva'):='application/x-eva';
  l_file_content_tab('evy'):='application/x-envoy';
  l_file_content_tab('exe'):='application/x-msdownload';
  l_file_content_tab('exi'):='application/exi';
  l_file_content_tab('ext'):='application/vnd.novadigm.ext';
  l_file_content_tab('ez'):='application/andrew-inset';
  l_file_content_tab('ez2'):='application/vnd.ezpix-album';
  l_file_content_tab('ez3'):='application/vnd.ezpix-package';
  l_file_content_tab('f'):='text/x-fortran';
  l_file_content_tab('f4v'):='video/x-f4v';
  l_file_content_tab('f77'):='text/x-fortran';
  l_file_content_tab('f90'):='text/x-fortran';
  l_file_content_tab('fbs'):='image/vnd.fastbidsheet';
  l_file_content_tab('fcdt'):='application/vnd.adobe.formscentral.fcdt';
  l_file_content_tab('fcs'):='application/vnd.isac.fcs';
  l_file_content_tab('fdf'):='application/vnd.fdf';
  l_file_content_tab('fe_launch'):='application/vnd.denovo.fcselayout-link';
  l_file_content_tab('fg5'):='application/vnd.fujitsu.oasysgp';
  l_file_content_tab('fgd'):='application/x-director';
  l_file_content_tab('fh'):='image/x-freehand';
  l_file_content_tab('fh4'):='image/x-freehand';
  l_file_content_tab('fh5'):='image/x-freehand';
  l_file_content_tab('fh7'):='image/x-freehand';
  l_file_content_tab('fhc'):='image/x-freehand';
  l_file_content_tab('fig'):='application/x-xfig';
  l_file_content_tab('flac'):='audio/x-flac';
  l_file_content_tab('fli'):='video/x-fli';
  l_file_content_tab('flo'):='application/vnd.micrografx.flo';
  l_file_content_tab('flv'):='video/x-flv';
  l_file_content_tab('flw'):='application/vnd.kde.kivio';
  l_file_content_tab('flx'):='text/vnd.fmi.flexstor';
  l_file_content_tab('fly'):='text/vnd.fly';
  l_file_content_tab('fm'):='application/vnd.framemaker';
  l_file_content_tab('fnc'):='application/vnd.frogans.fnc';
  l_file_content_tab('for'):='text/x-fortran';
  l_file_content_tab('fpx'):='image/vnd.fpx';
  l_file_content_tab('frame'):='application/vnd.framemaker';
  l_file_content_tab('fsc'):='application/vnd.fsc.weblaunch';
  l_file_content_tab('fst'):='image/vnd.fst';
  l_file_content_tab('ftc'):='application/vnd.fluxtime.clip';
  l_file_content_tab('fti'):='application/vnd.anser-web-funds-transfer-initiation';
  l_file_content_tab('fvt'):='video/vnd.fvt';
  l_file_content_tab('fxp'):='application/vnd.adobe.fxp';
  l_file_content_tab('fxpl'):='application/vnd.adobe.fxp';
  l_file_content_tab('fzs'):='application/vnd.fuzzysheet';
  l_file_content_tab('g2w'):='application/vnd.geoplan';
  l_file_content_tab('g3'):='image/g3fax';
  l_file_content_tab('g3w'):='application/vnd.geospace';
  l_file_content_tab('gac'):='application/vnd.groove-account';
  l_file_content_tab('gam'):='application/x-tads';
  l_file_content_tab('gbr'):='application/rpki-ghostbusters';
  l_file_content_tab('gca'):='application/x-gca-compressed';
  l_file_content_tab('gdl'):='model/vnd.gdl';
  l_file_content_tab('geo'):='application/vnd.dynageo';
  l_file_content_tab('gex'):='application/vnd.geometry-explorer';
  l_file_content_tab('ggb'):='application/vnd.geogebra.file';
  l_file_content_tab('ggt'):='application/vnd.geogebra.tool';
  l_file_content_tab('ghf'):='application/vnd.groove-help';
  l_file_content_tab('gif'):='image/gif';
  l_file_content_tab('gim'):='application/vnd.groove-identity-message';
  l_file_content_tab('gml'):='application/gml+xml';
  l_file_content_tab('gmx'):='application/vnd.gmx';
  l_file_content_tab('gnumeric'):='application/x-gnumeric';
  l_file_content_tab('gph'):='application/vnd.flographit';
  l_file_content_tab('gpx'):='application/gpx+xml';
  l_file_content_tab('gqf'):='application/vnd.grafeq';
  l_file_content_tab('gqs'):='application/vnd.grafeq';
  l_file_content_tab('gram'):='application/srgs';
  l_file_content_tab('gramps'):='application/x-gramps-xml';
  l_file_content_tab('gre'):='application/vnd.geometry-explorer';
  l_file_content_tab('grv'):='application/vnd.groove-injector';
  l_file_content_tab('grxml'):='application/srgs+xml';
  l_file_content_tab('gsf'):='application/x-font-ghostscript';
  l_file_content_tab('gtar'):='application/x-gtar';
  l_file_content_tab('gtm'):='application/vnd.groove-tool-message';
  l_file_content_tab('gtw'):='model/vnd.gtw';
  l_file_content_tab('gv'):='text/vnd.graphviz';
  l_file_content_tab('gxf'):='application/gxf';
  l_file_content_tab('gxt'):='application/vnd.geonext';
  l_file_content_tab('h'):='text/x-c';
  l_file_content_tab('h261'):='video/h261';
  l_file_content_tab('h263'):='video/h263';
  l_file_content_tab('h264'):='video/h264';
  l_file_content_tab('hal'):='application/vnd.hal+xml';
  l_file_content_tab('hbci'):='application/vnd.hbci';
  l_file_content_tab('hdf'):='application/x-hdf';
  l_file_content_tab('hh'):='text/x-c';
  l_file_content_tab('hlp'):='application/winhlp';
  l_file_content_tab('hpgl'):='application/vnd.hp-hpgl';
  l_file_content_tab('hpid'):='application/vnd.hp-hpid';
  l_file_content_tab('hps'):='application/vnd.hp-hps';
  l_file_content_tab('hqx'):='application/mac-binhex40';
  l_file_content_tab('htke'):='application/vnd.kenameaapp';
  l_file_content_tab('htm'):='text/html';
  l_file_content_tab('html'):='text/html';
  l_file_content_tab('hvd'):='application/vnd.yamaha.hv-dic';
  l_file_content_tab('hvp'):='application/vnd.yamaha.hv-voice';
  l_file_content_tab('hvs'):='application/vnd.yamaha.hv-script';
  l_file_content_tab('i2g'):='application/vnd.intergeo';
  l_file_content_tab('icc'):='application/vnd.iccprofile';
  l_file_content_tab('ice'):='x-conference/x-cooltalk';
  l_file_content_tab('icm'):='application/vnd.iccprofile';
  l_file_content_tab('ico'):='image/x-icon';
  l_file_content_tab('ics'):='text/calendar';
  l_file_content_tab('ief'):='image/ief';
  l_file_content_tab('ifb'):='text/calendar';
  l_file_content_tab('ifm'):='application/vnd.shana.informed.formdata';
  l_file_content_tab('iges'):='model/iges';
  l_file_content_tab('igl'):='application/vnd.igloader';
  l_file_content_tab('igm'):='application/vnd.insors.igm';
  l_file_content_tab('igs'):='model/iges';
  l_file_content_tab('igx'):='application/vnd.micrografx.igx';
  l_file_content_tab('iif'):='application/vnd.shana.informed.interchange';
  l_file_content_tab('imp'):='application/vnd.accpac.simply.imp';
  l_file_content_tab('ims'):='application/vnd.ms-ims';
  l_file_content_tab('in'):='text/plain';
  l_file_content_tab('ink'):='application/inkml+xml';
  l_file_content_tab('inkml'):='application/inkml+xml';
  l_file_content_tab('install'):='application/x-install-instructions';
  l_file_content_tab('iota'):='application/vnd.astraea-software.iota';
  l_file_content_tab('ipfix'):='application/ipfix';
  l_file_content_tab('ipk'):='application/vnd.shana.informed.package';
  l_file_content_tab('irm'):='application/vnd.ibm.rights-management';
  l_file_content_tab('irp'):='application/vnd.irepository.package+xml';
  l_file_content_tab('iso'):='application/x-iso9660-image';
  l_file_content_tab('itp'):='application/vnd.shana.informed.formtemplate';
  l_file_content_tab('ivp'):='application/vnd.immervision-ivp';
  l_file_content_tab('ivu'):='application/vnd.immervision-ivu';
  l_file_content_tab('jad'):='text/vnd.sun.j2me.app-descriptor';
  l_file_content_tab('jam'):='application/vnd.jam';
  l_file_content_tab('jar'):='application/java-archive';
  l_file_content_tab('java'):='text/x-java-source';
  l_file_content_tab('jisp'):='application/vnd.jisp';
  l_file_content_tab('jlt'):='application/vnd.hp-jlyt';
  l_file_content_tab('jnlp'):='application/x-java-jnlp-file';
  l_file_content_tab('joda'):='application/vnd.joost.joda-archive';
  l_file_content_tab('jpe'):='image/jpeg';
  l_file_content_tab('jpeg'):='image/jpeg';
  l_file_content_tab('jpg'):='image/jpeg';
  l_file_content_tab('jpgm'):='video/jpm';
  l_file_content_tab('jpgv'):='video/jpeg';
  l_file_content_tab('jpm'):='video/jpm';
  l_file_content_tab('js'):='application/javascript';
  l_file_content_tab('json'):='application/json';
  l_file_content_tab('jsonml'):='application/jsonml+json';
  l_file_content_tab('kar'):='audio/midi';
  l_file_content_tab('karbon'):='application/vnd.kde.karbon';
  l_file_content_tab('kfo'):='application/vnd.kde.kformula';
  l_file_content_tab('kia'):='application/vnd.kidspiration';
  l_file_content_tab('kml'):='application/vnd.google-earth.kml+xml';
  l_file_content_tab('kmz'):='application/vnd.google-earth.kmz';
  l_file_content_tab('kne'):='application/vnd.kinar';
  l_file_content_tab('knp'):='application/vnd.kinar';
  l_file_content_tab('kon'):='application/vnd.kde.kontour';
  l_file_content_tab('kpr'):='application/vnd.kde.kpresenter';
  l_file_content_tab('kpt'):='application/vnd.kde.kpresenter';
  l_file_content_tab('kpxx'):='application/vnd.ds-keypoint';
  l_file_content_tab('ksp'):='application/vnd.kde.kspread';
  l_file_content_tab('ktr'):='application/vnd.kahootz';
  l_file_content_tab('ktx'):='image/ktx';
  l_file_content_tab('ktz'):='application/vnd.kahootz';
  l_file_content_tab('kwd'):='application/vnd.kde.kword';
  l_file_content_tab('kwt'):='application/vnd.kde.kword';
  l_file_content_tab('lasxml'):='application/vnd.las.las+xml';
  l_file_content_tab('latex'):='application/x-latex';
  l_file_content_tab('lbd'):='application/vnd.llamagraphics.life-balance.desktop';
  l_file_content_tab('lbe'):='application/vnd.llamagraphics.life-balance.exchange+xml';
  l_file_content_tab('les'):='application/vnd.hhe.lesson-player';
  l_file_content_tab('lha'):='application/x-lzh-compressed';
  l_file_content_tab('link66'):='application/vnd.route66.link66+xml';
  l_file_content_tab('list'):='text/plain';
  l_file_content_tab('list3820'):='application/vnd.ibm.modcap';
  l_file_content_tab('listafp'):='application/vnd.ibm.modcap';
  l_file_content_tab('lnk'):='application/x-ms-shortcut';
  l_file_content_tab('log'):='text/plain';
  l_file_content_tab('lostxml'):='application/lost+xml';
  l_file_content_tab('lrf'):='application/octet-stream';
  l_file_content_tab('lrm'):='application/vnd.ms-lrm';
  l_file_content_tab('ltf'):='application/vnd.frogans.ltf';
  l_file_content_tab('lvp'):='audio/vnd.lucent.voice';
  l_file_content_tab('lwp'):='application/vnd.lotus-wordpro';
  l_file_content_tab('lzh'):='application/x-lzh-compressed';
  l_file_content_tab('m13'):='application/x-msmediaview';
  l_file_content_tab('m14'):='application/x-msmediaview';
  l_file_content_tab('m1v'):='video/mpeg';
  l_file_content_tab('m21'):='application/mp21';
  l_file_content_tab('m2a'):='audio/mpeg';
  l_file_content_tab('m2v'):='video/mpeg';
  l_file_content_tab('m3a'):='audio/mpeg';
  l_file_content_tab('m3u'):='audio/x-mpegurl';
  l_file_content_tab('m3u8'):='application/vnd.apple.mpegurl';
  l_file_content_tab('m4a'):='audio/mp4';
  l_file_content_tab('m4u'):='video/vnd.mpegurl';
  l_file_content_tab('m4v'):='video/x-m4v';
  l_file_content_tab('ma'):='application/mathematica';
  l_file_content_tab('mads'):='application/mads+xml';
  l_file_content_tab('mag'):='application/vnd.ecowin.chart';
  l_file_content_tab('maker'):='application/vnd.framemaker';
  l_file_content_tab('man'):='text/troff';
  l_file_content_tab('mar'):='application/octet-stream';
  l_file_content_tab('mathml'):='application/mathml+xml';
  l_file_content_tab('mb'):='application/mathematica';
  l_file_content_tab('mbk'):='application/vnd.mobius.mbk';
  l_file_content_tab('mbox'):='application/mbox';
  l_file_content_tab('mc1'):='application/vnd.medcalcdata';
  l_file_content_tab('mcd'):='application/vnd.mcd';
  l_file_content_tab('mcurl'):='text/vnd.curl.mcurl';
  l_file_content_tab('mdb'):='application/x-msaccess';
  l_file_content_tab('mdi'):='image/vnd.ms-modi';
  l_file_content_tab('me'):='text/troff';
  l_file_content_tab('mesh'):='model/mesh';
  l_file_content_tab('meta4'):='application/metalink4+xml';
  l_file_content_tab('metalink'):='application/metalink+xml';
  l_file_content_tab('mets'):='application/mets+xml';
  l_file_content_tab('mfm'):='application/vnd.mfmp';
  l_file_content_tab('mft'):='application/rpki-manifest';
  l_file_content_tab('mgp'):='application/vnd.osgeo.mapguide.package';
  l_file_content_tab('mgz'):='application/vnd.proteus.magazine';
  l_file_content_tab('mid'):='audio/midi';
  l_file_content_tab('midi'):='audio/midi';
  l_file_content_tab('mie'):='application/x-mie';
  l_file_content_tab('mif'):='application/vnd.mif';
  l_file_content_tab('mime'):='message/rfc822';
  l_file_content_tab('mj2'):='video/mj2';
  l_file_content_tab('mjp2'):='video/mj2';
  l_file_content_tab('mk3d'):='video/x-matroska';
  l_file_content_tab('mka'):='audio/x-matroska';
  l_file_content_tab('mks'):='video/x-matroska';
  l_file_content_tab('mkv'):='video/x-matroska';
  l_file_content_tab('mlp'):='application/vnd.dolby.mlp';
  l_file_content_tab('mmd'):='application/vnd.chipnuts.karaoke-mmd';
  l_file_content_tab('mmf'):='application/vnd.smaf';
  l_file_content_tab('mmr'):='image/vnd.fujixerox.edmics-mmr';
  l_file_content_tab('mng'):='video/x-mng';
  l_file_content_tab('mny'):='application/x-msmoney';
  l_file_content_tab('mobi'):='application/x-mobipocket-ebook';
  l_file_content_tab('mods'):='application/mods+xml';
  l_file_content_tab('mov'):='video/quicktime';
  l_file_content_tab('movie'):='video/x-sgi-movie';
  l_file_content_tab('mp2'):='audio/mpeg';
  l_file_content_tab('mp21'):='application/mp21';
  l_file_content_tab('mp2a'):='audio/mpeg';
  l_file_content_tab('mp3'):='audio/mpeg';
  l_file_content_tab('mp4'):='video/mp4';
  l_file_content_tab('mp4a'):='audio/mp4';
  l_file_content_tab('mp4s'):='application/mp4';
  l_file_content_tab('mp4v'):='video/mp4';
  l_file_content_tab('mpc'):='application/vnd.mophun.certificate';
  l_file_content_tab('mpe'):='video/mpeg';
  l_file_content_tab('mpeg'):='video/mpeg';
  l_file_content_tab('mpg'):='video/mpeg';
  l_file_content_tab('mpg4'):='video/mp4';
  l_file_content_tab('mpga'):='audio/mpeg';
  l_file_content_tab('mpkg'):='application/vnd.apple.installer+xml';
  l_file_content_tab('mpm'):='application/vnd.blueice.multipass';
  l_file_content_tab('mpn'):='application/vnd.mophun.application';
  l_file_content_tab('mpp'):='application/vnd.ms-project';
  l_file_content_tab('mpt'):='application/vnd.ms-project';
  l_file_content_tab('mpy'):='application/vnd.ibm.minipay';
  l_file_content_tab('mqy'):='application/vnd.mobius.mqy';
  l_file_content_tab('mrc'):='application/marc';
  l_file_content_tab('mrcx'):='application/marcxml+xml';
  l_file_content_tab('ms'):='text/troff';
  l_file_content_tab('mscml'):='application/mediaservercontrol+xml';
  l_file_content_tab('mseed'):='application/vnd.fdsn.mseed';
  l_file_content_tab('mseq'):='application/vnd.mseq';
  l_file_content_tab('msf'):='application/vnd.epson.msf';
  l_file_content_tab('msh'):='model/mesh';
  l_file_content_tab('msi'):='application/x-msdownload';
  l_file_content_tab('msl'):='application/vnd.mobius.msl';
  l_file_content_tab('msty'):='application/vnd.muvee.style';
  l_file_content_tab('mts'):='model/vnd.mts';
  l_file_content_tab('mus'):='application/vnd.musician';
  l_file_content_tab('musicxml'):='application/vnd.recordare.musicxml+xml';
  l_file_content_tab('mvb'):='application/x-msmediaview';
  l_file_content_tab('mwf'):='application/vnd.mfer';
  l_file_content_tab('mxf'):='application/mxf';
  l_file_content_tab('mxl'):='application/vnd.recordare.musicxml';
  l_file_content_tab('mxml'):='application/xv+xml';
  l_file_content_tab('mxs'):='application/vnd.triscape.mxs';
  l_file_content_tab('mxu'):='video/vnd.mpegurl';
  l_file_content_tab('n-gage'):='application/vnd.nokia.n-gage.symbian.install';
  l_file_content_tab('n3'):='text/n3';
  l_file_content_tab('nb'):='application/mathematica';
  l_file_content_tab('nbp'):='application/vnd.wolfram.player';
  l_file_content_tab('nc'):='application/x-netcdf';
  l_file_content_tab('ncx'):='application/x-dtbncx+xml';
  l_file_content_tab('nfo'):='text/x-nfo';
  l_file_content_tab('ngdat'):='application/vnd.nokia.n-gage.data';
  l_file_content_tab('nitf'):='application/vnd.nitf';
  l_file_content_tab('nlu'):='application/vnd.neurolanguage.nlu';
  l_file_content_tab('nml'):='application/vnd.enliven';
  l_file_content_tab('nnd'):='application/vnd.noblenet-directory';
  l_file_content_tab('nns'):='application/vnd.noblenet-sealer';
  l_file_content_tab('nnw'):='application/vnd.noblenet-web';
  l_file_content_tab('npx'):='image/vnd.net-fpx';
  l_file_content_tab('nsc'):='application/x-conference';
  l_file_content_tab('nsf'):='application/vnd.lotus-notes';
  l_file_content_tab('ntf'):='application/vnd.nitf';
  l_file_content_tab('nzb'):='application/x-nzb';
  l_file_content_tab('oa2'):='application/vnd.fujitsu.oasys2';
  l_file_content_tab('oa3'):='application/vnd.fujitsu.oasys3';
  l_file_content_tab('oas'):='application/vnd.fujitsu.oasys';
  l_file_content_tab('obd'):='application/x-msbinder';
  l_file_content_tab('obj'):='application/x-tgif';
  l_file_content_tab('oda'):='application/oda';
  l_file_content_tab('odb'):='application/vnd.oasis.opendocument.database';
  l_file_content_tab('odc'):='application/vnd.oasis.opendocument.chart';
  l_file_content_tab('odf'):='application/vnd.oasis.opendocument.formula';
  l_file_content_tab('odft'):='application/vnd.oasis.opendocument.formula-template';
  l_file_content_tab('odg'):='application/vnd.oasis.opendocument.graphics';
  l_file_content_tab('odi'):='application/vnd.oasis.opendocument.image';
  l_file_content_tab('odm'):='application/vnd.oasis.opendocument.text-master';
  l_file_content_tab('odp'):='application/vnd.oasis.opendocument.presentation';
  l_file_content_tab('ods'):='application/vnd.oasis.opendocument.spreadsheet';
  l_file_content_tab('odt'):='application/vnd.oasis.opendocument.text';
  l_file_content_tab('oga'):='audio/ogg';
  l_file_content_tab('ogg'):='audio/ogg';
  l_file_content_tab('ogv'):='video/ogg';
  l_file_content_tab('ogx'):='application/ogg';
  l_file_content_tab('omdoc'):='application/omdoc+xml';
  l_file_content_tab('onepkg'):='application/onenote';
  l_file_content_tab('onetmp'):='application/onenote';
  l_file_content_tab('onetoc'):='application/onenote';
  l_file_content_tab('onetoc2'):='application/onenote';
  l_file_content_tab('opf'):='application/oebps-package+xml';
  l_file_content_tab('opml'):='text/x-opml';
  l_file_content_tab('oprc'):='application/vnd.palm';
  l_file_content_tab('org'):='application/vnd.lotus-organizer';
  l_file_content_tab('osf'):='application/vnd.yamaha.openscoreformat';
  l_file_content_tab('osfpvg'):='application/vnd.yamaha.openscoreformat.osfpvg+xml';
  l_file_content_tab('otc'):='application/vnd.oasis.opendocument.chart-template';
  l_file_content_tab('otf'):='application/x-font-otf';
  l_file_content_tab('otg'):='application/vnd.oasis.opendocument.graphics-template';
  l_file_content_tab('oth'):='application/vnd.oasis.opendocument.text-web';
  l_file_content_tab('oti'):='application/vnd.oasis.opendocument.image-template';
  l_file_content_tab('otp'):='application/vnd.oasis.opendocument.presentation-template';
  l_file_content_tab('ots'):='application/vnd.oasis.opendocument.spreadsheet-template';
  l_file_content_tab('ott'):='application/vnd.oasis.opendocument.text-template';
  l_file_content_tab('oxps'):='application/oxps';
  l_file_content_tab('oxt'):='application/vnd.openofficeorg.extension';
  l_file_content_tab('p'):='text/x-pascal';
  l_file_content_tab('p10'):='application/pkcs10';
  l_file_content_tab('p12'):='application/x-pkcs12';
  l_file_content_tab('p7b'):='application/x-pkcs7-certificates';
  l_file_content_tab('p7c'):='application/pkcs7-mime';
  l_file_content_tab('p7m'):='application/pkcs7-mime';
  l_file_content_tab('p7r'):='application/x-pkcs7-certreqresp';
  l_file_content_tab('p7s'):='application/pkcs7-signature';
  l_file_content_tab('p8'):='application/pkcs8';
  l_file_content_tab('pas'):='text/x-pascal';
  l_file_content_tab('paw'):='application/vnd.pawaafile';
  l_file_content_tab('pbd'):='application/vnd.powerbuilder6';
  l_file_content_tab('pbm'):='image/x-portable-bitmap';
  l_file_content_tab('pcap'):='application/vnd.tcpdump.pcap';
  l_file_content_tab('pcf'):='application/x-font-pcf';
  l_file_content_tab('pcl'):='application/vnd.hp-pcl';
  l_file_content_tab('pclxl'):='application/vnd.hp-pclxl';
  l_file_content_tab('pct'):='image/x-pict';
  l_file_content_tab('pcurl'):='application/vnd.curl.pcurl';
  l_file_content_tab('pcx'):='image/x-pcx';
  l_file_content_tab('pdb'):='application/vnd.palm';
  l_file_content_tab('pdf'):='application/pdf';
  l_file_content_tab('pfa'):='application/x-font-type1';
  l_file_content_tab('pfb'):='application/x-font-type1';
  l_file_content_tab('pfm'):='application/x-font-type1';
  l_file_content_tab('pfr'):='application/font-tdpfr';
  l_file_content_tab('pfx'):='application/x-pkcs12';
  l_file_content_tab('pgm'):='image/x-portable-graymap';
  l_file_content_tab('pgn'):='application/x-chess-pgn';
  l_file_content_tab('pgp'):='application/pgp-encrypted';
  l_file_content_tab('pic'):='image/x-pict';
  l_file_content_tab('pkg'):='application/octet-stream';
  l_file_content_tab('pki'):='application/pkixcmp';
  l_file_content_tab('pkipath'):='application/pkix-pkipath';
  l_file_content_tab('plb'):='application/vnd.3gpp.pic-bw-large';
  l_file_content_tab('plc'):='application/vnd.mobius.plc';
  l_file_content_tab('plf'):='application/vnd.pocketlearn';
  l_file_content_tab('pls'):='application/pls+xml';
  l_file_content_tab('pml'):='application/vnd.ctc-posml';
  l_file_content_tab('png'):='image/png';
  l_file_content_tab('pnm'):='image/x-portable-anymap';
  l_file_content_tab('portpkg'):='application/vnd.macports.portpkg';
  l_file_content_tab('pot'):='application/vnd.ms-powerpoint';
  l_file_content_tab('potm'):='application/vnd.ms-powerpoint.template.macroenabled.12';
  l_file_content_tab('potx'):='application/vnd.openxmlformats-officedocument.presentationml.template';
  l_file_content_tab('ppam'):='application/vnd.ms-powerpoint.addin.macroenabled.12';
  l_file_content_tab('ppd'):='application/vnd.cups-ppd';
  l_file_content_tab('ppm'):='image/x-portable-pixmap';
  l_file_content_tab('pps'):='application/vnd.ms-powerpoint';
  l_file_content_tab('ppsm'):='application/vnd.ms-powerpoint.slideshow.macroenabled.12';
  l_file_content_tab('ppsx'):='application/vnd.openxmlformats-officedocument.presentationml.slideshow';
  l_file_content_tab('ppt'):='application/vnd.ms-powerpoint';
  l_file_content_tab('pptm'):='application/vnd.ms-powerpoint.presentation.macroenabled.12';
  l_file_content_tab('pptx'):='application/vnd.openxmlformats-officedocument.presentationml.presentation';
  l_file_content_tab('pqa'):='application/vnd.palm';
  l_file_content_tab('prc'):='application/x-mobipocket-ebook';
  l_file_content_tab('pre'):='application/vnd.lotus-freelance';
  l_file_content_tab('prf'):='application/pics-rules';
  l_file_content_tab('ps'):='application/postscript';
  l_file_content_tab('psb'):='application/vnd.3gpp.pic-bw-small';
  l_file_content_tab('psd'):='image/vnd.adobe.photoshop';
  l_file_content_tab('psf'):='application/x-font-linux-psf';
  l_file_content_tab('pskcxml'):='application/pskc+xml';
  l_file_content_tab('ptid'):='application/vnd.pvi.ptid1';
  l_file_content_tab('pub'):='application/x-mspublisher';
  l_file_content_tab('pvb'):='application/vnd.3gpp.pic-bw-var';
  l_file_content_tab('pwn'):='application/vnd.3m.post-it-notes';
  l_file_content_tab('pya'):='audio/vnd.ms-playready.media.pya';
  l_file_content_tab('pyv'):='video/vnd.ms-playready.media.pyv';
  l_file_content_tab('qam'):='application/vnd.epson.quickanime';
  l_file_content_tab('qbo'):='application/vnd.intu.qbo';
  l_file_content_tab('qfx'):='application/vnd.intu.qfx';
  l_file_content_tab('qps'):='application/vnd.publishare-delta-tree';
  l_file_content_tab('qt'):='video/quicktime';
  l_file_content_tab('qwd'):='application/vnd.quark.quarkxpress';
  l_file_content_tab('qwt'):='application/vnd.quark.quarkxpress';
  l_file_content_tab('qxb'):='application/vnd.quark.quarkxpress';
  l_file_content_tab('qxd'):='application/vnd.quark.quarkxpress';
  l_file_content_tab('qxl'):='application/vnd.quark.quarkxpress';
  l_file_content_tab('qxt'):='application/vnd.quark.quarkxpress';
  l_file_content_tab('ra'):='audio/x-pn-realaudio';
  l_file_content_tab('ram'):='audio/x-pn-realaudio';
  l_file_content_tab('rar'):='application/x-rar-compressed';
  l_file_content_tab('ras'):='image/x-cmu-raster';
  l_file_content_tab('rcprofile'):='application/vnd.ipunplugged.rcprofile';
  l_file_content_tab('rdf'):='application/rdf+xml';
  l_file_content_tab('rdz'):='application/vnd.data-vision.rdz';
  l_file_content_tab('rep'):='application/vnd.businessobjects';
  l_file_content_tab('res'):='application/x-dtbresource+xml';
  l_file_content_tab('rgb'):='image/x-rgb';
  l_file_content_tab('rif'):='application/reginfo+xml';
  l_file_content_tab('rip'):='audio/vnd.rip';
  l_file_content_tab('ris'):='application/x-research-info-systems';
  l_file_content_tab('rl'):='application/resource-lists+xml';
  l_file_content_tab('rlc'):='image/vnd.fujixerox.edmics-rlc';
  l_file_content_tab('rld'):='application/resource-lists-diff+xml';
  l_file_content_tab('rm'):='application/vnd.rn-realmedia';
  l_file_content_tab('rmi'):='audio/midi';
  l_file_content_tab('rmp'):='audio/x-pn-realaudio-plugin';
  l_file_content_tab('rms'):='application/vnd.jcp.javame.midlet-rms';
  l_file_content_tab('rmvb'):='application/vnd.rn-realmedia-vbr';
  l_file_content_tab('rnc'):='application/relax-ng-compact-syntax';
  l_file_content_tab('roa'):='application/rpki-roa';
  l_file_content_tab('roff'):='text/troff';
  l_file_content_tab('rp9'):='application/vnd.cloanto.rp9';
  l_file_content_tab('rpss'):='application/vnd.nokia.radio-presets';
  l_file_content_tab('rpst'):='application/vnd.nokia.radio-preset';
  l_file_content_tab('rq'):='application/sparql-query';
  l_file_content_tab('rs'):='application/rls-services+xml';
  l_file_content_tab('rsd'):='application/rsd+xml';
  l_file_content_tab('rss'):='application/rss+xml';
  l_file_content_tab('rtf'):='application/rtf';
  l_file_content_tab('rtx'):='text/richtext';
  l_file_content_tab('s'):='text/x-asm';
  l_file_content_tab('s3m'):='audio/s3m';
  l_file_content_tab('saf'):='application/vnd.yamaha.smaf-audio';
  l_file_content_tab('sbml'):='application/sbml+xml';
  l_file_content_tab('sc'):='application/vnd.ibm.secure-container';
  l_file_content_tab('scd'):='application/x-msschedule';
  l_file_content_tab('scm'):='application/vnd.lotus-screencam';
  l_file_content_tab('scq'):='application/scvp-cv-request';
  l_file_content_tab('scs'):='application/scvp-cv-response';
  l_file_content_tab('scurl'):='text/vnd.curl.scurl';
  l_file_content_tab('sda'):='application/vnd.stardivision.draw';
  l_file_content_tab('sdc'):='application/vnd.stardivision.calc';
  l_file_content_tab('sdd'):='application/vnd.stardivision.impress';
  l_file_content_tab('sdkd'):='application/vnd.solent.sdkm+xml';
  l_file_content_tab('sdkm'):='application/vnd.solent.sdkm+xml';
  l_file_content_tab('sdp'):='application/sdp';
  l_file_content_tab('sdw'):='application/vnd.stardivision.writer';
  l_file_content_tab('see'):='application/vnd.seemail';
  l_file_content_tab('seed'):='application/vnd.fdsn.seed';
  l_file_content_tab('sema'):='application/vnd.sema';
  l_file_content_tab('semd'):='application/vnd.semd';
  l_file_content_tab('semf'):='application/vnd.semf';
  l_file_content_tab('ser'):='application/java-serialized-object';
  l_file_content_tab('setpay'):='application/set-payment-initiation';
  l_file_content_tab('setreg'):='application/set-registration-initiation';
  l_file_content_tab('sfd-hdstx'):='application/vnd.hydrostatix.sof-data';
  l_file_content_tab('sfs'):='application/vnd.spotfire.sfs';
  l_file_content_tab('sfv'):='text/x-sfv';
  l_file_content_tab('sgi'):='image/sgi';
  l_file_content_tab('sgl'):='application/vnd.stardivision.writer-global';
  l_file_content_tab('sgm'):='text/sgml';
  l_file_content_tab('sgml'):='text/sgml';
  l_file_content_tab('sh'):='application/x-sh';
  l_file_content_tab('shar'):='application/x-shar';
  l_file_content_tab('shf'):='application/shf+xml';
  l_file_content_tab('sid'):='image/x-mrsid-image';
  l_file_content_tab('sig'):='application/pgp-signature';
  l_file_content_tab('sil'):='audio/silk';
  l_file_content_tab('silo'):='model/mesh';
  l_file_content_tab('sis'):='application/vnd.symbian.install';
  l_file_content_tab('sisx'):='application/vnd.symbian.install';
  l_file_content_tab('sit'):='application/x-stuffit';
  l_file_content_tab('sitx'):='application/x-stuffitx';
  l_file_content_tab('skd'):='application/vnd.koan';
  l_file_content_tab('skm'):='application/vnd.koan';
  l_file_content_tab('skp'):='application/vnd.koan';
  l_file_content_tab('skt'):='application/vnd.koan';
  l_file_content_tab('sldm'):='application/vnd.ms-powerpoint.slide.macroenabled.12';
  l_file_content_tab('sldx'):='application/vnd.openxmlformats-officedocument.presentationml.slide';
  l_file_content_tab('slt'):='application/vnd.epson.salt';
  l_file_content_tab('sm'):='application/vnd.stepmania.stepchart';
  l_file_content_tab('smf'):='application/vnd.stardivision.math';
  l_file_content_tab('smi'):='application/smil+xml';
  l_file_content_tab('smil'):='application/smil+xml';
  l_file_content_tab('smv'):='video/x-smv';
  l_file_content_tab('smzip'):='application/vnd.stepmania.package';
  l_file_content_tab('snd'):='audio/basic';
  l_file_content_tab('snf'):='application/x-font-snf';
  l_file_content_tab('so'):='application/octet-stream';
  l_file_content_tab('spc'):='application/x-pkcs7-certificates';
  l_file_content_tab('spf'):='application/vnd.yamaha.smaf-phrase';
  l_file_content_tab('spl'):='application/x-futuresplash';
  l_file_content_tab('spot'):='text/vnd.in3d.spot';
  l_file_content_tab('spp'):='application/scvp-vp-response';
  l_file_content_tab('spq'):='application/scvp-vp-request';
  l_file_content_tab('spx'):='audio/ogg';
  l_file_content_tab('sql'):='application/x-sql';
  l_file_content_tab('src'):='application/x-wais-source';
  l_file_content_tab('srt'):='application/x-subrip';
  l_file_content_tab('sru'):='application/sru+xml';
  l_file_content_tab('srx'):='application/sparql-results+xml';
  l_file_content_tab('ssdl'):='application/ssdl+xml';
  l_file_content_tab('sse'):='application/vnd.kodak-descriptor';
  l_file_content_tab('ssf'):='application/vnd.epson.ssf';
  l_file_content_tab('ssml'):='application/ssml+xml';
  l_file_content_tab('st'):='application/vnd.sailingtracker.track';
  l_file_content_tab('stc'):='application/vnd.sun.xml.calc.template';
  l_file_content_tab('std'):='application/vnd.sun.xml.draw.template';
  l_file_content_tab('stf'):='application/vnd.wt.stf';
  l_file_content_tab('sti'):='application/vnd.sun.xml.impress.template';
  l_file_content_tab('stk'):='application/hyperstudio';
  l_file_content_tab('stl'):='application/vnd.ms-pki.stl';
  l_file_content_tab('str'):='application/vnd.pg.format';
  l_file_content_tab('stw'):='application/vnd.sun.xml.writer.template';
  l_file_content_tab('sub'):='image/vnd.dvb.subtitle';
  l_file_content_tab('sub'):='text/vnd.dvb.subtitle';
  l_file_content_tab('sus'):='application/vnd.sus-calendar';
  l_file_content_tab('susp'):='application/vnd.sus-calendar';
  l_file_content_tab('sv4cpio'):='application/x-sv4cpio';
  l_file_content_tab('sv4crc'):='application/x-sv4crc';
  l_file_content_tab('svc'):='application/vnd.dvb.service';
  l_file_content_tab('svd'):='application/vnd.svd';
  l_file_content_tab('svg'):='image/svg+xml';
  l_file_content_tab('svgz'):='image/svg+xml';
  l_file_content_tab('swa'):='application/x-director';
  l_file_content_tab('swf'):='application/x-shockwave-flash';
  l_file_content_tab('swi'):='application/vnd.aristanetworks.swi';
  l_file_content_tab('sxc'):='application/vnd.sun.xml.calc';
  l_file_content_tab('sxd'):='application/vnd.sun.xml.draw';
  l_file_content_tab('sxg'):='application/vnd.sun.xml.writer.global';
  l_file_content_tab('sxi'):='application/vnd.sun.xml.impress';
  l_file_content_tab('sxm'):='application/vnd.sun.xml.math';
  l_file_content_tab('sxw'):='application/vnd.sun.xml.writer';
  l_file_content_tab('t'):='text/troff';
  l_file_content_tab('t3'):='application/x-t3vm-image';
  l_file_content_tab('taglet'):='application/vnd.mynfc';
  l_file_content_tab('tao'):='application/vnd.tao.intent-module-archive';
  l_file_content_tab('tar'):='application/x-tar';
  l_file_content_tab('tcap'):='application/vnd.3gpp2.tcap';
  l_file_content_tab('tcl'):='application/x-tcl';
  l_file_content_tab('teacher'):='application/vnd.smart.teacher';
  l_file_content_tab('tei'):='application/tei+xml';
  l_file_content_tab('teicorpus'):='application/tei+xml';
  l_file_content_tab('tex'):='application/x-tex';
  l_file_content_tab('texi'):='application/x-texinfo';
  l_file_content_tab('texinfo'):='application/x-texinfo';
  l_file_content_tab('text'):='text/plain';
  l_file_content_tab('tfi'):='application/thraud+xml';
  l_file_content_tab('tfm'):='application/x-tex-tfm';
  l_file_content_tab('tga'):='image/x-tga';
  l_file_content_tab('thmx'):='application/vnd.ms-officetheme';
  l_file_content_tab('tif'):='image/tiff';
  l_file_content_tab('tiff'):='image/tiff';
  l_file_content_tab('tmo'):='application/vnd.tmobile-livetv';
  l_file_content_tab('torrent'):='application/x-bittorrent';
  l_file_content_tab('tpl'):='application/vnd.groove-tool-template';
  l_file_content_tab('tpt'):='application/vnd.trid.tpt';
  l_file_content_tab('tr'):='text/troff';
  l_file_content_tab('tra'):='application/vnd.trueapp';
  l_file_content_tab('trm'):='application/x-msterminal';
  l_file_content_tab('tsd'):='application/timestamped-data';
  l_file_content_tab('tsv'):='text/tab-separated-values';
  l_file_content_tab('ttc'):='application/x-font-ttf';
  l_file_content_tab('ttf'):='application/x-font-ttf';
  l_file_content_tab('ttl'):='text/turtle';
  l_file_content_tab('twd'):='application/vnd.simtech-mindmapper';
  l_file_content_tab('twds'):='application/vnd.simtech-mindmapper';
  l_file_content_tab('txd'):='application/vnd.genomatix.tuxedo';
  l_file_content_tab('txf'):='application/vnd.mobius.txf';
  l_file_content_tab('txt'):='text/plain';
  l_file_content_tab('u32'):='application/x-authorware-bin';
  l_file_content_tab('udeb'):='application/x-debian-package';
  l_file_content_tab('ufd'):='application/vnd.ufdl';
  l_file_content_tab('ufdl'):='application/vnd.ufdl';
  l_file_content_tab('ulx'):='application/x-glulx';
  l_file_content_tab('umj'):='application/vnd.umajin';
  l_file_content_tab('unityweb'):='application/vnd.unity';
  l_file_content_tab('uoml'):='application/vnd.uoml+xml';
  l_file_content_tab('uri'):='text/uri-list';
  l_file_content_tab('uris'):='text/uri-list';
  l_file_content_tab('urls'):='text/uri-list';
  l_file_content_tab('ustar'):='application/x-ustar';
  l_file_content_tab('utz'):='application/vnd.uiq.theme';
  l_file_content_tab('uu'):='text/x-uuencode';
  l_file_content_tab('uva'):='audio/vnd.dece.audio';
  l_file_content_tab('uvd'):='application/vnd.dece.data';
  l_file_content_tab('uvf'):='application/vnd.dece.data';
  l_file_content_tab('uvg'):='image/vnd.dece.graphic';
  l_file_content_tab('uvh'):='video/vnd.dece.hd';
  l_file_content_tab('uvi'):='image/vnd.dece.graphic';
  l_file_content_tab('uvm'):='video/vnd.dece.mobile';
  l_file_content_tab('uvp'):='video/vnd.dece.pd';
  l_file_content_tab('uvs'):='video/vnd.dece.sd';
  l_file_content_tab('uvt'):='application/vnd.dece.ttml+xml';
  l_file_content_tab('uvu'):='video/vnd.uvvu.mp4';
  l_file_content_tab('uvv'):='video/vnd.dece.video';
  l_file_content_tab('uvva'):='audio/vnd.dece.audio';
  l_file_content_tab('uvvd'):='application/vnd.dece.data';
  l_file_content_tab('uvvf'):='application/vnd.dece.data';
  l_file_content_tab('uvvg'):='image/vnd.dece.graphic';
  l_file_content_tab('uvvh'):='video/vnd.dece.hd';
  l_file_content_tab('uvvi'):='image/vnd.dece.graphic';
  l_file_content_tab('uvvm'):='video/vnd.dece.mobile';
  l_file_content_tab('uvvp'):='video/vnd.dece.pd';
  l_file_content_tab('uvvs'):='video/vnd.dece.sd';
  l_file_content_tab('uvvt'):='application/vnd.dece.ttml+xml';
  l_file_content_tab('uvvu'):='video/vnd.uvvu.mp4';
  l_file_content_tab('uvvv'):='video/vnd.dece.video';
  l_file_content_tab('uvvx'):='application/vnd.dece.unspecified';
  l_file_content_tab('uvvz'):='application/vnd.dece.zip';
  l_file_content_tab('uvx'):='application/vnd.dece.unspecified';
  l_file_content_tab('uvz'):='application/vnd.dece.zip';
  l_file_content_tab('vcard'):='text/vcard';
  l_file_content_tab('vcd'):='application/x-cdlink';
  l_file_content_tab('vcf'):='text/x-vcard';
  l_file_content_tab('vcg'):='application/vnd.groove-vcard';
  l_file_content_tab('vcs'):='text/x-vcalendar';
  l_file_content_tab('vcx'):='application/vnd.vcx';
  l_file_content_tab('vis'):='application/vnd.visionary';
  l_file_content_tab('viv'):='video/vnd.vivo';
  l_file_content_tab('vob'):='video/x-ms-vob';
  l_file_content_tab('vor'):='application/vnd.stardivision.writer';
  l_file_content_tab('vox'):='application/x-authorware-bin';
  l_file_content_tab('vrml'):='model/vrml';
  l_file_content_tab('vsd'):='application/vnd.visio';
  l_file_content_tab('vsf'):='application/vnd.vsf';
  l_file_content_tab('vss'):='application/vnd.visio';
  l_file_content_tab('vst'):='application/vnd.visio';
  l_file_content_tab('vsw'):='application/vnd.visio';
  l_file_content_tab('vtu'):='model/vnd.vtu';
  l_file_content_tab('vxml'):='application/voicexml+xml';
  l_file_content_tab('w3d'):='application/x-director';
  l_file_content_tab('wad'):='application/x-doom';
  l_file_content_tab('wav'):='audio/x-wav';
  l_file_content_tab('wax'):='audio/x-ms-wax';
  l_file_content_tab('wbmp'):='image/vnd.wap.wbmp';
  l_file_content_tab('wbs'):='application/vnd.criticaltools.wbs+xml';
  l_file_content_tab('wbxml'):='application/vnd.wap.wbxml';
  l_file_content_tab('wcm'):='application/vnd.ms-works';
  l_file_content_tab('wdb'):='application/vnd.ms-works';
  l_file_content_tab('wdp'):='image/vnd.ms-photo';
  l_file_content_tab('weba'):='audio/webm';
  l_file_content_tab('webm'):='video/webm';
  l_file_content_tab('webp'):='image/webp';
  l_file_content_tab('wg'):='application/vnd.pmi.widget';
  l_file_content_tab('wgt'):='application/widget';
  l_file_content_tab('wks'):='application/vnd.ms-works';
  l_file_content_tab('wm'):='video/x-ms-wm';
  l_file_content_tab('wma'):='audio/x-ms-wma';
  l_file_content_tab('wmd'):='application/x-ms-wmd';
  l_file_content_tab('wmf'):='application/x-msmetafile';
  l_file_content_tab('wml'):='text/vnd.wap.wml';
  l_file_content_tab('wmlc'):='application/vnd.wap.wmlc';
  l_file_content_tab('wmls'):='text/vnd.wap.wmlscript';
  l_file_content_tab('wmlsc'):='application/vnd.wap.wmlscriptc';
  l_file_content_tab('wmv'):='video/x-ms-wmv';
  l_file_content_tab('wmx'):='video/x-ms-wmx';
  l_file_content_tab('wmz'):='application/x-ms-wmz';
  l_file_content_tab('wmz'):='application/x-msmetafile';
  l_file_content_tab('woff'):='application/font-woff';
  l_file_content_tab('wpd'):='application/vnd.wordperfect';
  l_file_content_tab('wpl'):='application/vnd.ms-wpl';
  l_file_content_tab('wps'):='application/vnd.ms-works';
  l_file_content_tab('wqd'):='application/vnd.wqd';
  l_file_content_tab('wri'):='application/x-mswrite';
  l_file_content_tab('wrl'):='model/vrml';
  l_file_content_tab('wsdl'):='application/wsdl+xml';
  l_file_content_tab('wspolicy'):='application/wspolicy+xml';
  l_file_content_tab('wtb'):='application/vnd.webturbo';
  l_file_content_tab('wvx'):='video/x-ms-wvx';
  l_file_content_tab('x32'):='application/x-authorware-bin';
  l_file_content_tab('x3d'):='model/x3d+xml';
  l_file_content_tab('x3db'):='model/x3d+binary';
  l_file_content_tab('x3dbz'):='model/x3d+binary';
  l_file_content_tab('x3dv'):='model/x3d+vrml';
  l_file_content_tab('x3dvz'):='model/x3d+vrml';
  l_file_content_tab('x3dz'):='model/x3d+xml';
  l_file_content_tab('xaml'):='application/xaml+xml';
  l_file_content_tab('xap'):='application/x-silverlight-app';
  l_file_content_tab('xar'):='application/vnd.xara';
  l_file_content_tab('xbap'):='application/x-ms-xbap';
  l_file_content_tab('xbd'):='application/vnd.fujixerox.docuworks.binder';
  l_file_content_tab('xbm'):='image/x-xbitmap';
  l_file_content_tab('xdf'):='application/xcap-diff+xml';
  l_file_content_tab('xdm'):='application/vnd.syncml.dm+xml';
  l_file_content_tab('xdp'):='application/vnd.adobe.xdp+xml';
  l_file_content_tab('xdssc'):='application/dssc+xml';
  l_file_content_tab('xdw'):='application/vnd.fujixerox.docuworks';
  l_file_content_tab('xenc'):='application/xenc+xml';
  l_file_content_tab('xer'):='application/patch-ops-error+xml';
  l_file_content_tab('xfdf'):='application/vnd.adobe.xfdf';
  l_file_content_tab('xfdl'):='application/vnd.xfdl';
  l_file_content_tab('xht'):='application/xhtml+xml';
  l_file_content_tab('xhtml'):='application/xhtml+xml';
  l_file_content_tab('xhvml'):='application/xv+xml';
  l_file_content_tab('xif'):='image/vnd.xiff';
  l_file_content_tab('xla'):='application/vnd.ms-excel';
  l_file_content_tab('xlam'):='application/vnd.ms-excel.addin.macroenabled.12';
  l_file_content_tab('xlc'):='application/vnd.ms-excel';
  l_file_content_tab('xlf'):='application/x-xliff+xml';
  l_file_content_tab('xlm'):='application/vnd.ms-excel';
  l_file_content_tab('xls'):='application/vnd.ms-excel';
  l_file_content_tab('xlsb'):='application/vnd.ms-excel.sheet.binary.macroenabled.12';
  l_file_content_tab('xlsm'):='application/vnd.ms-excel.sheet.macroenabled.12';
  l_file_content_tab('xlsx'):='application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';
  l_file_content_tab('xlt'):='application/vnd.ms-excel';
  l_file_content_tab('xltm'):='application/vnd.ms-excel.template.macroenabled.12';
  l_file_content_tab('xltx'):='application/vnd.openxmlformats-officedocument.spreadsheetml.template';
  l_file_content_tab('xlw'):='application/vnd.ms-excel';
  l_file_content_tab('xm'):='audio/xm';
  l_file_content_tab('xml'):='application/xml';
  l_file_content_tab('xo'):='application/vnd.olpc-sugar';
  l_file_content_tab('xop'):='application/xop+xml';
  l_file_content_tab('xpi'):='application/x-xpinstall';
  l_file_content_tab('xpl'):='application/xproc+xml';
  l_file_content_tab('xpm'):='image/x-xpixmap';
  l_file_content_tab('xpr'):='application/vnd.is-xpr';
  l_file_content_tab('xps'):='application/vnd.ms-xpsdocument';
  l_file_content_tab('xpw'):='application/vnd.intercon.formnet';
  l_file_content_tab('xpx'):='application/vnd.intercon.formnet';
  l_file_content_tab('xsl'):='application/xml';
  l_file_content_tab('xslt'):='application/xslt+xml';
  l_file_content_tab('xsm'):='application/vnd.syncml+xml';
  l_file_content_tab('xspf'):='application/xspf+xml';
  l_file_content_tab('xul'):='application/vnd.mozilla.xul+xml';
  l_file_content_tab('xvm'):='application/xv+xml';
  l_file_content_tab('xvml'):='application/xv+xml';
  l_file_content_tab('xwd'):='image/x-xwindowdump';
  l_file_content_tab('xyz'):='chemical/x-xyz';
  l_file_content_tab('xz'):='application/x-xz';
  l_file_content_tab('yang'):='application/yang';
  l_file_content_tab('yin'):='application/yin+xml';
  l_file_content_tab('z1'):='application/x-zmachine';
  l_file_content_tab('z2'):='application/x-zmachine';
  l_file_content_tab('z3'):='application/x-zmachine';
  l_file_content_tab('z4'):='application/x-zmachine';
  l_file_content_tab('z5'):='application/x-zmachine';
  l_file_content_tab('z6'):='application/x-zmachine';
  l_file_content_tab('z7'):='application/x-zmachine';
  l_file_content_tab('z8'):='application/x-zmachine';
  l_file_content_tab('zaz'):='application/vnd.zzazz.deck+xml';
  l_file_content_tab('zip'):='application/zip';
  l_file_content_tab('zir'):='application/vnd.zul';
  l_file_content_tab('zirz'):='application/vnd.zul';
  l_file_content_tab('zmm'):='application/vnd.handheld-entertainment+xml';
end init_file_content_types;
begin
  l_file_extension:=substr(p_file_name,instr(p_file_name,'.',-1)+1);
  if l_file_content_tab.exists(lower(l_file_extension)) then
    l_file_content_type:=l_file_content_tab(lower(l_file_extension));
  else
    init_file_content_types;
    if l_file_content_tab.exists(lower(l_file_extension)) then
      l_file_content_type:=l_file_content_tab(lower(l_file_extension));
    end if;
  end if;
  return l_file_content_type;
end file_content_type;


function object_ddl(p_object_type in varchar2, p_object_name in varchar2, p_owner in varchar2) return clob is
l_ddl clob;
l_sep varchar2(2);
l_line varchar2(32767);

procedure w(p_text in varchar2) is
begin
  dbms_lob.writeappend(l_ddl,length(p_text),p_text);
end;

procedure wl(p_text in varchar2) is
begin
  w(p_text||chr(10));
end;

function column_ref(p_column_name in varchar2) return varchar2 is
begin
  return case when regexp_like(p_column_name,'^[A-Z][A-Z0-9_$#]*$') then p_column_name else '"'||p_column_name||'"' end;
end;

function index_ddl(p_index_owner in varchar2, p_index_name in varchar2, p_table_owner in varchar2, p_table_name in varchar2, p_uniqueness in varchar2, p_tablespace in varchar2) return varchar2 is
l_idx varchar2(4000);
l_isep varchar2(2);
begin
  l_idx:='create '||case when p_uniqueness='UNIQUE' then 'unique ' end||'index '||p_index_owner||'.'||p_index_name||' on '||p_table_owner||'.'||p_table_name||' (';
  for cc in (
  select dic.column_name from dba_ind_columns dic
  where dic.index_owner=p_index_owner and dic.index_name=p_index_name order by dic.column_position
  ) loop
    l_idx:=l_idx||l_isep||column_ref(cc.column_name);
    l_isep:=', ';
  end loop;
  l_idx:=l_idx||')';
  if p_tablespace is not null then
    l_idx:=l_idx||chr(10)||'tablespace '||p_tablespace;
  end if;
  return l_idx||';';
end;
begin
if p_object_type in ('PACKAGE','PACKAGE BODY','PROCEDURE','FUNCTION','TYPE','TYPE BODY','TRIGGER','JAVA SOURCE') then
  dbms_lob.createtemporary(l_ddl,true);
  w('create or replace ');
  for c in (
  select ds.text from dba_source ds
  where ds.owner=p_owner and ds.name=p_object_name and ds.type=p_object_type
  order by ds.line
  ) loop
    w(c.text);
  end loop;
  if dbms_lob.getlength(l_ddl)<=18 then
    dbms_lob.freetemporary(l_ddl);
    return null;
  end if;
elsif p_object_type='VIEW' then
  --dba_views.text is a long, which a plsql fetch caps at 32767 bytes; read the view$ text piecewise
  for c in (
  select
  v.rowid row_id
  from
  dba_objects do,
  sys.view$ v
  where
  do.owner=p_owner and
  do.object_name=p_object_name and
  do.object_type='VIEW' and
  do.object_id=v.obj#
  ) loop
    dbms_lob.createtemporary(l_ddl,true);
    w('create or replace view '||p_owner||'.'||p_object_name);
    --the view's column names can differ from its query's aliases and are not part of view$; an invalid view can have none
    l_sep:=' (';
    for cc in (
    select dtc.column_name from dba_tab_columns dtc
    where dtc.owner=p_owner and dtc.table_name=p_object_name order by dtc.column_id
    ) loop
      w(l_sep||column_ref(cc.column_name));
      l_sep:=', ';
    end loop;
    w(case when l_sep=', ' then ')' end||' as '||chr(10));
    dbms_lob.append(l_ddl,long_to_clob('SYS.VIEW$','TEXT',c.row_id));
  end loop;
elsif p_object_type='TABLE' then
  dbms_lob.createtemporary(l_ddl,true);
  for c in (
  select
  dt.temporary,
  dt.duration,
  trim(dt.cache) cache,
  dt.result_cache,
  dt.tablespace_name,
  dt.pct_free,
  dt.ini_trans,
  dt.max_trans,
  dt.logging,
  dt.compression,
  dt.monitoring,
  dt.degree
  from
  dba_tables dt
  where
  dt.owner=p_owner and
  dt.table_name=p_object_name
  ) loop
    wl('create'||case when c.temporary='Y' then ' global temporary' end||' table '||p_owner||'.'||p_object_name);
    wl('(');
    for cc in (
    select
    dtc.column_name,
    dtc.data_type,
    dtc.data_length,
    dtc.data_precision,
    dtc.data_scale,
    dtc.nullable,
    dtc.data_default,
    dtc.char_length,
    dtc.char_used,
    row_number() over (order by dtc.column_id) rn
    from
    dba_tab_columns dtc
    where
    dtc.owner=p_owner and
    dtc.table_name=p_object_name
    order by
    dtc.column_id
    ) loop
      l_line:='  '||case when cc.rn>1 then ', ' end||column_ref(cc.column_name)||' '||
        case
          when cc.data_type='NUMBER' and cc.data_precision is not null then 'number('||cc.data_precision||case when cc.data_scale>0 then ','||cc.data_scale end||')'
          when cc.data_type='NUMBER' then 'number'
          when cc.data_type in ('VARCHAR2','NVARCHAR2','CHAR','NCHAR','RAW') then lower(cc.data_type)||'('||case when cc.char_used='C' then cc.char_length||' char' else to_char(cc.data_length) end||')'
          when cc.data_type='FLOAT' then 'float('||cc.data_precision||')'
          else lower(cc.data_type)
        end;
      if cc.data_default is not null then
        l_line:=l_line||' default '||trim(cc.data_default);
      end if;
      if cc.nullable='N' then
        l_line:=l_line||' not null';
      end if;
      wl(l_line);
    end loop;
    wl(')');
    if c.temporary='Y' then
      wl('on commit '||case when c.duration='SYS$SESSION' then 'preserve' else 'delete' end||' rows');
      if c.result_cache<>'NO' then
        wl('result_cache (mode '||lower(c.result_cache)||')');
      end if;
      if c.cache='Y' then
        wl('cache;');
      end if;
    else
      if c.tablespace_name is not null then
        wl('tablespace '||c.tablespace_name);
      end if;
      if c.result_cache<>'NO' then
        wl('result_cache (mode '||lower(c.result_cache)||')');
      end if;
      wl('pctfree '||c.pct_free);
      wl('initrans '||c.ini_trans);
      wl('maxtrans '||c.max_trans);
      wl(case when c.logging='YES' then 'logging' else 'nologging' end);
      wl(case when c.compression='ENABLED' then 'compress' else 'nocompress' end);
      wl(case when c.cache='Y' then 'cache' else 'nocache' end);
      wl(case when trim(c.degree)='1' then 'noparallel' else 'parallel '||trim(c.degree) end);
      w(case when c.monitoring='YES' then 'monitoring;' else 'nomonitoring;' end);
    end if;
  end loop;
  -- append constraints
  for c in (
  select
  dc.constraint_name,
  dc.constraint_type,
  case when dc.constraint_type='P' then 'primary key' when dc.constraint_type='U' then 'unique' end constraint_keyword,
  (select listagg(dcc.column_name,', ') within group (order by dcc.position) from dba_cons_columns dcc where dcc.owner=dc.owner and dcc.constraint_name=dc.constraint_name) col_list,
  (select drc.owner||'.'||drc.table_name||' ('||(select listagg(drcc.column_name,', ') within group (order by drcc.position) from dba_cons_columns drcc where drcc.owner=drc.owner and drcc.constraint_name=drc.constraint_name)||')' from dba_constraints drc where drc.owner=dc.r_owner and drc.constraint_name=dc.r_constraint_name) ref_table
  from
  dba_constraints dc
  where
  dc.owner=p_owner and
  dc.table_name=p_object_name and
  dc.constraint_type in ('P','U','R')
  order by
  decode(dc.constraint_type,'P',1,'U',2,'R',3)
  ) loop
    wl(chr(10)||'alter table '||p_owner||'.'||p_object_name||' add constraint '||c.constraint_name||
      case c.constraint_type
        when 'R' then ' foreign key ('||c.col_list||') references '||c.ref_table
        else ' '||c.constraint_keyword||' ('||c.col_list||')'
      end||';');
  end loop;
  -- append indexes
  for c in (
  select
  di.owner idx_owner,
  di.index_name,
  di.uniqueness,
  di.tablespace_name
  from
  dba_indexes di
  where
  di.table_owner=p_owner and
  di.table_name=p_object_name and
  di.index_type<>'LOB' and
  not exists (select null from dba_constraints dc where dc.owner=di.table_owner and dc.table_name=di.table_name and dc.constraint_name=di.index_name and dc.constraint_type in ('P','U'))
  order by
  di.index_name
  ) loop
    wl(chr(10)||index_ddl(c.idx_owner,c.index_name,p_owner,p_object_name,c.uniqueness,c.tablespace_name));
  end loop;
  -- append synonyms
  for c in (select ds.owner syn_owner,ds.synonym_name from dba_synonyms ds where ds.table_owner=p_owner and ds.table_name=p_object_name order by ds.owner,ds.synonym_name) loop
    wl(chr(10)||'create'||case when c.syn_owner='PUBLIC' then ' public' end||' synonym '||c.syn_owner||'.'||c.synonym_name||' for '||p_owner||'.'||p_object_name||';');
  end loop;
elsif p_object_type='SEQUENCE' then
  for c in (
  select
  ds.min_value,
  ds.max_value,
  ds.increment_by,
  ds.cache_size,
  ds.order_flag,
  ds.cycle_flag
  from
  dba_sequences ds
  where
  ds.sequence_owner=p_owner and
  ds.sequence_name=p_object_name
  ) loop
    l_ddl:='create sequence '||p_owner||'.'||p_object_name||
      ' minvalue '||c.min_value||' maxvalue '||c.max_value||
      ' increment by '||c.increment_by||
      case when c.cache_size>0 then ' cache '||c.cache_size else ' nocache' end||
      case when c.order_flag='Y' then ' order' else ' noorder' end||
      case when c.cycle_flag='Y' then ' cycle' else ' nocycle' end;
  end loop;
elsif p_object_type='SYNONYM' then
  for c in (select ds.table_owner,ds.table_name,ds.db_link from dba_synonyms ds where ds.owner=p_owner and ds.synonym_name=p_object_name) loop
    l_ddl:='create'||case when p_owner='PUBLIC' then ' public' end||' synonym '||p_owner||'.'||p_object_name||' for '||c.table_owner||'.'||c.table_name||case when c.db_link is not null then '@'||c.db_link end;
  end loop;
elsif p_object_type='INDEX' then
  for c in (
  select
  di.uniqueness,
  di.table_owner,
  di.table_name,
  di.tablespace_name
  from
  dba_indexes di
  where
  di.owner=p_owner and
  di.index_name=p_object_name
  ) loop
    l_ddl:=index_ddl(p_owner,p_object_name,c.table_owner,c.table_name,c.uniqueness,c.tablespace_name);
  end loop;
elsif p_object_type='MATERIALIZED VIEW' then
  for c in (select dmv.query from dba_mviews dmv where dmv.owner=p_owner and dmv.mview_name=p_object_name) loop
    l_ddl:='create materialized view '||p_owner||'.'||p_object_name||' as '||chr(10)||c.query;
  end loop;
elsif p_object_type='DATABASE LINK' then
  for c in (select ddl.username,ddl.host from dba_db_links ddl where ddl.owner=p_owner and ddl.db_link=p_object_name) loop
    l_ddl:='create database link '||p_object_name||' connect to '||c.username||' using '''||c.host||'''';
  end loop;
end if;
return l_ddl;
exception when others then return null;
end object_ddl;


end xxen_util;
/

