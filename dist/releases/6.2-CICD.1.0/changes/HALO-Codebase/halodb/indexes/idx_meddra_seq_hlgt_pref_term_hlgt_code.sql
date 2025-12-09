-- liquibase formatted sql
-- changeset HALODB:1764329188218 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_pref_term_hlgt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_pref_term_hlgt_code.sql:null:88af43e00c2885f020b9b8a43ef4bb361df6ffd3:create

create index halodb.idx_meddra_seq_hlgt_pref_term_hlgt_code on
    halodb.meddra_seq_hlgt_pref_term (
        hlgt_code
    );

