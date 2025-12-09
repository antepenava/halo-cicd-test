create or replace force editionable view interface_datamart.vw_mir_mfr_ref_fsca (
    mir_mfr_ref_fsca_id,
    mir_admin_info_id,
    mfr_ref_fsca_value,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_mfr_ref_fsca_id,
        src.mir_admin_info_id,
        src.mfr_ref_fsca_value,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_mfr_ref_fsca src;


-- sqlcl_snapshot {"hash":"922e67717b5b8eeaf6649ddaf8fec384fff177cf","type":"VIEW","name":"VW_MIR_MFR_REF_FSCA","schemaName":"INTERFACE_DATAMART","sxml":""}