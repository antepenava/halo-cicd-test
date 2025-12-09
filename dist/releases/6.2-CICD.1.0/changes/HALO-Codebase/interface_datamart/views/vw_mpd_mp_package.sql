-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329988907 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_mp_package.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_mp_package.sql:null:7b5307f584f18c6be76679d48a370f22ae759846:create

create or replace force editionable view interface_datamart.vw_mpd_mp_package (
    mpd_mp_package_id,
    mpd_mp_id,
    package_description,
    pcid,
    baid1,
    baid2,
    serial_number,
    sender_local_code,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_mp_package_id,
        src.mpd_mp_id,
        src.package_description,
        src.pcid,
        src.baid1,
        src.baid2,
        src.serial_number,
        src.sender_local_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_mp_package src;

