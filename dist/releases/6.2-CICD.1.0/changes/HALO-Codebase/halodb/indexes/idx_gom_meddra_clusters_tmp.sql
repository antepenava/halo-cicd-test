-- liquibase formatted sql
-- changeset HALODB:1764329132713 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_meddra_clusters_tmp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_meddra_clusters_tmp.sql:null:37c9529c9b7e6fc28638a9d3a35b1c993806b692:create

create index halodb.idx_gom_meddra_clusters_tmp on
    halodb.gom_meddra_clusters (
        temporary_ind,
        entity_id
    );

