-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329991384 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_sp_link_pi.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_sp_link_pi.sql:null:7ec501143321a257aa990446df7c36bbb298758a:create

create or replace force editionable view interface_datamart.vw_mpd_sp_link_pi (
    mpd_sp_link_pi_id,
    mpd_sp_id,
    mpd_pi_id,
    created_date,
    nullified_date,
    halo_code_sp,
    halo_code_pi,
    sender_local_code,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_sp_link_pi_id,
        src.mpd_sp_id,
        src.mpd_pi_id,
        src.created_date,
        src.nullified_date,
        src.halo_code_sp,
        src.halo_code_pi,
        src.sender_local_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_sp_link_pi src;

