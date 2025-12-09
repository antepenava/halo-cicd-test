-- liquibase formatted sql
-- changeset HALODB:1764329930006 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_nca_ref_fsca_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_nca_ref_fsca_delete_log.sql:null:91601a9646c0c13a448184369ffb112cd59a2df7:create

create or replace force editionable view halodb.vw_mir_nca_ref_fsca_delete_log (
    pk,
    mir_nca_ref_fsca_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_nca_ref_fsca_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_nca_ref_fsca_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

