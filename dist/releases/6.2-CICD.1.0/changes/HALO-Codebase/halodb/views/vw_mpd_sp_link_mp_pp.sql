-- liquibase formatted sql
-- changeset HALODB:1764329936158 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_sp_link_mp_pp.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_sp_link_mp_pp.sql:null:c3dc1d9f55b10b7123b535a8c2d5fe2bc331263d:create

create or replace force editionable view halodb.vw_mpd_sp_link_mp_pp (
    mpd_mp_pp_id,
    mpd_sp_id,
    created_date,
    nullified_date,
    halo_code_pp,
    halo_code_sp,
    sender_local_code,
    mpd_sp_link_mp_pp_id,
    last_modified_date
) as
    select
        src.mpd_mp_pp_id,
        src.mpd_sp_id,
        src.created_date,
        src.nullified_date,
        src.halo_code_pp,
        src.halo_code_sp,
        src.sender_local_code,
        src.mpd_sp_link_mp_pp_id,
        src.last_modified_date
    from
        halodb.mpd_sp_link_mp_pp src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

