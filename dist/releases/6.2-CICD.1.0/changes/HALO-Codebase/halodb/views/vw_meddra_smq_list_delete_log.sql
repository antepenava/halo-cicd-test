-- liquibase formatted sql
-- changeset HALODB:1764329925168 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_smq_list_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_smq_list_delete_log.sql:null:073c7aba7180638af9ae8f0cf27f57a34bc8840b:create

create or replace force editionable view halodb.vw_meddra_smq_list_delete_log (
    pk,
    meddra_smq_list_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_smq_list_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.meddra_smq_list_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

