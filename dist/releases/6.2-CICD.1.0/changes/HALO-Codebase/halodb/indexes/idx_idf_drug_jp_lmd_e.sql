-- liquibase formatted sql
-- changeset HALODB:1764329168084 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_jp_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_jp_lmd_e.sql:null:86acda09d44ed1053cb3cabecc7b58c230e3814a:create

create index halodb.idx_idf_drug_jp_lmd_e on
    halodb.idf_drug_jp (
        last_modified_date,
        entity_id
    );

