-- liquibase formatted sql
-- changeset HALODB:1764329931368 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_sae_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_sae_delete_log.sql:null:c1bd8151d8a219511471e6b5ae4de498b817e6b3:create

create or replace force editionable view halodb.vw_mir_sae_delete_log (
    pk,
    mir_sae_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_sae_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_sae_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

