-- liquibase formatted sql
-- changeset HALODB:1764329132650 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_meddra_clusters_contained.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_meddra_clusters_contained.sql:null:befc8032ab2f541c119927087d00c5ea38f5a4dc:create

create index halodb.idx_gom_meddra_clusters_contained on
    halodb.gom_meddra_clusters (
        contained_clusters_ind
    );

