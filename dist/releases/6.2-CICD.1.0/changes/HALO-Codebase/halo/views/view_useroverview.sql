-- liquibase formatted sql
-- changeset HALO:1764329076079 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_useroverview.sql
-- sqlcl_snapshot src/database/halo/views/view_useroverview.sql:null:ebfb4aeb8caeb0805506bac33fc8e45357d76d89:create

create or replace force editionable view halo.view_useroverview (
    user_id,
    orgentities_name,
    usergroup_name,
    user_fullname,
    orgentities_address,
    orgentities_postal,
    orgentities_city,
    country,
    user_login_id,
    orgentities_id,
    readonly,
    user_locked,
    user_type,
    user_email,
    user_phone,
    user_fax,
    user_mobile,
    email_notification
) as
    select
        gu.user_id,   
  --go.MASTER_TITLE orgentities_name,   
        (
            select
                master_title
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = go.orgentities_id
        )                                          orgentities_name,
        gug.usergroup_name,
        gu.user_fullname,
        go.orgentities_address,
        go.orgentities_postal,
        go.orgentities_city,
        territories.lv_charval1                    country,
        gu.user_login_id,
        go.orgentities_id,
        guig.users_in_groups_readonly              readonly,
        gu.user_locked,
        gu.user_type,
        user_email,
        user_phone,
        user_fax,
        user_mobile,
        decode(email_notification, 1, 'Yes', 'No') email_notification
    from
        gom_users           gu
        left join gom_user_entities   gue on gue.user_id = gu.user_id
        left join gom_orgentities     go on go.orgentities_id = nvl(gue.user_orgentity_id, gu.user_orgentity)
                                        and current_revision = 1
        left join (
            select
                lv_charval1,
                lv_numval1
            from
                gom_lv
            where
                lv_refid = 1
        )                   territories on territories.lv_numval1 = gu.user_territory_id
        left join gom_users_in_groups guig
        left join gom_usergroups      gug on gug.usergroup_id = guig.users_in_groups_usergroup_id on guig.users_in_groups_user_id = gu.user_login_id
    where
        nvl(deleted, 0) = 0;

