-- liquibase formatted sql
-- changeset HALODB:1764329935166 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_pi_link_device.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_pi_link_device.sql:null:ab056668711e544bb1c50df466f978546e4f6eb1:create

create or replace force editionable view halodb.vw_mpd_pi_link_device (
    mpd_pi_link_device_id,
    mpd_pi_id,
    mpd_device_id,
    halo_code_pi,
    halo_code_device,
    created_date,
    nullified_date,
    last_modified_date
) as
    select
        src.mpd_pi_link_device_id,
        src.mpd_pi_id,
        src.mpd_device_id,
        src.halo_code_pi,
        src.halo_code_device,
        src.created_date,
        src.nullified_date,
        src.last_modified_date
    from
        halodb.mpd_pi_link_device src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

