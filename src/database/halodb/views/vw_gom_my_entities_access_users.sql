create or replace force editionable view halodb.vw_gom_my_entities_access_users (
    entity_id,
    entity_name,
    user_id,
    user_login_id
) as
    select
        ghe.entity_id,
        ghe.entity_name,
        gu.user_id,
        gu.user_login_id
    from
        halodb.gom_user_entities gue,
        halodb.gom_halo_entities ghe,
        halodb.gom_users         gu
    where
            gue.entity_id = ghe.entity_id
        and gue.nullified_date is null
        and gue.entity_id = gu.entity_id
        and gue.user_id = (
            select
                user_id
            from
                gom_users
            where
                user_login_id = sys_context('APEX$SESSION', 'APP_USER')
        )
        and exists (
            select
                1
            from
                gom_user_other_organizations oo,
                mv_organization_access       mv
            where
                    oo.user_id = gue.user_id
                and oo.orgentity_id = mv.parent_orgentity_id
                and gu.user_orgentity = mv.child_orgentity_id
        )
        and gu.deleted = 0
        and gu.user_type = 1;


-- sqlcl_snapshot {"hash":"9400f2b6ce84256f85526f01371b514be2e6a010","type":"VIEW","name":"VW_GOM_MY_ENTITIES_ACCESS_USERS","schemaName":"HALODB","sxml":""}