create or replace force editionable view halodb.vw_gom_user_other_organizations (
    id,
    user_id,
    orgentity_id,
    readonly_ind,
    last_modified_date,
    entity_id
) as
    select
        id,
        user_id,
        orgentity_id,
        readonly_ind,
        last_modified_date,
        src.entity_id
    from
        halodb.gom_user_other_organizations src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"b28a6b657684e4154ea8596fbf8ba9ed409d4767","type":"VIEW","name":"VW_GOM_USER_OTHER_ORGANIZATIONS","schemaName":"HALODB","sxml":""}