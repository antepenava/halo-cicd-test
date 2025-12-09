-- liquibase formatted sql
-- changeset HALODB:1764329167114 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_comb_generic_name_kana_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_comb_generic_name_kana_e.sql:null:1b4ea2d9f3029ad2a0a2b8780a4d9ea4ab0e55e5:create

create index halodb.idx_idf_drug_comb_generic_name_kana_e on
    halodb.idf_drug_combined (
        generic_name_kana,
        entity_id
    );

