-- liquibase formatted sql
-- changeset HALO:1764246523080 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_set_session_tz.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_set_session_tz.sql:null:64ef88f91d68a10941dd6b4712aa8707d59096ec:create

create or replace procedure halo.gom_set_session_tz is
begin
    declare
        tz varchar2(255);
    begin
        select
            nvl(dbtimezone, '+00:00')
        into tz
        from
            dual;

        apex_util.set_session_time_zone(tz);
    end;
end;
/

