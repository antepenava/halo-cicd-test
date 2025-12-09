create or replace force editionable view interface_datamart.vw_gom_data_load_templates_delete_log (
    pk,
    gom_data_load_templates_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_data_load_templates_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_data_load_templates_delete_log src;


-- sqlcl_snapshot {"hash":"8f1f182e3c883724aba35bf197ad7b90d443370f","type":"VIEW","name":"VW_GOM_DATA_LOAD_TEMPLATES_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}