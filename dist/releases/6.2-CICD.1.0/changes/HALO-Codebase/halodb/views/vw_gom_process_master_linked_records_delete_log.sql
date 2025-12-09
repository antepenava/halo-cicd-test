-- liquibase formatted sql
-- changeset HALODB:1764329904672 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_process_master_linked_records_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_process_master_linked_records_delete_log.sql:null:624e8df6d62e21f6282140360f57f28f58c77850:create

create or replace force editionable view halodb.vw_gom_process_master_linked_records_delete_log (
    pk,
    gom_process_master_linked_records_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_process_master_linked_records_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_process_master_linked_records_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

