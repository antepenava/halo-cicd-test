-- liquibase formatted sql
-- changeset HALODB:1764329167948 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_jp_drug_name_kanji_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_jp_drug_name_kanji_e.sql:null:4368db326bdfdbb3fe7edba0ae7e902c80da5524:create

create index halodb.idx_idf_drug_jp_drug_name_kanji_e on
    halodb.idf_drug_jp (
        drug_name_kanji,
        entity_id
    );

