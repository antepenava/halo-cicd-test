-- liquibase formatted sql
-- changeset HALODB:1764329133030 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_meddra_query_clusters_sim.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_meddra_query_clusters_sim.sql:null:4f22b4986a25794a7317434677cac6cca5922fbf:create

create index halodb.idx_gom_meddra_query_clusters_sim on
    halodb.gom_meddra_query_clusters (
        similarity,
        entity_id
    );

