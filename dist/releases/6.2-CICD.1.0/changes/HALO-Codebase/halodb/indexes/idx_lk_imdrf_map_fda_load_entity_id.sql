-- liquibase formatted sql
-- changeset HALODB:1764329171336 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_lk_imdrf_map_fda_load_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_lk_imdrf_map_fda_load_entity_id.sql:null:6aca0baf776cb37f1589661ea9f7ce2d50220a66:create

create index halodb.idx_lk_imdrf_map_fda_load_entity_id on
    halodb.imdrf_map_fda_load (
        entity_id
    );

