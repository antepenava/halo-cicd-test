-- liquibase formatted sql
-- changeset HALODB:1764329170544 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_map_meddra_imdrf_meddra.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_map_meddra_imdrf_meddra.sql:null:c876841f51bfb5324224e6e66edba6ab98a92091:create

create index halodb.idx_imdrf_map_meddra_imdrf_meddra on
    halodb.imdrf_map_meddra (
        imdrf_code,
        meddra_code,
        entity_id
    );

