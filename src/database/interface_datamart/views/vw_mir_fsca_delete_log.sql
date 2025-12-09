create or replace force editionable view interface_datamart.vw_mir_fsca_delete_log (
    pk,
    mir_fsca_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_fsca_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_fsca_delete_log src;


-- sqlcl_snapshot {"hash":"fcb9e4382a3f766972f8c305ac6b5868bccc7d55","type":"VIEW","name":"VW_MIR_FSCA_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}