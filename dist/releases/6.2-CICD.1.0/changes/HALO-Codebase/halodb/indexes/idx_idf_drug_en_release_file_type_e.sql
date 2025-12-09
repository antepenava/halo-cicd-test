-- liquibase formatted sql
-- changeset HALODB:1764329167755 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_en_release_file_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_en_release_file_type_e.sql:null:d8c037c675216d7a1fb30795b7a53dcc7ebbf69c:create

create index halodb.idx_idf_drug_en_release_file_type_e on
    halodb.idf_drug_en (
        release_file_type,
        entity_id
    );

