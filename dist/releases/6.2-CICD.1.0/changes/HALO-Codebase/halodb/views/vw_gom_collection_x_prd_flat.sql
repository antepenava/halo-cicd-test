-- liquibase formatted sql
-- changeset HALODB:1764329888658 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_collection_x_prd_flat.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_collection_x_prd_flat.sql:null:b32f9aa6726c97cb5f88b971f391f0fcb5b38163:create

create or replace force editionable view halodb.vw_gom_collection_x_prd_flat (
    gom_collection_x_prd_flat_id,
    gom_collection_x_prd_id,
    master_id,
    revision,
    who_drug_code,
    selection_type,
    indiv_scope,
    orig_code,
    orig_level,
    last_modified_date
) as
    select
        src.gom_collection_x_prd_flat_id,
        src.gom_collection_x_prd_id,
        src.master_id,
        src.revision,
        src.who_drug_code,
        src.selection_type,
        src.indiv_scope,
        src.orig_code,
        src.orig_level,
        src.last_modified_date
    from
        halodb.gom_collection_x_prd_flat src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

