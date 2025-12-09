-- liquibase formatted sql
-- changeset HALODB:1764329192419 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_low_level_term_mv_lang_llt_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_low_level_term_mv_lang_llt_e.sql:null:97571dab70a2615cdad57ba875f9d5306830e073:create

create index halodb.idx_meddra_seq_low_level_term_mv_lang_llt_e on
    halodb.meddra_seq_low_level_term (
        meddra_version,
        language_code,
        llt_code,
        entity_id
    );

