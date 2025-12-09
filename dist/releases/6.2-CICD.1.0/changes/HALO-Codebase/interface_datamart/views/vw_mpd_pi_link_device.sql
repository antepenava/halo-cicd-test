-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329990172 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_pi_link_device.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_pi_link_device.sql:null:f8c478fd5291b5fc7631313e539a4cf3d9938c49:create

create or replace force editionable view interface_datamart.vw_mpd_pi_link_device (
    mpd_pi_link_device_id,
    mpd_pi_id,
    mpd_device_id,
    halo_code_pi,
    halo_code_device,
    created_date,
    nullified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_pi_link_device_id,
        src.mpd_pi_id,
        src.mpd_device_id,
        src.halo_code_pi,
        src.halo_code_device,
        src.created_date,
        src.nullified_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_pi_link_device src;

