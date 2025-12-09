-- liquibase formatted sql
-- changeset HALODB:1764329190080 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_term_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_term_language_code_u.sql:null:772957769406edfc65b388edec255a2299d3ebd4:create

create index halodb.idx_meddra_seq_hlt_pref_term_language_code_u on
    halodb.meddra_seq_hlt_pref_term ( upper(language_code) );

