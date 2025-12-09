-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329987324 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_device_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_device_delete_log.sql:null:77fbb2d99e5ff508d9c92c30f7fd1e86b8b010e6:create

create or replace force editionable view interface_datamart.vw_mpd_device_delete_log (
    pk,
    mpd_device_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_device_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_device_delete_log src;

