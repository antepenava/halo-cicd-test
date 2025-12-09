create or replace force editionable view interface_datamart.vw_mir_psr_delete_log (
    pk,
    mir_psr_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_psr_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_psr_delete_log src;


-- sqlcl_snapshot {"hash":"50b3ab89b0c68a9119dd0257d91f31f1acfa26b1","type":"VIEW","name":"VW_MIR_PSR_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}