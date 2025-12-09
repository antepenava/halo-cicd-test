-- liquibase formatted sql
-- changeset HALODB:1764329178053 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_hlt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_hlt_name_u.sql:null:78b8320d87713376d35efbb9a20b27c3701622e9:create

create index halodb.idx_meddra_hierarchy_hlt_name_u on
    halodb.meddra_hierarchy ( upper(hlt_name) );

