-- liquibase formatted sql
-- changeset HALODB:1764329182269 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_term_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_term_language_code.sql:null:d3ddeed0c9181c8f490ce4c720e1d17c80f92307:create

create index halodb.idx_meddra_hlt_pref_term_language_code on
    halodb.meddra_hlt_pref_term (
        language_code
    );

