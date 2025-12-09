create or replace force editionable view interface_datamart.vw_gom_user_widgets_delete_log (
    pk,
    gom_user_widgets_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_user_widgets_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_user_widgets_delete_log src;


-- sqlcl_snapshot {"hash":"4d16539429459653f6696f4a32c3eb476980367d","type":"VIEW","name":"VW_GOM_USER_WIDGETS_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}