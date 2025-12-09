-- liquibase formatted sql
-- changeset HALODB:1764329937897 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_substance_name_misspelling_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_substance_name_misspelling_delete_log.sql:null:902fcb8683a9a86a3b042015aa92284e61766c27:create

create or replace force editionable view halodb.vw_mpd_substance_name_misspelling_delete_log (
    pk,
    mpd_substance_name_misspelling_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_substance_name_misspelling_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_substance_name_misspelling_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

