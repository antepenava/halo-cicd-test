-- liquibase formatted sql
-- changeset HALODB:1764329936072 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_sp_ing_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_sp_ing_delete_log.sql:null:78047f779a3e1f5821e8e931dc6896a5d3b5eec4:create

create or replace force editionable view halodb.vw_mpd_sp_ing_delete_log (
    pk,
    mpd_sp_ing_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_sp_ing_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_sp_ing_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

