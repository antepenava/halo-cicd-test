-- liquibase formatted sql
-- changeset HALODB:1764329169864 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_map_fda_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_map_fda_entity_id.sql:null:000f157b05e47d7ce30a9f37d2bece2303aa7784:create

create index halodb.idx_imdrf_map_fda_entity_id on
    halodb.imdrf_map_fda (
        entity_id
    );

