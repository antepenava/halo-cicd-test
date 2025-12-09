-- liquibase formatted sql
-- changeset HALODB:1764329177751 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_hlgt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_hlgt_code.sql:null:16689015cf1c3ad58ac4d2834b8fdbc60ea32852:create

create index halodb.idx_meddra_hierarchy_hlgt_code on
    halodb.meddra_hierarchy (
        hlgt_code
    );

