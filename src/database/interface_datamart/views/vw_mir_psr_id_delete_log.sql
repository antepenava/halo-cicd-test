create or replace force editionable view interface_datamart.vw_mir_psr_id_delete_log (
    pk,
    mir_psr_id_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_psr_id_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_psr_id_delete_log src;


-- sqlcl_snapshot {"hash":"95679ab1b1757aacffab2675b7406a65c8260dd9","type":"VIEW","name":"VW_MIR_PSR_ID_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}