-- liquibase formatted sql
-- changeset HALODB:1764329925633 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_soc_hlgt_comp_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_soc_hlgt_comp_delete_log.sql:null:5e1a3612f254e41f2b5a4fa5562b6bb196e247d7:create

create or replace force editionable view halodb.vw_meddra_soc_hlgt_comp_delete_log (
    pk,
    meddra_soc_hlgt_comp_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_soc_hlgt_comp_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.meddra_soc_hlgt_comp_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

