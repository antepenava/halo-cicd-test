-- liquibase formatted sql
-- changeset HALODB:1764329171396 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_lk_imdrf_map_meddra_load_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_lk_imdrf_map_meddra_load_entity_id.sql:null:f489ec547085b55fb14839742e0991bdc3fd39fb:create

create index halodb.idx_lk_imdrf_map_meddra_load_entity_id on
    halodb.imdrf_map_meddra_load (
        entity_id
    );

