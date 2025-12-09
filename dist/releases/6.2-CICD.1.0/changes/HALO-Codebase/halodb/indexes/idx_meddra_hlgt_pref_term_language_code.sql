-- liquibase formatted sql
-- changeset HALODB:1764329181012 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_pref_term_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_pref_term_language_code.sql:null:a1aae7700cd1072c24a01bbd6af6227a6164b544:create

create index halodb.idx_meddra_hlgt_pref_term_language_code on
    halodb.meddra_hlgt_pref_term (
        language_code
    );

