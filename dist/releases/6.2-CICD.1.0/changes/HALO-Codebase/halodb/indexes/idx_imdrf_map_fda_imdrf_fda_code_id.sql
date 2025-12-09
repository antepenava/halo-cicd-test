-- liquibase formatted sql
-- changeset HALODB:1764329169978 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_map_fda_imdrf_fda_code_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_map_fda_imdrf_fda_code_id.sql:null:f0da6ee25f2b75deb2ef7774e76fcb157b8fa462:create

create index halodb.idx_imdrf_map_fda_imdrf_fda_code_id on
    halodb.imdrf_map_fda (
        imdrf_code,
        fda_code,
        entity_id
    );

