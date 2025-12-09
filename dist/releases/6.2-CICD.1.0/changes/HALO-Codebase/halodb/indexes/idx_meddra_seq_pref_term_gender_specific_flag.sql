-- liquibase formatted sql
-- changeset HALODB:1764329192558 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_pref_term_gender_specific_flag.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_pref_term_gender_specific_flag.sql:null:df6757880d7cb9c6c97f6e06f8ff3108487f3cc7:create

create index halodb.idx_meddra_seq_pref_term_gender_specific_flag on
    halodb.meddra_seq_pref_term (
        gender_specific_flag
    );

