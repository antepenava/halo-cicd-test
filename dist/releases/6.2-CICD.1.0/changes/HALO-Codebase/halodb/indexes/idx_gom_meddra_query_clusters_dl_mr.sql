-- liquibase formatted sql
-- changeset HALODB:1764329132776 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_meddra_query_clusters_dl_mr.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_meddra_query_clusters_dl_mr.sql:null:adb4e6eafce46f33bfb6797b7011af48c575a073:create

create index halodb.idx_gom_meddra_query_clusters_dl_mr on
    halodb.gom_meddra_query_clusters_dl (
        master_id,
        linked_master_id,
        entity_id
    );

