-- liquibase formatted sql
-- changeset HALODB:1764329902009 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_meddra_clusters.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_meddra_clusters.sql:null:b4b7dca80abd1f46fdca76af02cf9b646fae80d7:create

create or replace force editionable view halodb.vw_gom_meddra_clusters (
    gom_meddra_cluster_id,
    cluster_threshold_low,
    cluster_threshold_high,
    term_collection_count,
    last_modified_date,
    temporary_ind,
    contained_clusters_ind
) as
    select
        src.gom_meddra_cluster_id,
        src.cluster_threshold_low,
        src.cluster_threshold_high,
        src.term_collection_count,
        src.last_modified_date,
        src.temporary_ind,
        src.contained_clusters_ind
    from
        halodb.gom_meddra_clusters src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

