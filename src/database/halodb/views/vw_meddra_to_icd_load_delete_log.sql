create or replace force editionable view halodb.vw_meddra_to_icd_load_delete_log (
    pk,
    meddra_to_icd_load_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_to_icd_load_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.meddra_to_icd_load_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"2fc842bfa787e0e6f90f25c0f66fb800d86d5d84","type":"VIEW","name":"VW_MEDDRA_TO_ICD_LOAD_DELETE_LOG","schemaName":"HALODB","sxml":""}