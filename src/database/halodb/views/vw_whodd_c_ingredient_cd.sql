create or replace force editionable view halodb.vw_whodd_c_ingredient_cd (
    whodd_c_ingredient_cd_id,
    whodd_c_old_version_id,
    whodd_c_new_version_id,
    ingredient_id,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_c_ingredient_cd_id,
        src.whodd_c_old_version_id,
        src.whodd_c_new_version_id,
        src.ingredient_id,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_c_ingredient_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"7a69c3a48b19e75f0e60f8b817fc74f06cbe2d74","type":"VIEW","name":"VW_WHODD_C_INGREDIENT_CD","schemaName":"HALODB","sxml":""}