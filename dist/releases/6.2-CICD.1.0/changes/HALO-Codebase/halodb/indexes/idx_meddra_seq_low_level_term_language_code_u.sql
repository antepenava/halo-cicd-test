-- liquibase formatted sql
-- changeset HALODB:1764329191285 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_low_level_term_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_low_level_term_language_code_u.sql:null:6e09a6af2e774c7ee5ba6b8e150a4f42c01f5e5d:create

create index halodb.idx_meddra_seq_low_level_term_language_code_u on
    halodb.meddra_seq_low_level_term ( upper(language_code) );

