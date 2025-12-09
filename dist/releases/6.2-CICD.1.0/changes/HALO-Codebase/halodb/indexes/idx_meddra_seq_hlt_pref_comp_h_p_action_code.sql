-- liquibase formatted sql
-- changeset HALODB:1764329188931 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlt_pref_comp_h_p_action_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlt_pref_comp_h_p_action_code.sql:null:62ffff1fbac6c2a1718f4bb97feded4327de3480:create

create index halodb.idx_meddra_seq_hlt_pref_comp_h_p_action_code on
    halodb.meddra_seq_hlt_pref_comp (
        h_p_action_code
    );

