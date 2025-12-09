-- liquibase formatted sql
-- changeset HALODB:1764329167844 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_jp_drug_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_jp_drug_code_e.sql:null:7612f0686828347e65579641de1f073e7eae5dd2:create

create index halodb.idx_idf_drug_jp_drug_code_e on
    halodb.idf_drug_jp (
        drug_code,
        entity_id
    );

