create or replace force editionable view halodb.vw_gom_meddra_cluster_members (
    gom_meddra_cluster_member_id,
    gom_meddra_cluster_id,
    term_collection_id,
    term_collection_revision,
    last_modified_date,
    temporary_ind
) as
    select
        src.gom_meddra_cluster_member_id,
        src.gom_meddra_cluster_id,
        src.term_collection_id,
        src.term_collection_revision,
        src.last_modified_date,
        src.temporary_ind
    from
        halodb.gom_meddra_cluster_members src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"7eeea1240345362fa29aef7f1d94c9c6d78dd805","type":"VIEW","name":"VW_GOM_MEDDRA_CLUSTER_MEMBERS","schemaName":"HALODB","sxml":""}