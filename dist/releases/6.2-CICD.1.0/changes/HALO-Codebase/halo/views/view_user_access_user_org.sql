-- liquibase formatted sql
-- changeset HALO:1764329075598 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_user_access_user_org.sql
-- sqlcl_snapshot src/database/halo/views/view_user_access_user_org.sql:null:2423916f63d3f09f7dc237e107620d772718611a:create

create or replace force editionable view halo.view_user_access_user_org (
    user_id,
    user_login_id,
    user_fullname,
    orgentity_id
) as
    select distinct
        gu.user_id,
        gu.user_login_id,
        gu.user_fullname,
        mv_organization_access.child_orgentity_id orgentity_id
    from
        mv_organization_access,
        gom_users                    gu,
        gom_user_other_organizations oo
    where
            mv_organization_access.parent_orgentity_id = oo.orgentity_id
        and oo.user_id = gu.user_id
        and nvl(gu.deleted, 0) = 0
        and nvl(gu.user_locked, 0) = 0
--and MV_ORGANIZATION_ACCESS.CHILD_ORGENTITY_ID in (select orgentity_id from GOM_USER_OTHER_ORGANIZATIONS)
        ;

