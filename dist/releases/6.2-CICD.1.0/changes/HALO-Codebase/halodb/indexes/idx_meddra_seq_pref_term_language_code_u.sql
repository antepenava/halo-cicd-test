-- liquibase formatted sql
-- changeset HALODB:1764329192684 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_pref_term_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_pref_term_language_code_u.sql:null:75bda5bad60cf777d4e566d6b1e05dd6c400fca4:create

create index halodb.idx_meddra_seq_pref_term_language_code_u on
    halodb.meddra_seq_pref_term ( upper(language_code) );

