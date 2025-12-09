-- liquibase formatted sql
-- changeset HALODB:1764329933843 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_mp_package.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_mp_package.sql:null:3eb82b193738aae9939e504cb32e582917958000:create

create or replace force editionable view halodb.vw_mpd_mp_package (
    mpd_mp_id,
    package_description,
    pcid,
    baid1,
    baid2,
    serial_number,
    sender_local_code,
    mpd_mp_package_id,
    last_modified_date
) as
    select
        src.mpd_mp_id,
        src.package_description,
        src.pcid,
        src.baid1,
        src.baid2,
        src.serial_number,
        src.sender_local_code,
        src.mpd_mp_package_id,
        src.last_modified_date
    from
        halodb.mpd_mp_package src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

