create or replace force editionable view halodb.vw_gom_search_configuration_delete_log (
    pk,
    gom_search_configuration_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_search_configuration_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_search_configuration_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"a3b901e910454dc4b6609d15a560fdf1f5e9328f","type":"VIEW","name":"VW_GOM_SEARCH_CONFIGURATION_DELETE_LOG","schemaName":"HALODB","sxml":""}