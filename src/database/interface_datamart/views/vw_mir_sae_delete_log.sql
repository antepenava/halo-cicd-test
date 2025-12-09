create or replace force editionable view interface_datamart.vw_mir_sae_delete_log (
    pk,
    mir_sae_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_sae_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_sae_delete_log src;


-- sqlcl_snapshot {"hash":"ee8d60c994c78c63118ed089dac830ff7f28d207","type":"VIEW","name":"VW_MIR_SAE_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}