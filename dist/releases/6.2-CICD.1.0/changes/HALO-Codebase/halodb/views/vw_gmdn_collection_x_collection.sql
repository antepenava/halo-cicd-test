-- liquibase formatted sql
-- changeset HALODB:1764329885698 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gmdn_collection_x_collection.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gmdn_collection_x_collection.sql:null:7a69281e84017b8e9dd69162ac28e39ed32342e2:create

create or replace force editionable view halodb.vw_gmdn_collection_x_collection (
    gmdn_collection_x_collection_id,
    collection_id,
    collection_revision,
    gmdn_collection,
    last_modified_date
) as
    select
        src.gmdn_collection_x_collection_id,
        src.collection_id,
        src.collection_revision,
        src.gmdn_collection,
        src.last_modified_date
    from
        halodb.gmdn_collection_x_collection src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

