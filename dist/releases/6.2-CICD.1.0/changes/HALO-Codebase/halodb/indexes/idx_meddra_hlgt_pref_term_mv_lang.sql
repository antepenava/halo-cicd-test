-- liquibase formatted sql
-- changeset HALODB:1764329181203 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_pref_term_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_pref_term_mv_lang.sql:null:9f4895a1b015f277bfbe90b604d58a422fcad4a2:create

create index halodb.idx_meddra_hlgt_pref_term_mv_lang on
    halodb.meddra_hlgt_pref_term (
        meddra_version,
        language_code
    );

