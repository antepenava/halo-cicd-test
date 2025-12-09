-- liquibase formatted sql
-- changeset HALO:1764243457652 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_decode_yesno.sql
-- sqlcl_snapshot src/database/halo/functions/gom_decode_yesno.sql:null:5a10192d1ab7d37cba63f807fd6e92d4d085f695:create

create or replace function halo.gom_decode_yesno (
    p_value number
) return varchar2 as
    l_decoded varchar2(100);
begin
    if p_value = 1 then
        return 'Yes';
    elsif p_value = 0 then
        return 'No';
    else
        return null;
    end if;
end;
/

