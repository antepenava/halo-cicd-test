-- liquibase formatted sql
-- changeset HALODB:1764329187516 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_hlt_comp_hlt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_hlt_comp_hlt_code.sql:null:5ad86f3aa40707b9151762bc6c4fcfd0ddaf66a7:create

create index halodb.idx_meddra_seq_hlgt_hlt_comp_hlt_code on
    halodb.meddra_seq_hlgt_hlt_comp (
        hlt_code
    );

