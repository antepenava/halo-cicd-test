-- liquibase formatted sql
-- changeset HALODB:1764329183674 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_low_level_term_mv_lang_llt_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_low_level_term_mv_lang_llt_e.sql:null:fdc8fe57d77e11a0f0b7028ba0041571ced93d62:create

create index halodb.idx_meddra_low_level_term_mv_lang_llt_e on
    halodb.meddra_low_level_term (
        meddra_version,
        language_code,
        llt_code,
        entity_id
    );

