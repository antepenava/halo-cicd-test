-- liquibase formatted sql
-- changeset HALO:1764246102843 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\is_number.sql
-- sqlcl_snapshot src/database/halo/functions/is_number.sql:null:7724b99cad8a2513c68874d34cddb5865f7e1ae8:create

create or replace function halo.is_number (
    p_string in varchar2
) return int is
    v_new_num number;
begin
    v_new_num := to_number ( p_string );
    return 1;
exception
    when value_error then
        return 0;
end is_number;
/

