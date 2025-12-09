-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329987452 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_device_devid_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_device_devid_delete_log.sql:null:bc928dd2efc74be127fa89b6419569ea58502dbb:create

create or replace force editionable view interface_datamart.vw_mpd_device_devid_delete_log (
    pk,
    mpd_device_devid_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_device_devid_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_device_devid_delete_log src;

