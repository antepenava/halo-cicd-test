-- liquibase formatted sql
-- changeset HALODB:1764329177933 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_hlt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_hlt_code.sql:null:602c82c2a8ce9b4ad63d12ec902c94d0bec50d26:create

create index halodb.idx_meddra_hierarchy_hlt_code on
    halodb.meddra_hierarchy (
        hlt_code
    );

