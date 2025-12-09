-- liquibase formatted sql
-- changeset HALODB:1764329191966 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_low_level_term_llt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_low_level_term_llt_name.sql:null:8f232ec8e2a5b0faeb53027c0f8f9d3a9bcb76d9:create

create index halodb.idx_meddra_seq_low_level_term_llt_name on
    halodb.meddra_seq_low_level_term (
        llt_name
    );

