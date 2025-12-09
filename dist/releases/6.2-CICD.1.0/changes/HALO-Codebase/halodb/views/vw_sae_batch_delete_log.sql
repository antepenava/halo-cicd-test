-- liquibase formatted sql
-- changeset HALODB:1764329939387 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_sae_batch_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_sae_batch_delete_log.sql:null:073c78404a2b912e2a9bc9d0dc9df981628a9711:create

create or replace force editionable view halodb.vw_sae_batch_delete_log (
    pk,
    sae_batch_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.sae_batch_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.sae_batch_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

