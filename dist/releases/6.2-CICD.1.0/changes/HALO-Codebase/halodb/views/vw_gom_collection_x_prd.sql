-- liquibase formatted sql
-- changeset HALODB:1764329888397 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_collection_x_prd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_collection_x_prd.sql:null:7031356d57b8790c66c4948d960ea6c204588c5f:create

create or replace force editionable view halodb.vw_gom_collection_x_prd (
    gom_collection_x_prd_id,
    master_id,
    revision,
    member_collection_master_id,
    who_drug_code,
    atc_code,
    selection_type,
    path,
    category,
    scope,
    weight,
    last_modified_date
) as
    select
        src.gom_collection_x_prd_id,
        src.master_id,
        src.revision,
        src.member_collection_master_id,
        src.who_drug_code,
        src.atc_code,
        src.selection_type,
        src.path,
        src.category,
        src.scope,
        src.weight,
        src.last_modified_date
    from
        halodb.gom_collection_x_prd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

