create or replace force editionable view interface_datamart.vw_meddra_smq_x_pt_delete_log (
    pk,
    meddra_smq_x_pt_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_smq_x_pt_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_smq_x_pt_delete_log src;


-- sqlcl_snapshot {"hash":"094617511cd461db4975a35e894bb48c5ac0e441","type":"VIEW","name":"VW_MEDDRA_SMQ_X_PT_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}