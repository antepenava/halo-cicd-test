-- liquibase formatted sql
-- changeset HALODB:1764329937749 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_substance_name_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_substance_name_delete_log.sql:null:17c6fb5fd78c97b4df742a49e7284d92df25b45c:create

create or replace force editionable view halodb.vw_mpd_substance_name_delete_log (
    pk,
    mpd_substance_name_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_substance_name_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_substance_name_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

