create or replace force editionable view halodb.vw_whodd_b_atc_text_cd (
    whodd_b_atc_text_cd_id,
    whodd_b_old_version_id,
    whodd_b_new_version_id,
    atc_code,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_b_atc_text_cd_id,
        src.whodd_b_old_version_id,
        src.whodd_b_new_version_id,
        src.atc_code,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_b_atc_text_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"bb7c23627a8fcfc0e5ef9edeb89a0eacd49ed58b","type":"VIEW","name":"VW_WHODD_B_ATC_TEXT_CD","schemaName":"HALODB","sxml":""}