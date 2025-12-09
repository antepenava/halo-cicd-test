-- liquibase formatted sql
-- changeset HALODB:1764329179144 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_soc_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_soc_code.sql:null:6f8628e6aaf3405df2d6ee3fc8ad47f33217411c:create

create index halodb.idx_meddra_hierarchy_soc_code on
    halodb.meddra_hierarchy (
        soc_code
    );

