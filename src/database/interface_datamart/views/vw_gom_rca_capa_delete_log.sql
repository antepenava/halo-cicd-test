create or replace force editionable view interface_datamart.vw_gom_rca_capa_delete_log (
    pk,
    gom_rca_capa_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_rca_capa_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_rca_capa_delete_log src;


-- sqlcl_snapshot {"hash":"b151f12b1aa03845187f8c2ce757adc77940ee3b","type":"VIEW","name":"VW_GOM_RCA_CAPA_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}