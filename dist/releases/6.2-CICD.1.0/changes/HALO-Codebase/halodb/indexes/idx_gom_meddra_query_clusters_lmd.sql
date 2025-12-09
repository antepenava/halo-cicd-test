-- liquibase formatted sql
-- changeset HALODB:1764329132899 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_meddra_query_clusters_lmd.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_meddra_query_clusters_lmd.sql:null:2683abbb82e5c7c635984754e75c66c6b6a1f98d:create

create index halodb.idx_gom_meddra_query_clusters_lmd on
    halodb.gom_meddra_query_clusters (
        last_modified_date,
        entity_id
    );

