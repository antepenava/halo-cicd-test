-- liquibase formatted sql
-- changeset HALODB:1764329180256 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_hlt_comp_hlgt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_hlt_comp_hlgt_code.sql:null:63dea4ce5848be81a9c45aede89d6baf631a9f8a:create

create index halodb.idx_meddra_hlgt_hlt_comp_hlgt_code on
    halodb.meddra_hlgt_hlt_comp (
        hlgt_code
    );

