create or replace force editionable view interface_datamart.vw_gom_lv_metadata_delete_log (
    pk,
    gom_lv_metadata_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_lv_metadata_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_lv_metadata_delete_log src;


-- sqlcl_snapshot {"hash":"de1ebd7f54201688320c79a9382675b92a3f55d5","type":"VIEW","name":"VW_GOM_LV_METADATA_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}