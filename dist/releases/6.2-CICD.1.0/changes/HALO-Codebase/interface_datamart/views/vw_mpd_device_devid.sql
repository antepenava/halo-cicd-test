-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329987389 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_device_devid.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_device_devid.sql:null:0150c5633b7541448191183e2b78fc96e6b89e93:create

create or replace force editionable view interface_datamart.vw_mpd_device_devid (
    mpd_device_devid_id,
    mpd_device_id,
    mpd_st_source_id,
    device_nomenclature_code_system,
    device_nomenclature_value,
    sender_local_code,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_device_devid_id,
        src.mpd_device_id,
        src.mpd_st_source_id,
        src.device_nomenclature_code_system,
        src.device_nomenclature_value,
        src.sender_local_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_device_devid src;

