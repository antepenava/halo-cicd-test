-- liquibase formatted sql
-- changeset HALODB:1764329167065 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_comb_drug_name_kanji_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_comb_drug_name_kanji_e.sql:null:27a9f2c48c1540610ff69fa07fb4a97776d10776:create

create index halodb.idx_idf_drug_comb_drug_name_kanji_e on
    halodb.idf_drug_combined (
        drug_name_kanji,
        entity_id
    );

