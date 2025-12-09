-- liquibase formatted sql
-- changeset HALODB:1764329928707 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_eudamed_ref_fsca_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_eudamed_ref_fsca_delete_log.sql:null:d3db3647e03cfd0dc9c3367c7b2016c2ced4841f:create

create or replace force editionable view halodb.vw_mir_eudamed_ref_fsca_delete_log (
    pk,
    mir_eudamed_ref_fsca_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_eudamed_ref_fsca_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_eudamed_ref_fsca_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

