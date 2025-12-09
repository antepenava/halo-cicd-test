create or replace force editionable view halo.view_organization_users (
    user_id,
    user_fullname,
    user_login_id,
    roles,
    country,
    master_id,
    orgentities_name
) as
    select
        user_id,
        user_fullname,
        user_login_id,
        listagg(usergroup_name, ', ') within group(
        order by
            1
        ) roles,
        country,
        orgentities_id,
        orgentities_name
    from
        view_useroverview
    group by
        user_id,
        user_fullname,
        user_login_id,
        country,
        orgentities_id,
        orgentities_name;


-- sqlcl_snapshot {"hash":"f0404b75f01726ee9f34fece45f071f4128fd117","type":"VIEW","name":"VIEW_ORGANIZATION_USERS","schemaName":"HALO","sxml":""}