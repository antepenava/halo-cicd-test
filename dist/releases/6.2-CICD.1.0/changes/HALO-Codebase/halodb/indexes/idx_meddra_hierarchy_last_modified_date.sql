-- liquibase formatted sql
-- changeset HALODB:1764329178244 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_last_modified_date.sql:null:0f21215fd357fcc0fbae0979f323c39597e5cae6:create

create index halodb.idx_meddra_hierarchy_last_modified_date on
    halodb.meddra_hierarchy (
        last_modified_date
    );

