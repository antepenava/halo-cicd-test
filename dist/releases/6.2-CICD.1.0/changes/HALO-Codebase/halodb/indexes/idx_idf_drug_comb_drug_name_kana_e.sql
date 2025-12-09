-- liquibase formatted sql
-- changeset HALODB:1764329167017 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_comb_drug_name_kana_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_comb_drug_name_kana_e.sql:null:a5d2945f19c3adf7c1fcb07e27b61dbb67308b56:create

create index halodb.idx_idf_drug_comb_drug_name_kana_e on
    halodb.idf_drug_combined (
        drug_name_kana,
        entity_id
    );

