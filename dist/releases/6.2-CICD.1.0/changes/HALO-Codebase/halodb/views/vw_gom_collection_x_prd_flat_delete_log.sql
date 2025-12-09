-- liquibase formatted sql
-- changeset HALODB:1764329888730 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_collection_x_prd_flat_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_collection_x_prd_flat_delete_log.sql:null:45e51470dbb1920fc7fb94b92b39234aab9241ba:create

create or replace force editionable view halodb.vw_gom_collection_x_prd_flat_delete_log (
    pk,
    gom_collection_x_prd_flat_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_collection_x_prd_flat_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_collection_x_prd_flat_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

