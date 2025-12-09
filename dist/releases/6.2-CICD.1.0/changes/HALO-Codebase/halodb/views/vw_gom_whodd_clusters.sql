-- liquibase formatted sql
-- changeset HALODB:1764329910772 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_whodd_clusters.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_whodd_clusters.sql:null:e8c98238fdc9b1015002fb6f36e705377abf50ee:create

create or replace force editionable view halodb.vw_gom_whodd_clusters (
    gom_whodd_cluster_id,
    cluster_threshold_low,
    cluster_threshold_high,
    term_collection_count,
    last_modified_date,
    temporary_ind,
    contained_clusters_ind
) as
    select
        src.gom_whodd_cluster_id,
        src.cluster_threshold_low,
        src.cluster_threshold_high,
        src.term_collection_count,
        src.last_modified_date,
        src.temporary_ind,
        src.contained_clusters_ind
    from
        halodb.gom_whodd_clusters src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

