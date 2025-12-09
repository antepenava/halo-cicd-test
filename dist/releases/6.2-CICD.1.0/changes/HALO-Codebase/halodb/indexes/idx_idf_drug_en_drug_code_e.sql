-- liquibase formatted sql
-- changeset HALODB:1764329167463 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_en_drug_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_en_drug_code_e.sql:null:c843ffe2e5175cd163c60c8a4beb59ca9debb247:create

create index halodb.idx_idf_drug_en_drug_code_e on
    halodb.idf_drug_en (
        drug_code,
        entity_id
    );

