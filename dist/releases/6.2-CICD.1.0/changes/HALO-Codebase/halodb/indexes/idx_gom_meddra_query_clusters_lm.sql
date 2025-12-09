-- liquibase formatted sql
-- changeset HALODB:1764329132834 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_meddra_query_clusters_lm.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_meddra_query_clusters_lm.sql:null:44c4c2b24c9667ae4f0e43c3c41ed35e4160d9b2:create

create index halodb.idx_gom_meddra_query_clusters_lm on
    halodb.gom_meddra_query_clusters (
        linked_master_id,
        linked_revision,
        entity_id
    );

