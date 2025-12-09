-- liquibase formatted sql
-- changeset HALODB:1764246568007 stripComments:false  logicalFilePath:HALO-Codebase\halodb\functions\gom_get_mview_refresh_time.sql
-- sqlcl_snapshot src/database/halodb/functions/gom_get_mview_refresh_time.sql:null:321fc83978c94b17cb7e110edf1ef86a6b9b3829:create

create or replace function halodb.gom_get_mview_refresh_time (
    p_mvire_name in varchar2
) return date is
    v_return_val date;
begin
    select
        last_refresh
    into v_return_val
    from
        all_mview_refresh_times
    where
        name = p_mvire_name;

    return v_return_val;
exception
    when others then
        return null;
end gom_get_mview_refresh_time;
/

