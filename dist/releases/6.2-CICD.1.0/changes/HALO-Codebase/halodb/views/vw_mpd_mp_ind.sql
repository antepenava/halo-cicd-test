-- liquibase formatted sql
-- changeset HALODB:1764329933287 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_mp_ind.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_mp_ind.sql:null:455a7c8e71ffe18079790a5e62666d42955e927c:create

create or replace force editionable view halodb.vw_mpd_mp_ind (
    mpd_mp_id,
    meddra_version,
    meddra_level,
    meddra_code,
    sender_local_code,
    mpd_mp_ind_id,
    last_modified_date
) as
    select
        src.mpd_mp_id,
        src.meddra_version,
        src.meddra_level,
        src.meddra_code,
        src.sender_local_code,
        src.mpd_mp_ind_id,
        src.last_modified_date
    from
        halodb.mpd_mp_ind src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

