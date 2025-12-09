create or replace force editionable view interface_datamart.vw_gom_user_other_organizations_delete_log (
    pk,
    gom_user_other_organizations_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_user_other_organizations_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_user_other_organizations_delete_log src;


-- sqlcl_snapshot {"hash":"edc0dc74cf24c824148a03395069a1a951ee004f","type":"VIEW","name":"VW_GOM_USER_OTHER_ORGANIZATIONS_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}