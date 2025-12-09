-- liquibase formatted sql
-- changeset HALODB:1764329899151 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_halo_entities.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_halo_entities.sql:null:e3ecc04b5f11dffed322e3c03331364055a1ec95:create

create or replace force editionable view halodb.vw_gom_halo_entities (
    gom_halo_entities_id,
    root_orgentity_id,
    entity_name,
    api_key,
    created_date,
    nullified_date,
    last_modified_date,
    entity_id
) as
    select
        src.gom_halo_entities_id,
        src.root_orgentity_id,
        src.entity_name,
        src.api_key,   -- Sensitive
        src.created_date,
        src.nullified_date,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_halo_entities src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

