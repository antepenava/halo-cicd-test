-- liquibase formatted sql
-- changeset HALO:1764246455124 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\get_audit_values.sql
-- sqlcl_snapshot src/database/halo/procedures/get_audit_values.sql:null:7b7253df98ca74df345c6a19e7436011650640cc:create

create or replace procedure halo.get_audit_values (
    p_item_name        in varchar2 default null,
    p_page_id          in varchar2,
    p_value            in varchar2,
    p_decode_value     out varchar2,
    p_label            out varchar2,
    p_interactive_grid number default 0,
    p_master_id        in number default null,
    p_source_name      in varchar2 default null,
    p_value_old        in varchar2,
    p_decode_value_old out varchar2
) as 
------------------------------------------------ 
-- Purpose:            Gets the decoded value for items (the decoded value is inserted into the audit log to decouple the value from code list maintenance in HALO) 
-- Input/Output:       p_item_name: Name of the APEX item being audited 
--                     p_page_id: ID of the APEX page 
--                     p_value: The value to decode 
--                     p_decode_value: The decode value of the input value 
--                     p_label: The label to use in the Audit log 
--                     p_interactive_grid: 1: Use logic for interactive grid columns, else use logic for normal page items 
--                     p_source_name: Name of source field (use this OR p_item_name)
-- Changes:            1.0, 2022-08-01 PSP, Created as a copy of GET_AUDIT_VALUE - Added support for "old" values (JIRA HLP-1904) 
--                     2.0, 2022-09-23 DAL, Moved to AUDITING package. 
------------------------------------------------  

begin
    auditing.get_audit_values(
        p_in_item_name         => p_item_name,
        p_in_page_id           => p_page_id,
        p_in_value             => p_value,
        p_in_interactive_grid  => p_interactive_grid,
        p_in_master_id         => p_master_id,
        p_in_source_name       => p_source_name,
        p_in_value_old         => p_value_old,
        p_out_decode_value     => p_decode_value,
        p_out_label            => p_label,
        p_out_decode_value_old => p_decode_value_old
    );
end get_audit_values;
/

