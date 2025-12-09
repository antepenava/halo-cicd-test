-- liquibase formatted sql
-- changeset HALODB:1764329193502 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_hlgt_comp_hlgt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_hlgt_comp_hlgt_code.sql:null:78d24229e5534988e5fd2ab7277cb08ccb5c55ef:create

create index halodb.idx_meddra_seq_soc_hlgt_comp_hlgt_code on
    halodb.meddra_seq_soc_hlgt_comp (
        hlgt_code
    );

