-- liquibase formatted sql
-- changeset HALODB:1764329916652 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_imdrf_map_fda_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_imdrf_map_fda_load.sql:null:6f8008262322301b21190d0ed62a637a37e70364:create

create or replace force editionable view halodb.vw_imdrf_map_fda_load (
    imdrf_code,
    fda_code,
    ncit_code
) as
    select
        src.imdrf_code,
        src.fda_code,
        src.ncit_code
    from
        halodb.imdrf_map_fda_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

