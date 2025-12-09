-- liquibase formatted sql
-- changeset HALODB:1764329193681 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_hlgt_comp_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_hlgt_comp_last_modified_date.sql:null:ddd237c141daa75ff96deb26243e1fb288d68a93:create

create index halodb.idx_meddra_seq_soc_hlgt_comp_last_modified_date on
    halodb.meddra_seq_soc_hlgt_comp (
        last_modified_date
    );

