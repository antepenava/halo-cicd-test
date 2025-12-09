-- liquibase formatted sql
-- changeset HALODB:1764329167159 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_comb_generic_name_kanji_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_comb_generic_name_kanji_e.sql:null:36f28e768d78ca70a5d997423ad417ea8209c376:create

create index halodb.idx_idf_drug_comb_generic_name_kanji_e on
    halodb.idf_drug_combined (
        generic_name_kanji,
        entity_id
    );

