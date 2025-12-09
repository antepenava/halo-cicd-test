-- liquibase formatted sql
-- changeset HALODB:1764329934443 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_mp_pp_roa.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_mp_pp_roa.sql:null:21434bcfdd885864f4de12e18ecd844ac329435f:create

create or replace force editionable view halodb.vw_mpd_mp_pp_roa (
    mpd_mp_pp_id,
    mpd_st_admin_route_id,
    sender_local_code,
    mpd_mp_pp_roa_id,
    last_modified_date
) as
    select
        src.mpd_mp_pp_id,
        src.mpd_st_admin_route_id,
        src.sender_local_code,
        src.mpd_mp_pp_roa_id,
        src.last_modified_date
    from
        halodb.mpd_mp_pp_roa src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

