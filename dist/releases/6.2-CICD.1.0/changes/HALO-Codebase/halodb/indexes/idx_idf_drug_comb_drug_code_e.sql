-- liquibase formatted sql
-- changeset HALODB:1764329166925 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_comb_drug_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_comb_drug_code_e.sql:null:f8b1afadc66e26f492dac511df2bf5f50b808aab:create

create index halodb.idx_idf_drug_comb_drug_code_e on
    halodb.idf_drug_combined (
        drug_code,
        entity_id
    );

