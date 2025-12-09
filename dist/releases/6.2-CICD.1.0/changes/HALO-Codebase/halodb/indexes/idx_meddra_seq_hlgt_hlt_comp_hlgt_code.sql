-- liquibase formatted sql
-- changeset HALODB:1764329187451 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_hlt_comp_hlgt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_hlt_comp_hlgt_code.sql:null:0b91290016b897b2ba557bc9529f2002a6ae39de:create

create index halodb.idx_meddra_seq_hlgt_hlt_comp_hlgt_code on
    halodb.meddra_seq_hlgt_hlt_comp (
        hlgt_code
    );

