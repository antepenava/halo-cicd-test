-- liquibase formatted sql
-- changeset HALO:1764243468977 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_local_timestamp.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_local_timestamp.sql:null:866cc588b513479b712a84a2541480501b3a88d7:create

create or replace function halo.gom_get_local_timestamp (
    p_timestring   in varchar2,
    p_formatstring varchar2
) return timestamp is
    p_localtimestamp timestamp;
begin
    select
        to_timestamp_tz(p_timestring, p_formatstring) at time zone dbtimezone
    into p_localtimestamp
    from
        dual;

    return p_localtimestamp;
exception
    when others then
        return null;
end;
/

