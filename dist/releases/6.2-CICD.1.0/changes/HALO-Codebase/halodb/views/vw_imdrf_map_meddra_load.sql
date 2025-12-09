-- liquibase formatted sql
-- changeset HALODB:1764329916789 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_imdrf_map_meddra_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_imdrf_map_meddra_load.sql:null:cf1a3e5c19ecf8266bb5aa038ea40558fde9f07b:create

create or replace force editionable view halodb.vw_imdrf_map_meddra_load (
    imdrf_code,
    meddra_code
) as
    select
        imdrf_code,
        meddra_code
    from
        halodb.imdrf_map_meddra_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

