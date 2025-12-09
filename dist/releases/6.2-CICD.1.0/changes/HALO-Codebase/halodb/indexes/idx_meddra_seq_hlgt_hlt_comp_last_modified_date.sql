-- liquibase formatted sql
-- changeset HALODB:1764329187709 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_hlt_comp_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_hlt_comp_last_modified_date.sql:null:2797dd9cfd255d466e67bbee89590a6b76666d56:create

create index halodb.idx_meddra_seq_hlgt_hlt_comp_last_modified_date on
    halodb.meddra_seq_hlgt_hlt_comp (
        last_modified_date
    );

