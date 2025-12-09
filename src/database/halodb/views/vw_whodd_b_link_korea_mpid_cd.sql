create or replace force editionable view halodb.vw_whodd_b_link_korea_mpid_cd (
    whodd_b_link_korea_mpid_cd_id,
    whodd_b_link_korea_old_version_id,
    whodd_b_link_korea_new_version_id,
    drug_record_number,
    seq_num1,
    seq_num2,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_b_link_korea_mpid_cd_id,
        src.whodd_b_link_korea_old_version_id,
        src.whodd_b_link_korea_new_version_id,
        src.drug_record_number,
        src.seq_num1,
        src.seq_num2,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_b_link_korea_mpid_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"1e8ec105a555679caa2ef7f6d351d39b95415341","type":"VIEW","name":"VW_WHODD_B_LINK_KOREA_MPID_CD","schemaName":"HALODB","sxml":""}