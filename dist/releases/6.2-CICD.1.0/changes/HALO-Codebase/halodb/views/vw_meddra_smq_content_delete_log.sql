-- liquibase formatted sql
-- changeset HALODB:1764329925011 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_smq_content_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_smq_content_delete_log.sql:null:49bbf1016acc2c07124ad421bca2f47e9242a2a2:create

create or replace force editionable view halodb.vw_meddra_smq_content_delete_log (
    pk,
    meddra_smq_content_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_smq_content_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.meddra_smq_content_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

