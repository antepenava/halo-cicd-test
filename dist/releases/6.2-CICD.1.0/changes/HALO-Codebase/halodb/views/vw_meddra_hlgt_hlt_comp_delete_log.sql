-- liquibase formatted sql
-- changeset HALODB:1764329923072 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_hlgt_hlt_comp_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_hlgt_hlt_comp_delete_log.sql:null:eb50137cc757d9d5a716acbb53a5fadd51f6164f:create

create or replace force editionable view halodb.vw_meddra_hlgt_hlt_comp_delete_log (
    pk,
    meddra_hlgt_hlt_comp_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_hlgt_hlt_comp_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.meddra_hlgt_hlt_comp_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

