-- liquibase formatted sql
-- changeset HALO:1764243443343 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\apex_error_handling.sql
-- sqlcl_snapshot src/database/halo/functions/apex_error_handling.sql:null:4f0d5296cc8ad8562a302a1efe8211c4b8e504aa:create

create or replace function halo.apex_error_handling (
    p_error in apex_error.t_error
) return apex_error.t_error_result is 
------------------------------------------------ 
-- Purpose:            Pt. not used 
-- Input/Output:       -- 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
    l_result          apex_error.t_error_result;
    l_reference_id    number;
    l_constraint_name varchar2(255);
begin
    l_result := apex_error.init_error_result(p_error => p_error);
    l_result.display_location := apex_error.c_inline_in_notification;
    return l_result;
end apex_error_handling;
/

