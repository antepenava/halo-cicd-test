-- liquibase formatted sql
-- changeset HALODB:1764329188161 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_pref_term_hlgt_action_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_pref_term_hlgt_action_code.sql:null:2380da83efbc97314de61324f44a76916710b994:create

create index halodb.idx_meddra_seq_hlgt_pref_term_hlgt_action_code on
    halodb.meddra_seq_hlgt_pref_term (
        hlgt_action_code
    );

