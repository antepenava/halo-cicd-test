-- liquibase formatted sql
-- changeset HALODB:1764329193006 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_pref_term_mv_lang_pt_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_pref_term_mv_lang_pt_e.sql:null:9c162586090f82b21e69f653a2fbd7d2c72261ef:create

create index halodb.idx_meddra_seq_pref_term_mv_lang_pt_e on
    halodb.meddra_seq_pref_term (
        meddra_version,
        language_code,
        pt_code,
        entity_id
    );

