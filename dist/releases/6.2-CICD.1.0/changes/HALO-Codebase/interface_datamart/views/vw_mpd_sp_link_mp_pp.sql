-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329991252 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_sp_link_mp_pp.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_sp_link_mp_pp.sql:null:748d772bd73cd8c56aba11df718c773f471d4ca1:create

create or replace force editionable view interface_datamart.vw_mpd_sp_link_mp_pp (
    mpd_sp_link_mp_pp_id,
    mpd_mp_pp_id,
    mpd_sp_id,
    created_date,
    nullified_date,
    halo_code_pp,
    halo_code_sp,
    sender_local_code,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_sp_link_mp_pp_id,
        src.mpd_mp_pp_id,
        src.mpd_sp_id,
        src.created_date,
        src.nullified_date,
        src.halo_code_pp,
        src.halo_code_sp,
        src.sender_local_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_sp_link_mp_pp src;

