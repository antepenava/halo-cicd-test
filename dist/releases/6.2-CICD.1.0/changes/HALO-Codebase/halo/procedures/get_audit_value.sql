-- liquibase formatted sql
-- changeset HALO:1764246455035 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\get_audit_value.sql
-- sqlcl_snapshot src/database/halo/procedures/get_audit_value.sql:null:b0694f2cee518b73b3d7f3ff8e6c34fd073a99f0:create

create or replace procedure halo.get_audit_value (
    p_item_name        in varchar2 default null,
    p_page_id          in varchar2,
    p_value            in varchar2,
    p_decode_value     out varchar2,
    p_label            out varchar2,
    p_interactive_grid number default 0,
    p_master_id        in number default null,
    p_source_name      in varchar2 default null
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
-- Changes:            1.0, 2019-11-24 Created (PSP) 
--                     2.0, 2020-01-26 PSP Added support for interactive grid columns 
--                     3.0, 2020-02-21 PSP Added support for child_sequence_no (HALO 2.2) 
--                     4.0, 2020-11-22 PSP, Updated to use GOM_TEXT_FROM_LOV instead of APEX function
--                     5.0, 2021-05-07 psp, Updated to to insert configured items into the Keyword list, added l_lov_sql
--                     6.0, 2021-05-07 psp, added p_source_name
--                     7.0, 2022-09-23 DAL, Moved to AUDITING package. 
------------------------------------------------  

begin
    auditing.get_audit_value(
        p_in_item_name        => p_item_name,
        p_in_page_id          => p_page_id,
        p_in_value            => p_value,
        p_in_interactive_grid => p_interactive_grid,
        p_in_master_id        => p_master_id,
        p_in_source_name      => p_source_name,
        p_out_decode_value    => p_decode_value,
        p_out_label           => p_label
    );
end get_audit_value;
/

