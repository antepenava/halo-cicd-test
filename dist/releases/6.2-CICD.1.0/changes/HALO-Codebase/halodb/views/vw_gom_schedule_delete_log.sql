-- liquibase formatted sql
-- changeset HALODB:1764329906711 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_schedule_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_schedule_delete_log.sql:null:b5b3b1a175b7dd4fb1248aa05c1fe07c8f021532:create

create or replace force editionable view halodb.vw_gom_schedule_delete_log (
    pk,
    gom_schedule_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_schedule_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_schedule_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

