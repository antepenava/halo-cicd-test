create or replace force editionable view interface_datamart.vw_gom_users_in_groups_delete_log (
    pk,
    gom_users_in_groups_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_users_in_groups_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_users_in_groups_delete_log src;


-- sqlcl_snapshot {"hash":"dd0b0fd0a9aa2bb3f1504d8f79dfa74fea49d78f","type":"VIEW","name":"VW_GOM_USERS_IN_GROUPS_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}