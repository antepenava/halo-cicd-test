-- liquibase formatted sql
-- changeset HALODB:1764329167414 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_comb_release_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_comb_release_ver_e.sql:null:8a40e2c887ddd33ee3fe17b7dfb361a18e85b941:create

create index halodb.idx_idf_drug_comb_release_ver_e on
    halodb.idf_drug_combined (
        release_version,
        entity_id
    );

