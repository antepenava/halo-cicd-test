-- liquibase formatted sql
-- changeset HALODB:1764329096803 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_meddra_query_clusters_idx1.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_meddra_query_clusters_idx1.sql:null:123ab9c062050a082fff11fd94f95400871bf534:create

create index halodb.gom_meddra_query_clusters_idx1 on
    halodb.gom_meddra_query_clusters_old (
        master_id
    );

