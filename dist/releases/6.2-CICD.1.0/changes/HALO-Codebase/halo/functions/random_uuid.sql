-- liquibase formatted sql
-- changeset HALO:1764246103265 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\random_uuid.sql
-- sqlcl_snapshot src/database/halo/functions/random_uuid.sql:null:9072988856a526289658f7465e6e679b12103b0b:create

create or replace function halo.random_uuid return varchar2 is
    v_uuid varchar2(40);
begin
    select
        regexp_replace(
            rawtohex(sys_guid()),
            '([A-F0-9]{8})([A-F0-9]{4})([A-F0-9]{4})([A-F0-9]{4})([A-F0-9]{12})',
            '\1-\2-\3-\4-\5'
        )
    into v_uuid
    from
        dual;

    return v_uuid;
end random_uuid;
/

