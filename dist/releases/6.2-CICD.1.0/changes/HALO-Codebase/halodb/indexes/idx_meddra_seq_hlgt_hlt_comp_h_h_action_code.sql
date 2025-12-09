-- liquibase formatted sql
-- changeset HALODB:1764329187383 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_hlt_comp_h_h_action_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_hlt_comp_h_h_action_code.sql:null:be9a5c1d3a862fc19092267e184848628d8e5fa1:create

create index halodb.idx_meddra_seq_hlgt_hlt_comp_h_h_action_code on
    halodb.meddra_seq_hlgt_hlt_comp (
        h_h_action_code
    );

