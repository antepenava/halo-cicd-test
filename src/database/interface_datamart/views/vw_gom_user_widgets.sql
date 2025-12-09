create or replace force editionable view interface_datamart.vw_gom_user_widgets (
    id,
    user_login_id,
    page_id,
    widget_id,
    hide,
    last_modified_date,
    source_rowid
) as
    select
        src.id,
        src.user_login_id,
        src.page_id,
        src.widget_id,
        src.hide,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_user_widgets src;


-- sqlcl_snapshot {"hash":"1730c9a1814a3fb19b3dd37112813856c40a2240","type":"VIEW","name":"VW_GOM_USER_WIDGETS","schemaName":"INTERFACE_DATAMART","sxml":""}