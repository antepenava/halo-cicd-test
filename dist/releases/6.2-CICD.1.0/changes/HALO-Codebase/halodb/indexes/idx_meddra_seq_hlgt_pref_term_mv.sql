-- liquibase formatted sql
-- changeset HALODB:1764329188616 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_pref_term_mv.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_pref_term_mv.sql:null:7eeeed54d87e9b93457f86e2b150e27f06097cb9:create

create index halodb.idx_meddra_seq_hlgt_pref_term_mv on
    halodb.meddra_seq_hlgt_pref_term (
        meddra_version
    );

