-- liquibase formatted sql
-- changeset HALODB:1764329183858 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_pref_term_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_pref_term_language_code.sql:null:c23614e5e8459d7d799237bbd6bc914e1a1e3ae7:create

create index halodb.idx_meddra_pref_term_language_code on
    halodb.meddra_pref_term (
        language_code
    );

