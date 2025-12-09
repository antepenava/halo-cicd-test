-- liquibase formatted sql
-- changeset HALODB:1764329168037 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_jp_generic_name_kanji_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_jp_generic_name_kanji_e.sql:null:0c9cd69656438f59e9fa92f43f4ef372035be52d:create

create index halodb.idx_idf_drug_jp_generic_name_kanji_e on
    halodb.idf_drug_jp (
        generic_name_kanji,
        entity_id
    );

