-- liquibase formatted sql
-- changeset HALODB:1764329188814 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_pref_term_mv_lang_hlgt_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_pref_term_mv_lang_hlgt_e.sql:null:b2abacc00b38e042b14a294912360f5f0e57c326:create

create index halodb.idx_meddra_seq_hlgt_pref_term_mv_lang_hlgt_e on
    halodb.meddra_seq_hlgt_pref_term (
        meddra_version,
        language_code,
        hlgt_code,
        entity_id
    );

