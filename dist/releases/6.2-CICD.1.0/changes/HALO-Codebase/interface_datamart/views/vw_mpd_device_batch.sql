-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329987189 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_device_batch.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_device_batch.sql:null:fde0f078383f50c1c8fd1341bca9dd4691abe349:create

create or replace force editionable view interface_datamart.vw_mpd_device_batch (
    mpd_device_batch_id,
    mpd_device_id,
    batch_num,
    expiration_date,
    sender_local_code,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_device_batch_id,
        src.mpd_device_id,
        src.batch_num,
        src.expiration_date,
        src.sender_local_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_device_batch src;

