create or replace force editionable view interface_datamart.vw_mir_eudamed_ref_fsca_delete_log (
    pk,
    mir_eudamed_ref_fsca_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_eudamed_ref_fsca_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_eudamed_ref_fsca_delete_log src;


-- sqlcl_snapshot {"hash":"4b8fb0cc7ee8315a04bcbeb5cbb2f0b916302f99","type":"VIEW","name":"VW_MIR_EUDAMED_REF_FSCA_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}