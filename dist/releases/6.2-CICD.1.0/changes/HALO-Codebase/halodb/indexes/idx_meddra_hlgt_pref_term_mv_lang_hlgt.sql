-- liquibase formatted sql
-- changeset HALODB:1764329181263 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_pref_term_mv_lang_hlgt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_pref_term_mv_lang_hlgt.sql:null:34a96a831d10921e8280356cc50fe6f0fd437304:create

create index halodb.idx_meddra_hlgt_pref_term_mv_lang_hlgt on
    halodb.meddra_hlgt_pref_term (
        meddra_version,
        language_code,
        hlgt_code
    );

