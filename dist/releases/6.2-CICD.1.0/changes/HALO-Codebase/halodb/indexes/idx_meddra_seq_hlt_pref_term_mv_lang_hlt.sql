-- liquibase formatted sql
-- changeset HALODB:1764329190332 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_term_mv_lang_hlt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_term_mv_lang_hlt.sql:null:1cf448a717ef0b63da185211040d6f9f67913296:create

create index halodb.idx_meddra_seq_hlt_pref_term_mv_lang_hlt on
    halodb.meddra_seq_hlt_pref_term (
        meddra_version,
        language_code,
        hlt_code
    );

