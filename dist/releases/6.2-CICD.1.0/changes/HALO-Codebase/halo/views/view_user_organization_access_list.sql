-- liquibase formatted sql
-- changeset HALO:1764329075761 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_user_organization_access_list.sql
-- sqlcl_snapshot src/database/halo/views/view_user_organization_access_list.sql:null:b7b69e7ff9503394a4e1e4a7bffa27bb51577aa0:create

create or replace force editionable view halo.view_user_organization_access_list (
    user_id,
    user_login_id,
    orgentity_id,
    user_fullname,
    revision
) as
    select
        gu.user_id,
        gu.user_login_id,
        m.master_id orgentity_id,
        gu.user_fullname,
        m.revision
    from
             gom_users gu
        join gom_user_other_organizations oo
        join gom_process_master orgs
        join gom_orgentity_x_orgentity child_orgs
        join gom_process_master m on m.master_id = child_orgs.oxo_orgentity_linked_id
                                     and nvl(m.master_deactivated, 0) = 0
                                     and m.current_revision = 1 on child_orgs.oxo_orgentity_id = orgs.master_id
                                                                   and child_orgs.oxo_orgentity_revision = orgs.revision on orgs.master_id = oo.orgentity_id
                                                                                                                            and orgs.master_deactivated = 0
                                                                                                                            and orgs.current_revision = 1
                                                                                                                            on oo.user_id = gu.user_id
    where
            nvl(gu.deleted, 0) = 0
        and nvl(gu.user_locked, 0) = 0;

