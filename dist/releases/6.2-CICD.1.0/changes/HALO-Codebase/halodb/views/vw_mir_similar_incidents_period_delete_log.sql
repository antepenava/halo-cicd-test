-- liquibase formatted sql
-- changeset HALODB:1764329931677 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_similar_incidents_period_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_similar_incidents_period_delete_log.sql:null:45f2e55ea08671b6b17f2c1adb16d3d5850ac54c:create

create or replace force editionable view halodb.vw_mir_similar_incidents_period_delete_log (
    pk,
    mir_similar_incidents_period_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_similar_incidents_period_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_similar_incidents_period_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

