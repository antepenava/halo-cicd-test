-- liquibase formatted sql
-- changeset HALODB:1764329166968 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_comb_drug_name_english_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_comb_drug_name_english_e.sql:null:4616da91d0e9af1eb2bfd846902cafa8616d2ae9:create

create index halodb.idx_idf_drug_comb_drug_name_english_e on
    halodb.idf_drug_combined (
        drug_name_english,
        entity_id
    );

