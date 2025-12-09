create or replace force editionable view interface_datamart.vw_gom_orgentity_x_orgentity_delete_log (
    pk,
    gom_orgentity_x_orgentity_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_orgentity_x_orgentity_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_orgentity_x_orgentity_delete_log src;


-- sqlcl_snapshot {"hash":"18ac32d5529c7604df0bfb72ac691c4e300b1a5f","type":"VIEW","name":"VW_GOM_ORGENTITY_X_ORGENTITY_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}