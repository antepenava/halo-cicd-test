create or replace force editionable view halodb.vw_whodd_c_link_korea_cas (
    whodd_c_link_korea_cas_id,
    whodd_c_link_korea_version_id,
    cas_num,
    kr_substance_code,
    last_modified_date
) as
    select
        src.whodd_c_link_korea_cas_id,
        src.whodd_c_link_korea_version_id,
        src.cas_num,
        src.kr_substance_code,
        src.last_modified_date
    from
        halodb.whodd_c_link_korea_cas src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"d72b895ea22341c19b6e111521fd539eceaacee1","type":"VIEW","name":"VW_WHODD_C_LINK_KOREA_CAS","schemaName":"HALODB","sxml":""}