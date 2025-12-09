create or replace force editionable view interface_datamart.vw_gom_meddra_query_clusters (
    gom_meddra_query_clusters_id,
    linked_master_id,
    master_id,
    cluster_name,
    temporary_ind,
    source_rowid
) as
    select
        src.gom_meddra_query_clusters_id,
        src.linked_master_id,
        src.master_id,
        src.cluster_name,
        src.temporary_ind,
        src.rowid as source_rowid
    from
        halodb.vw_gom_meddra_query_clusters src;


-- sqlcl_snapshot {"hash":"b9429d3d179baf94a3c4e750501fe0c72d79507e","type":"VIEW","name":"VW_GOM_MEDDRA_QUERY_CLUSTERS","schemaName":"INTERFACE_DATAMART","sxml":""}