create or replace force editionable view halodb.vw_gom_meddra_query_clusters (
    gom_meddra_query_clusters_id,
    master_id,
    revision,
    linked_master_id,
    linked_revision,
    cluster_name,
    similarity,
    last_modified_date,
    temporary_ind
) as
    select
        src.gom_meddra_query_clusters_id,
        src.master_id,
        src.revision,
        src.linked_master_id,
        src.linked_revision,
        src.cluster_name,
        src.similarity,
        src.last_modified_date,
        src.temporary_ind
    from
        halodb.gom_meddra_query_clusters src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"b5d7631c46ed7760a74f9fbf4c53f40be096fdb0","type":"VIEW","name":"VW_GOM_MEDDRA_QUERY_CLUSTERS","schemaName":"HALODB","sxml":""}