-- liquibase formatted sql
-- changeset HALODB:1764329149554 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_whodd_clusters_cluster_threshold_low.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_whodd_clusters_cluster_threshold_low.sql:null:fe5fac308d7407f1c3c360c63ecee6c5dc47d1e4:create

create index halodb.idx_gom_whodd_clusters_cluster_threshold_low on
    halodb.gom_whodd_clusters (
        cluster_threshold_low
    );

