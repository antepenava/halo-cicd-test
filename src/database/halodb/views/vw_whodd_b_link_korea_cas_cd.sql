create or replace force editionable view halodb.vw_whodd_b_link_korea_cas_cd (
    whodd_b_link_korea_cas_cd_id,
    whodd_b_link_korea_old_version_id,
    whodd_b_link_korea_new_version_id,
    cas_num,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_b_link_korea_cas_cd_id,
        src.whodd_b_link_korea_old_version_id,
        src.whodd_b_link_korea_new_version_id,
        src.cas_num,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_b_link_korea_cas_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"4e7bf9ec66e9b0be89c7f295db33c197974f294f","type":"VIEW","name":"VW_WHODD_B_LINK_KOREA_CAS_CD","schemaName":"HALODB","sxml":""}