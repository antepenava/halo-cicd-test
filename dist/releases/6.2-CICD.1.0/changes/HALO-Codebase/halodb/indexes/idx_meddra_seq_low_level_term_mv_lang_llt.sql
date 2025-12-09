-- liquibase formatted sql
-- changeset HALODB:1764329192340 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_low_level_term_mv_lang_llt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_low_level_term_mv_lang_llt.sql:null:d773da93c4e4aae0ed85a1fe6fbd1f4053fed8a2:create

create index halodb.idx_meddra_seq_low_level_term_mv_lang_llt on
    halodb.meddra_seq_low_level_term (
        meddra_version,
        language_code,
        llt_code
    );

