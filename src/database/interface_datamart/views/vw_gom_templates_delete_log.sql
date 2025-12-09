create or replace force editionable view interface_datamart.vw_gom_templates_delete_log (
    pk,
    gom_templates_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_templates_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_templates_delete_log src;


-- sqlcl_snapshot {"hash":"a553cfb0d183b0fab951dcfebf5ec0a2da8302cf","type":"VIEW","name":"VW_GOM_TEMPLATES_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}