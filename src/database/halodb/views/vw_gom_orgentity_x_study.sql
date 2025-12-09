create or replace force editionable view halodb.vw_gom_orgentity_x_study (
    oxs_id,
    oxs_orgentityid,
    oxs_studyid,
    org_revision,
    last_modified_date,
    entity_id
) as
    select
        src.oxs_id,
        src.oxs_orgentityid,
        src.oxs_studyid,
        src.org_revision,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_orgentity_x_study src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"9d36369eefecc407109e110de2d45c596f70e80c","type":"VIEW","name":"VW_GOM_ORGENTITY_X_STUDY","schemaName":"HALODB","sxml":""}