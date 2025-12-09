create or replace force editionable view halodb.vw_gmdn_ct_hierarchy_delete_log (
    pk,
    gmdn_ct_hierarchy_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gmdn_ct_hierarchy_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gmdn_ct_hierarchy_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"53380153ef4bac5123fc0be4fe7a2d3ddb8a79f3","type":"VIEW","name":"VW_GMDN_CT_HIERARCHY_DELETE_LOG","schemaName":"HALODB","sxml":""}