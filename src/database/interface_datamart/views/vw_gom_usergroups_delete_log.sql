create or replace force editionable view interface_datamart.vw_gom_usergroups_delete_log (
    pk,
    gom_usergroups_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_usergroups_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_usergroups_delete_log src;


-- sqlcl_snapshot {"hash":"98fc7aa30e824bac0c68a31b3281fb6ed3730400","type":"VIEW","name":"VW_GOM_USERGROUPS_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}