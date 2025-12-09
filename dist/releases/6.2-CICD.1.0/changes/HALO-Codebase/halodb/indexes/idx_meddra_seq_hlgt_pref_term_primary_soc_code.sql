-- liquibase formatted sql
-- changeset HALODB:1764329188869 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_pref_term_primary_soc_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_pref_term_primary_soc_code.sql:null:7b6e7df0ea553e73639cd03fde594b16f5e8352f:create

create index halodb.idx_meddra_seq_hlgt_pref_term_primary_soc_code on
    halodb.meddra_seq_hlgt_pref_term (
        primary_soc_code
    );

