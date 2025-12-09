-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329988975 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_mp_package_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_mp_package_delete_log.sql:null:7e852babba62bcc1ae58bff84c358453bb5d90c6:create

create or replace force editionable view interface_datamart.vw_mpd_mp_package_delete_log (
    pk,
    mpd_mp_package_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_package_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_mp_package_delete_log src;

