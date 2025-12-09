-- liquibase formatted sql
-- changeset HALODB:1764329193062 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_pref_term_primary_hlt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_pref_term_primary_hlt_code.sql:null:e930416a9b6a5014019c37e6a495d293941a08a3:create

create index halodb.idx_meddra_seq_pref_term_primary_hlt_code on
    halodb.meddra_seq_pref_term (
        primary_hlt_code
    );

