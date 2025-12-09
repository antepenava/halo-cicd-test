-- liquibase formatted sql
-- changeset HALODB:1764329167993 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_jp_generic_name_kana_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_jp_generic_name_kana_e.sql:null:fbb67d03ec53a267c2b5597185b244eaaa766ca1:create

create index halodb.idx_idf_drug_jp_generic_name_kana_e on
    halodb.idf_drug_jp (
        generic_name_kana,
        entity_id
    );

