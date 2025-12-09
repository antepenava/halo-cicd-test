create or replace force editionable view interface_datamart.vw_meddra_smq_config_delete_log (
    pk,
    meddra_smq_config_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_smq_config_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_smq_config_delete_log src;


-- sqlcl_snapshot {"hash":"977ad1914a649fbde9bb553e6df0832c2e374b87","type":"VIEW","name":"VW_MEDDRA_SMQ_CONFIG_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}