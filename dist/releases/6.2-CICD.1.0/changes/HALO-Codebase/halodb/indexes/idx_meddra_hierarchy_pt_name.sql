-- liquibase formatted sql
-- changeset HALODB:1764329178895 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_pt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_pt_name.sql:null:0fe40b1d02f57bdf416a7542e21485fb923855b2:create

create index halodb.idx_meddra_hierarchy_pt_name on
    halodb.meddra_hierarchy (
        pt_name
    );

