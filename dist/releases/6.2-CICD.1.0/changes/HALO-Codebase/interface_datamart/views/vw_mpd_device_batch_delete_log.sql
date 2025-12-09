-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329987252 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_device_batch_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_device_batch_delete_log.sql:null:3294a2ca4a99f6a0573d011a578b980e6b2f32d8:create

create or replace force editionable view interface_datamart.vw_mpd_device_batch_delete_log (
    pk,
    mpd_device_batch_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_device_batch_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_device_batch_delete_log src;

