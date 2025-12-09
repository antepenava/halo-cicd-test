create or replace force editionable view interface_datamart.vw_meddra_smq_list_delete_log (
    pk,
    meddra_smq_list_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_smq_list_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_smq_list_delete_log src;


-- sqlcl_snapshot {"hash":"112fabc85320e1d4db9f5b2bf159b03d61a4404d","type":"VIEW","name":"VW_MEDDRA_SMQ_LIST_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}