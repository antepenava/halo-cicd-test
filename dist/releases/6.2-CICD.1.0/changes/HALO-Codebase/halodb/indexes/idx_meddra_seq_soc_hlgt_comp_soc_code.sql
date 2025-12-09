-- liquibase formatted sql
-- changeset HALODB:1764329194207 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_hlgt_comp_soc_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_hlgt_comp_soc_code.sql:null:dceeba3cd98b6f9b4432ed8499ed47545c27ef73:create

create index halodb.idx_meddra_seq_soc_hlgt_comp_soc_code on
    halodb.meddra_seq_soc_hlgt_comp (
        soc_code
    );

