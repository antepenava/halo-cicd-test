-- liquibase formatted sql
-- changeset HALODB:1764329096866 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_meddra_query_clusters_idx2.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_meddra_query_clusters_idx2.sql:null:6b659d4f50c581e6eda976111383afcfea3a029b:create

create index halodb.gom_meddra_query_clusters_idx2 on
    halodb.gom_meddra_query_clusters_old (
        linked_master_id
    );

