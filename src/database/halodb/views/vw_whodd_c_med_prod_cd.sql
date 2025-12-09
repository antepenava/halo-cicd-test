create or replace force editionable view halodb.vw_whodd_c_med_prod_cd (
    whodd_c_med_prod_cd_id,
    whodd_c_old_version_id,
    whodd_c_new_version_id,
    med_prod_id,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_c_med_prod_cd_id,
        src.whodd_c_old_version_id,
        src.whodd_c_new_version_id,
        src.med_prod_id,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_c_med_prod_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"0e14f891bdd9fa048c9776ce720990d3621759ba","type":"VIEW","name":"VW_WHODD_C_MED_PROD_CD","schemaName":"HALODB","sxml":""}