-- liquibase formatted sql
-- changeset HALODB:1764329170483 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_map_meddra_imdrf_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_map_meddra_imdrf_id.sql:null:adccc71b55fe48d34a3ed01a139dc0545b7581b1:create

create index halodb.idx_imdrf_map_meddra_imdrf_id on
    halodb.imdrf_map_meddra (
        imdrf_code,
        entity_id
    );

