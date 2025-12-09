create or replace force editionable view interface_datamart.vw_gom_users_in_groups (
    gom_users_in_groups_id,
    users_in_groups_user_id,
    users_in_groups_usergroup_id,
    users_in_groups_territory,
    users_in_groups_readonly,
    users_in_groups_createtime,
    users_in_groups_lastchanged,
    last_modified_date,
    source_rowid
) as
    select
        src.users_in_groups_id as gom_users_in_groups_id,
        src.users_in_groups_user_id,
        src.users_in_groups_usergroup_id,
        src.users_in_groups_territory,
        src.users_in_groups_readonly,
        src.users_in_groups_createtime,
        src.users_in_groups_lastchanged,
        src.last_modified_date,
        src.rowid              as source_rowid
    from
        halodb.vw_gom_users_in_groups src;


-- sqlcl_snapshot {"hash":"9be5ff16effe91c6491daca34840f53dfd9838f2","type":"VIEW","name":"VW_GOM_USERS_IN_GROUPS","schemaName":"INTERFACE_DATAMART","sxml":""}