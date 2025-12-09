-- liquibase formatted sql
-- changeset HALO:1764329075964 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_user_organization_access_list_terr.sql
-- sqlcl_snapshot src/database/halo/views/view_user_organization_access_list_terr.sql:null:576923f721e80c7d59cc85249f1f24094b5f46c5:create

create or replace force editionable view halo.view_user_organization_access_list_terr (
    user_id,
    user_login_id,
    orgentity_id,
    revision,
    territory_id
) as
    select
        l.user_id,
        l.user_login_id,
        l.orgentity_id,
        l.revision,
        gxt.gxt_territory_id territory_id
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
        )                              l
        left join gom_process_master_x_territory gxt on gxt.gxt_master_id = l.orgentity_id
                                                        and gxt.gxt_revision = l.revision;

