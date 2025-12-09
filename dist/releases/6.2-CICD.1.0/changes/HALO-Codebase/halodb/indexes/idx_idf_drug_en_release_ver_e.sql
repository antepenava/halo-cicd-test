-- liquibase formatted sql
-- changeset HALODB:1764329167794 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_en_release_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_en_release_ver_e.sql:null:e56ef6a155bafcaedf20b1329997c0cb4e22eea0:create

create index halodb.idx_idf_drug_en_release_ver_e on
    halodb.idf_drug_en (
        release_version,
        entity_id
    );

