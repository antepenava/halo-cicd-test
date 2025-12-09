create or replace force editionable view halodb.vw_meddra_pt_gender_specific (
    meddra_pt_gender_specific_id,
    pt_code,
    pt_name,
    gender_specific_flag,
    comment_pt_gender_specific,
    last_modified_date
) as
    select
        src.meddra_pt_gender_specific_id,
        src.pt_code,
        src.pt_name,
        src.gender_specific_flag,
        src.comment_pt_gender_specific,
        src.last_modified_date
    from
        halodb.meddra_pt_gender_specific src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"cb491270721e6c76d8292ba3659906ebcbd3957f","type":"VIEW","name":"VW_MEDDRA_PT_GENDER_SPECIFIC","schemaName":"HALODB","sxml":""}