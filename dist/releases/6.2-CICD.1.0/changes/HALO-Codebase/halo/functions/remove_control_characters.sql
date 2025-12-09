-- liquibase formatted sql
-- changeset HALO:1764246103382 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\remove_control_characters.sql
-- sqlcl_snapshot src/database/halo/functions/remove_control_characters.sql:null:9ad65e473bdb878994c33443092b3b9ae5db78a5:create

create or replace function halo.remove_control_characters (
    p_input_string in varchar2
) return varchar2 is
    v_output_string varchar2(32767);
begin
    for i in 1..length(p_input_string) loop
        if ascii(substr(p_input_string, i, 1)) >= 32 then
            v_output_string := v_output_string
                               || substr(p_input_string, i, 1);
        end if;
    end loop;

    return v_output_string;
end remove_control_characters;
/

