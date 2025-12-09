-- liquibase formatted sql
-- changeset HALO:1764243469566 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_mview_refresh_time.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_mview_refresh_time.sql:null:0a05f136ceccfcd67c82facfde2b04ed4bfd0df7:create

create or replace function halo.gom_get_mview_refresh_time (
    p_mvire_name in varchar2
) return date is
begin
    return halodb.gom_get_mview_refresh_time(p_mvire_name => p_mvire_name);
exception
    when others then
        return null;
end gom_get_mview_refresh_time;
/

