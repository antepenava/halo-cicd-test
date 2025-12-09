-- liquibase formatted sql
-- changeset HALODB:1764329188745 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_pref_term_mv_lang_hlgt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_pref_term_mv_lang_hlgt.sql:null:169eda9783deaaa3e678f11a34085d75a7d336ea:create

create index halodb.idx_meddra_seq_hlgt_pref_term_mv_lang_hlgt on
    halodb.meddra_seq_hlgt_pref_term (
        meddra_version,
        language_code,
        hlgt_code
    );

