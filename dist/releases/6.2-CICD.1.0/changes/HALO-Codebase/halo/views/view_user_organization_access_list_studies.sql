-- liquibase formatted sql
-- changeset HALO:1764329075895 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_user_organization_access_list_studies.sql
-- sqlcl_snapshot src/database/halo/views/view_user_organization_access_list_studies.sql:null:80b7c6fe66f702b421f6d346375fb48b554f2ead:create

create or replace force editionable view halo.view_user_organization_access_list_studies (
    user_id,
    user_login_id,
    orgentity_id,
    revision,
    study_id
) as
    select
        l.user_id,
        l.user_login_id,
        l.orgentity_id,
        l.revision,
        gxs.oxs_studyid study_id
    from
        (
            select
                gu.user_login_id,
                gu.user_id,
                m.master_id orgentity_id,
                m.revision
            from
                     gom_users gu
                join gom_user_other_organizations oo
                join gom_process_master m on m.master_id = oo.orgentity_id
                                             and m.master_deactivated = 0
                                             and m.current_revision = 1 on oo.user_id = gu.user_id
            where
                    nvl(gu.deleted, 0) = 0
                and nvl(gu.user_locked, 0) = 0
        )                     l
        left join gom_orgentity_x_study gxs on gxs.oxs_orgentityid = l.orgentity_id
                                               and gxs.org_revision = l.revision;

