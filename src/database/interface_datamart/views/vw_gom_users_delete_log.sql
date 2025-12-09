create or replace force editionable view interface_datamart.vw_gom_users_delete_log (
    pk,
    gom_users_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_users_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_users_delete_log src;


-- sqlcl_snapshot {"hash":"f844336ca95d3c4e759169caf3e6ab2564cb609a","type":"VIEW","name":"VW_GOM_USERS_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}