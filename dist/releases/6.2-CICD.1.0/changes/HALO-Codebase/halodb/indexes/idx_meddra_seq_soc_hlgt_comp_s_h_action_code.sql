-- liquibase formatted sql
-- changeset HALODB:1764329194142 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_hlgt_comp_s_h_action_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_hlgt_comp_s_h_action_code.sql:null:7e46e9cb619b02ac9a1707916fc3d37289f47126:create

create index halodb.idx_meddra_seq_soc_hlgt_comp_s_h_action_code on
    halodb.meddra_seq_soc_hlgt_comp (
        s_h_action_code
    );

