-- liquibase formatted sql
-- changeset HALO:1764329057596 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_organization_users.sql
-- sqlcl_snapshot src/database/halo/views/view_organization_users.sql:null:f0404b75f01726ee9f34fece45f071f4128fd117:create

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

