create or replace force editionable view interface_datamart.vw_meddra_to_snomed (
    meddra_to_snomed_id,
    meddra_llt_code,
    meddra_llt_name,
    snomed_ct_code,
    snomed_ct_fsn,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_to_snomed_id,
        src.meddra_llt_code,
        src.meddra_llt_name,
        src.snomed_ct_code,
        src.snomed_ct_fsn,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_to_snomed src;


-- sqlcl_snapshot {"hash":"b5c14ff46cabe15e85e1126a8de8a39a935622e1","type":"VIEW","name":"VW_MEDDRA_TO_SNOMED","schemaName":"INTERFACE_DATAMART","sxml":""}