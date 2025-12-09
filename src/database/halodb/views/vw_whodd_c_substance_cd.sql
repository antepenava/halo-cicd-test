create or replace force editionable view halodb.vw_whodd_c_substance_cd (
    whodd_c_substance_cd_id,
    whodd_c_old_version_id,
    whodd_c_new_version_id,
    substance_id,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_c_substance_cd_id,
        src.whodd_c_old_version_id,
        src.whodd_c_new_version_id,
        src.substance_id,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_c_substance_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"444593dd0dce0f4c38ee0ff6f4d27ef47afdf119","type":"VIEW","name":"VW_WHODD_C_SUBSTANCE_CD","schemaName":"HALODB","sxml":""}