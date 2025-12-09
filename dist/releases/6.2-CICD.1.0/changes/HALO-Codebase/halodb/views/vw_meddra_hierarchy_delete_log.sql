-- liquibase formatted sql
-- changeset HALODB:1764329922838 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_hierarchy_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_hierarchy_delete_log.sql:null:771775afa59a38fddaf74b196af1e3be3cc45a1f:create

create or replace force editionable view halodb.vw_meddra_hierarchy_delete_log (
    pk,
    meddra_hierarchy_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_hierarchy_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.meddra_hierarchy_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

