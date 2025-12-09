-- liquibase formatted sql
-- changeset HALODB:1764329192247 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_low_level_term_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_low_level_term_mv_lang.sql:null:981a6c9cddd1aba0a8be1bd28aea448dba235336:create

create index halodb.idx_meddra_seq_low_level_term_mv_lang on
    halodb.meddra_seq_low_level_term (
        meddra_version,
        language_code
    );

