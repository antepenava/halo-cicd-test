-- liquibase formatted sql
-- changeset HALODB:1764329916876 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_imdrf_x_collection.sql
-- sqlcl_snapshot src/database/halodb/views/vw_imdrf_x_collection.sql:null:540d2ad6e17bb9b383654b1f47ea69fbb5666e5a:create

create or replace force editionable view halodb.vw_imdrf_x_collection (
    collection_id,
    collection_revision,
    imdrf_l1_code,
    imdrf_l2_code,
    imdrf_l3_code,
    imdrf_l1_name,
    imdrf_l2_name,
    imdrf_l3_name,
    last_modified_date,
    selection_type
) as
    select
        src.collection_id,
        src.collection_revision,
        src.imdrf_l1_code,
        src.imdrf_l2_code,
        src.imdrf_l3_code,
        src.imdrf_l1_name,
        src.imdrf_l2_name,
        src.imdrf_l3_name,
        src.last_modified_date,
        src.selection_type
    from
        halodb.imdrf_x_collection src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

