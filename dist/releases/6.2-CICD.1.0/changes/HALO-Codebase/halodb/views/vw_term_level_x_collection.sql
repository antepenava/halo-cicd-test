-- liquibase formatted sql
-- changeset HALODB:1764329941545 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_term_level_x_collection.sql
-- sqlcl_snapshot src/database/halodb/views/vw_term_level_x_collection.sql:null:ba205f41c63e1bba69f0f3b35bb1022f5d618ec2:create

create or replace force editionable view halodb.vw_term_level_x_collection (
    term_level_x_collection_id,
    collection_id,
    collection_revision,
    meddra_version,
    language_code,
    term_name,
    code,
    term_level,
    selection_type,
    category,
    scope,
    weight,
    last_modified_date,
    path,
    mq
) as
    select
        src.term_level_x_collection_id,
        src.collection_id,
        src.collection_revision,
        src.meddra_version,
        src.language_code,
        src.term_name,
        src.code,
        src.term_level,
        src.selection_type,
        src.category,
        src.scope,
        src.weight,
        src.last_modified_date,
        src.path,
        src.mq
    from
        halodb.term_level_x_collection src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

