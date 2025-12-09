-- liquibase formatted sql
-- changeset HALODB:1764329930142 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_nca_ref_multi_dev_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_nca_ref_multi_dev_delete_log.sql:null:71fdcd7eae850a26ef7683256f3fd4bd682fbee7:create

create or replace force editionable view halodb.vw_mir_nca_ref_multi_dev_delete_log (
    pk,
    mir_nca_ref_multi_dev_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_nca_ref_multi_dev_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_nca_ref_multi_dev_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

