-- liquibase formatted sql
-- changeset HALODB:1764329886687 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gmdn_x_collection_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gmdn_x_collection_delete_log.sql:null:b577a0eb36d258dd1fcd0c2a2455c404f76385e7:create

create or replace force editionable view halodb.vw_gmdn_x_collection_delete_log (
    pk,
    gmdn_x_collection_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gmdn_x_collection_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gmdn_x_collection_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

