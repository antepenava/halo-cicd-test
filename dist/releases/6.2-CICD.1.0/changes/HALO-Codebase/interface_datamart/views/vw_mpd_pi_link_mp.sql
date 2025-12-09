-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329990303 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_pi_link_mp.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_pi_link_mp.sql:null:d0d58f6a59b17eab4df365c6c1c0ff3653ac8138:create

create or replace force editionable view interface_datamart.vw_mpd_pi_link_mp (
    mpd_pi_link_mp_id,
    mpd_pi_id,
    mpd_mp_id,
    created_date,
    nullified_date,
    halo_code_pi,
    halo_code_mp,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_pi_link_mp_id,
        src.mpd_pi_id,
        src.mpd_mp_id,
        src.created_date,
        src.nullified_date,
        src.halo_code_pi,
        src.halo_code_mp,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_pi_link_mp src;

