-- liquibase formatted sql
-- changeset HALODB:1764329132962 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_meddra_query_clusters_mr.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_meddra_query_clusters_mr.sql:null:b67e3b998425cf8c5b17305471919b7072bbc807:create

create index halodb.idx_gom_meddra_query_clusters_mr on
    halodb.gom_meddra_query_clusters (
        master_id,
        revision,
        entity_id
    );

