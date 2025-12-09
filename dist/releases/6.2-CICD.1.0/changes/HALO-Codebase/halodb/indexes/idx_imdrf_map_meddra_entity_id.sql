-- liquibase formatted sql
-- changeset HALODB:1764329170418 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_map_meddra_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_map_meddra_entity_id.sql:null:cc038f2b8bd8b95151d0395dc472ff49f12f1d09:create

create index halodb.idx_imdrf_map_meddra_entity_id on
    halodb.imdrf_map_meddra (
        entity_id
    );

