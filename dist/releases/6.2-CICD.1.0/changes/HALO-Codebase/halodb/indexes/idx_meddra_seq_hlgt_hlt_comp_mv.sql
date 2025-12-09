-- liquibase formatted sql
-- changeset HALODB:1764329187773 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_hlt_comp_mv.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_hlt_comp_mv.sql:null:23834f47587493ddf554fa3ff58b7fd6618a5a6c:create

create index halodb.idx_meddra_seq_hlgt_hlt_comp_mv on
    halodb.meddra_seq_hlgt_hlt_comp (
        meddra_version
    );

