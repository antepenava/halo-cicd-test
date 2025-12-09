-- liquibase formatted sql
-- changeset HALO:1764329055054 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_users.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_users.sql:null:ca57dd32b6edeea22eb9f01b839a425ac1ec47ed:create

create or replace force editionable view halo.view_gom_users (
    user_id,
    user_login_id,
    user_fullname,
    user_region_id,
    region,
    user_territory_id,
    territory,
    user_createtime,
    user_lastchanged,
    user_lastloggedin,
    email_notification,
    user_s3_id,
    user_s3_key,
    user_s3_username,
    user_orgentity,
    orgentity,
    user_email,
    user_phone,
    user_fax,
    user_mobile,
    user_comment,
    user_type_id,
    user_type,
    user_locked,
    user_max_assign,
    deleted
) as
    select
        gu.user_id,
        gu.user_login_id,
        gu.user_fullname,
        gu.user_region_id,
        reg.region,
        gu.user_territory_id,
        terr.territory,
        gu.user_createtime,
        gu.user_lastchanged,
        gu.user_lastloggedin,
        gu.email_notification,
        gu.user_s3_id,
        gu.user_s3_key,
        gu.user_s3_username,
        nvl(gue.user_orgentity_id, gu.user_orgentity) user_orgentity,
        org.master_title,
        gu.user_email,
        gu.user_phone,
        gu.user_fax,
        gu.user_mobile,
        gu.user_comment,
        gu.user_type                                  user_type_id,
        decode(gu.user_type, 1, 'Normal user account', 2, 'Distribution group',
               3, 'Light user', null)                 user_type,
        decode(gu.user_locked, 1, 'Yes', 'No')        user_locked,
        gu.user_max_assign,
        gu.deleted
    from
        gom_users          gu
        left join view_territories   terr on terr.territory_id = gu.user_territory_id
        left join gom_user_entities  gue on gue.user_id = gu.user_id
        left join gom_process_master org on org.master_id = nvl(gue.user_orgentity_id, gu.user_orgentity)
                                            and nvl(org.master_deactivated, 0) = 0
                                            and org.current_revision = 1
        left join view_regions       reg on reg.region_id = gu.user_region_id;

