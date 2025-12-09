create or replace force editionable view interface_datamart.vw_term_level_x_collection_delete_log (
    pk,
    term_level_x_collection_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.term_level_x_collection_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_term_level_x_collection_delete_log src;


-- sqlcl_snapshot {"hash":"3b5b85cb5c09086bfadd0ee8efa45b221d54278b","type":"VIEW","name":"VW_TERM_LEVEL_X_COLLECTION_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}