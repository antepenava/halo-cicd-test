-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329963856 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_meddra_query_clusters.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_meddra_query_clusters.sql:null:b9429d3d179baf94a3c4e750501fe0c72d79507e:create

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

