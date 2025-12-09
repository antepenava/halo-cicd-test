create or replace force editionable view interface_datamart.vw_meddra_pt_gender_specific (
    meddra_pt_gender_specific_id,
    pt_code,
    pt_name,
    gender_specific_flag,
    comment_pt_gender_specific,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_pt_gender_specific_id,
        src.pt_code,
        src.pt_name,
        src.gender_specific_flag,
        src.comment_pt_gender_specific,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_pt_gender_specific src;


-- sqlcl_snapshot {"hash":"a8000b2f96b86574945175062da772e17a60e14a","type":"VIEW","name":"VW_MEDDRA_PT_GENDER_SPECIFIC","schemaName":"INTERFACE_DATAMART","sxml":""}