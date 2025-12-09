create or replace force editionable view interface_datamart.vw_adr_drug_device_delete_log (
    pk,
    adr_drug_device_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_g_k_device_id as adr_drug_device_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_g_k_device_delete_log src;


-- sqlcl_snapshot {"hash":"3ce7e70588e7a1e6de7c95cd5e4f2d5b2fd2ad05","type":"VIEW","name":"VW_ADR_DRUG_DEVICE_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}