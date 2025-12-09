-- liquibase formatted sql
-- changeset HALODB:1764329926404 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_x_collection_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_x_collection_delete_log.sql:null:dd8a1b613771ad732b4d1fcb09103eddf630c31a:create

create or replace force editionable view halodb.vw_meddra_x_collection_delete_log (
    pk,
    meddra_x_collection_id,
    collection_id,
    collection_revision,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_x_collection_id,
        src.collection_id,
        src.collection_revision,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.meddra_x_collection_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

