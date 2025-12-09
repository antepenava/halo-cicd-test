-- liquibase formatted sql
-- changeset HALODB:1764329934511 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_mp_pp_roa_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_mp_pp_roa_delete_log.sql:null:e4b7714a6fbc42254fd75d2900c525177917d08f:create

create or replace force editionable view halodb.vw_mpd_mp_pp_roa_delete_log (
    pk,
    mpd_mp_pp_roa_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_pp_roa_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_mp_pp_roa_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

