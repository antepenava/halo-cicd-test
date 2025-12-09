-- liquibase formatted sql
-- changeset HALODB:1764329180466 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_hlt_comp_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_hlt_comp_last_modified_date.sql:null:3a3927133e75e45a671d53fc91a3da137208d9b9:create

create index halodb.idx_meddra_hlgt_hlt_comp_last_modified_date on
    halodb.meddra_hlgt_hlt_comp (
        last_modified_date
    );

