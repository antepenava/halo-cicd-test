-- liquibase formatted sql
-- changeset HALODB:1764329188285 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_pref_term_hlgt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_pref_term_hlgt_name.sql:null:de1f350419f0775525932499a06b166e9968722f:create

create index halodb.idx_meddra_seq_hlgt_pref_term_hlgt_name on
    halodb.meddra_seq_hlgt_pref_term (
        hlgt_name
    );

