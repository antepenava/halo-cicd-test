-- liquibase formatted sql
-- changeset HALODB:1764329177811 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_hlgt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_hlgt_name.sql:null:591c02369830d8ac3e0113f4a4ddc710dae0bc59:create

create index halodb.idx_meddra_hierarchy_hlgt_name on
    halodb.meddra_hierarchy (
        hlgt_name
    );

