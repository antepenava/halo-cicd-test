-- liquibase formatted sql
-- changeset HALODB:1764329937131 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_st_source_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_st_source_delete_log.sql:null:aceb3a3115ce3dfa61cfd4a268a94510bbd98a1b:create

create or replace force editionable view halodb.vw_mpd_st_source_delete_log (
    pk,
    mpd_st_source_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_st_source_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_st_source_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

