-- liquibase formatted sql
-- changeset HALODB:1764329167897 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_jp_drug_name_kana_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_jp_drug_name_kana_e.sql:null:57ca5fe02d00ad9371c139ec239f9ca1bb88af2f:create

create index halodb.idx_idf_drug_jp_drug_name_kana_e on
    halodb.idf_drug_jp (
        drug_name_kana,
        entity_id
    );

