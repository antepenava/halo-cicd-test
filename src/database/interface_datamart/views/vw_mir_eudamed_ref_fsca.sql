create or replace force editionable view interface_datamart.vw_mir_eudamed_ref_fsca (
    mir_eudamed_ref_fsca_id,
    mir_admin_info_id,
    eudamed_ref_fsca_value,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_eudamed_ref_fsca_id,
        src.mir_admin_info_id,
        src.eudamed_ref_fsca_value,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_eudamed_ref_fsca src;


-- sqlcl_snapshot {"hash":"8bd4b9fe868aa12bb1fbceae7d9996a6ff8206e7","type":"VIEW","name":"VW_MIR_EUDAMED_REF_FSCA","schemaName":"INTERFACE_DATAMART","sxml":""}