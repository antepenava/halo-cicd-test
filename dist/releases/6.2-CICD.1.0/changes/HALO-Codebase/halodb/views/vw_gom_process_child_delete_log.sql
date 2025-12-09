-- liquibase formatted sql
-- changeset HALODB:1764329903814 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_process_child_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_process_child_delete_log.sql:null:c83058f96747e892eebbdcf449d50c1a583acce3:create

create or replace force editionable view halodb.vw_gom_process_child_delete_log (
    pk,
    gom_process_child_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_process_child_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_process_child_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

