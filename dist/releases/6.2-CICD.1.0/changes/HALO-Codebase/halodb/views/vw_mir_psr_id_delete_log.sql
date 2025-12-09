-- liquibase formatted sql
-- changeset HALODB:1764329930874 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_psr_id_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_psr_id_delete_log.sql:null:d76c8672b22ebe58f1f506ca4e339f62a1a3e653:create

create or replace force editionable view halodb.vw_mir_psr_id_delete_log (
    pk,
    mir_psr_id_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_psr_id_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_psr_id_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

