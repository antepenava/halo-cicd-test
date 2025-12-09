-- liquibase formatted sql
-- changeset HALODB:1764329132586 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_meddra_clusters_cluster_threshold_low.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_meddra_clusters_cluster_threshold_low.sql:null:8f2136962cab1970414272b395197f283ae92156:create

create index halodb.idx_gom_meddra_clusters_cluster_threshold_low on
    halodb.gom_meddra_clusters (
        cluster_threshold_low
    );

