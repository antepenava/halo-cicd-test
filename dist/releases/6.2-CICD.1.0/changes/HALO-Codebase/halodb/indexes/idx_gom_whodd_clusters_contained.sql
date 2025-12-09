-- liquibase formatted sql
-- changeset HALODB:1764329149604 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_whodd_clusters_contained.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_whodd_clusters_contained.sql:null:f9ff242c1a3e651dc7dd3c427f7a54ebb6e5da77:create

create index halodb.idx_gom_whodd_clusters_contained on
    halodb.gom_whodd_clusters (
        contained_clusters_ind
    );

