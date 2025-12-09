-- liquibase formatted sql
-- changeset HALO:1764329074921 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_subscribed_studies.sql
-- sqlcl_snapshot src/database/halo/views/view_subscribed_studies.sql:null:fa85a86c89adbc7db6ca361f24039f954be63132:create

create or replace force editionable view halo.view_subscribed_studies (
    study,
    study_id
) as
    with orgentity as (
        select
            master_id master_orgentity_id,
            revision
        from
            gom_process_master
        where
                current_revision = 1
            and master_id = (
                select
                    master_orgentity_id
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = v('P119_MASTER_ID')
            )
    )
    select
        study,
        study_id
    from
        view_studies
        left join orgentity on 1 = 1
    where
        ( orgentity.master_orgentity_id is null
          and ( exists (
            select
                1
            from
                view_user_organization_access_list_studies
            where
                    user_login_id = v('APP_USER')
                and study_id is null
        )
                and exists (
            select
                1
            from
                gom_process_master gm
            where
                    gm.master_id = view_studies.study_id
                and gm.current_revision = 1
                and ( gm.master_orgentity_id in (
                    select
                        orgentity_id
                    from
                        view_user_organization_access_list
                    where
                        user_login_id = v('APP_USER')
                )
                      or gm.master_orgentity_id is null )
        )
                or ( view_studies.study_id in (
            select
                study_id
            from
                view_user_organization_access_list_studies
            where
                user_login_id = v('APP_USER')
        ) ) ) )
        or ( orgentity.master_orgentity_id is not null
             and ( (
                select
                    count(1)
                from
                    gom_orgentity_x_study x
                where
                        x.oxs_orgentityid = orgentity.master_orgentity_id
                    and x.org_revision = orgentity.revision
            ) = 0
                   and exists (
            select
                1
            from
                gom_process_master gm
            where
                    gm.master_id = view_studies.study_id
                and gm.current_revision = 1
                and ( gm.master_orgentity_id in (
                    select
                        oxo_orgentity_linked_id
                    from
                        gom_orgentity_x_orgentity
                    where
                            oxo_orgentity_id = orgentity.master_orgentity_id
                        and oxo_orgentity_revision = orgentity.revision
                )
                      or gm.master_orgentity_id is null )
        )
                   or view_studies.study_id in (
            select
                x.oxs_studyid
            from
                gom_orgentity_x_study x
            where
                    x.oxs_orgentityid = orgentity.master_orgentity_id
                and x.org_revision = orgentity.revision
        ) ) )
    order by
        upper(study) asc;

