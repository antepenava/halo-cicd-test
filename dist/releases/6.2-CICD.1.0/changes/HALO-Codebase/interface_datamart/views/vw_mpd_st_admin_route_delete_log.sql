-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329991589 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_st_admin_route_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_st_admin_route_delete_log.sql:null:074fc23ff929a499f12a7d20b794c71cc5821b73:create

create or replace force editionable view interface_datamart.vw_mpd_st_admin_route_delete_log (
    pk,
    mpd_st_admin_route_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_st_admin_route_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_st_admin_route_delete_log src;

