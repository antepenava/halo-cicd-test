create or replace force editionable view interface_datamart.vw_gom_activity_reg_delete_log (
    pk,
    gom_activity_reg_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_activity_reg_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_activity_reg_delete_log src;


-- sqlcl_snapshot {"hash":"b847e99a267277b5d60db38af10aa9714d79669d","type":"VIEW","name":"VW_GOM_ACTIVITY_REG_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}