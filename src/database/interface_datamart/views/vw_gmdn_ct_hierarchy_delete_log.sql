create or replace force editionable view interface_datamart.vw_gmdn_ct_hierarchy_delete_log (
    pk,
    gmdn_ct_hierarchy_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gmdn_ct_hierarchy_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gmdn_ct_hierarchy_delete_log src;


-- sqlcl_snapshot {"hash":"ec13a8e700a87f66e7c319412f89e00027707d15","type":"VIEW","name":"VW_GMDN_CT_HIERARCHY_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}