create or replace force editionable view halodb.vw_gom_collection_x_prd_delete_log (
    pk,
    gom_collection_x_prd_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_collection_x_prd_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_collection_x_prd_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"27a085a4e75b5c1ab31525c5990f367cfda119da","type":"VIEW","name":"VW_GOM_COLLECTION_X_PRD_DELETE_LOG","schemaName":"HALODB","sxml":""}