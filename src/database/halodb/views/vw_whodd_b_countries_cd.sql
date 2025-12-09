create or replace force editionable view halodb.vw_whodd_b_countries_cd (
    whodd_b_countries_cd_id,
    whodd_b_old_version_id,
    whodd_b_new_version_id,
    country_code,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_b_countries_cd_id,
        src.whodd_b_old_version_id,
        src.whodd_b_new_version_id,
        src.country_code,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_b_countries_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"9880bdfb61b79b4dd9e00448708bbe15249543a7","type":"VIEW","name":"VW_WHODD_B_COUNTRIES_CD","schemaName":"HALODB","sxml":""}