-- liquibase formatted sql
-- changeset HALODB:1764329193743 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_hlgt_comp_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_hlgt_comp_meddra_version.sql:null:e7be1168a7e165139c31c2158a9aedb437402190:create

create index halodb.idx_meddra_seq_soc_hlgt_comp_meddra_version on
    halodb.meddra_seq_soc_hlgt_comp (
        meddra_version
    );

