-- liquibase formatted sql
-- changeset HALODB:1764329170613 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_map_meddra_meddra_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_map_meddra_meddra_id.sql:null:44d9b937a11d816cf17f2d9a9109907760228600:create

create index halodb.idx_imdrf_map_meddra_meddra_id on
    halodb.imdrf_map_meddra (
        meddra_code,
        entity_id
    );

