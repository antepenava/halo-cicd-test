create or replace force editionable view interface_datamart.vw_gom_lv_delete_log (
    pk,
    gom_lv_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.lv_id as gom_lv_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_lv_delete_log src;


-- sqlcl_snapshot {"hash":"170390c96eaad2c19d53dc31f5076e5755182482","type":"VIEW","name":"VW_GOM_LV_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}