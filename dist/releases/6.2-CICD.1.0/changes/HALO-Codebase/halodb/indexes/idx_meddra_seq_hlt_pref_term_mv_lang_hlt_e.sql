-- liquibase formatted sql
-- changeset HALODB:1764329190414 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_term_mv_lang_hlt_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_term_mv_lang_hlt_e.sql:null:ebdcad10ba9a2b1901d8f85281b1c430d249e1b0:create

create index halodb.idx_meddra_seq_hlt_pref_term_mv_lang_hlt_e on
    halodb.meddra_seq_hlt_pref_term (
        meddra_version,
        language_code,
        hlt_code,
        entity_id
    );

