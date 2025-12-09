create or replace force editionable view halodb.vw_gom_users_entity (
    user_login_id,
    entity_id
) as
    select
        user_login_id,
        entity_id
    from
        halodb.gom_users src;


-- sqlcl_snapshot {"hash":"a6726cef5ae07c5455dbb142fd4e4006999bebab","type":"VIEW","name":"VW_GOM_USERS_ENTITY","schemaName":"HALODB","sxml":""}