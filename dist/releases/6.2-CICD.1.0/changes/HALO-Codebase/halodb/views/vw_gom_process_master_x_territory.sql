-- liquibase formatted sql
-- changeset HALODB:1764329905367 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_process_master_x_territory.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_process_master_x_territory.sql:null:73a82700c08afbaf2d9d531626994803b9c4b599:create

create or replace force editionable view halodb.vw_gom_process_master_x_territory (
    gxt_id,
    gxt_master_id,
    gxt_territory_id,
    gxt_revision,
    is_primary,
    last_modified_date,
    entity_id
) as
    select
        src.gxt_id,
        src.gxt_master_id,
        src.gxt_territory_id,
        src.gxt_revision,
        src.is_primary,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_process_master_x_territory src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

