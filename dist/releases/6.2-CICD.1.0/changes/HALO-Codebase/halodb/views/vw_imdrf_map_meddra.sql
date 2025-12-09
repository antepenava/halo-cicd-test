-- liquibase formatted sql
-- changeset HALODB:1764329916723 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_imdrf_map_meddra.sql
-- sqlcl_snapshot src/database/halodb/views/vw_imdrf_map_meddra.sql:null:0073dc19a47b86a1f36b70c373df18f4c259dd48:create

create or replace force editionable view halodb.vw_imdrf_map_meddra (
    imdrf_code,
    meddra_code,
    created_date,
    modified_date,
    nullified_date,
    last_modified_date
) as
    select
        src.imdrf_code,
        src.meddra_code,
        src.created_date,
        src.modified_date,
        src.nullified_date,
        src.last_modified_date
    from
        halodb.imdrf_map_meddra src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

