create or replace force editionable view interface_datamart.vw_gom_search_configuration_delete_log (
    pk,
    gom_search_configuration_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_search_configuration_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_search_configuration_delete_log src;


-- sqlcl_snapshot {"hash":"c3d0d2501e206a975159adca236002611d04a16c","type":"VIEW","name":"VW_GOM_SEARCH_CONFIGURATION_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}