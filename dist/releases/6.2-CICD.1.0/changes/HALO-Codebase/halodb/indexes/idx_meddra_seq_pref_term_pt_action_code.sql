-- liquibase formatted sql
-- changeset HALODB:1764329193123 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_pref_term_pt_action_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_pref_term_pt_action_code.sql:null:10e2cae45da2390f1d1a878a73d40f5ffa150c68:create

create index halodb.idx_meddra_seq_pref_term_pt_action_code on
    halodb.meddra_seq_pref_term (
        pt_action_code
    );

