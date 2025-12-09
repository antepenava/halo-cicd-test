-- liquibase formatted sql
-- changeset HALODB:1764329169920 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_map_fda_fda_code_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_map_fda_fda_code_id.sql:null:ac54d6f864f795ebbaeaaebe968a03174c7ea75c:create

create index halodb.idx_imdrf_map_fda_fda_code_id on
    halodb.imdrf_map_fda (
        fda_code,
        entity_id
    );

