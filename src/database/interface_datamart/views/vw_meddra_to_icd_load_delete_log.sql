create or replace force editionable view interface_datamart.vw_meddra_to_icd_load_delete_log (
    pk,
    meddra_to_icd_load_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_to_icd_load_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_to_icd_load_delete_log src;


-- sqlcl_snapshot {"hash":"c36b61dd9bf57131ae5c952e9b88a5efaf7f247a","type":"VIEW","name":"VW_MEDDRA_TO_ICD_LOAD_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}