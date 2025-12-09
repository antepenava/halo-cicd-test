-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329969301 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_users.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_users.sql:null:5f9ce2e6e3afe1d0e4ce5266e9a24396049ffb47:create

create or replace force editionable view interface_datamart.vw_gom_users (
    gom_users_id,
    user_login_id,
    user_region_id,
    user_territory_id,
    user_s3_id,
    user_manager_id,
    user_fullname,
    user_createtime,
    user_lastchanged,
    user_lastloggedin,
    user_locked,
    email_notification,
    user_s3_key,
    user_s3_username,
    user_orgentity,
    user_email,
    user_phone,
    user_fax,
    user_mobile,
    user_comment,
    user_type,
    workflow_notes,
    deleted,
    deleted_decode,
    enforce_tls,
    user_allowassign,
    user_level,
    user_level_decode,
    user_max_assign,
    default_lang,
    default_country,
    last_modified_date,
    source_rowid
) as
    select
        src.user_id                                         as gom_users_id,
        src.user_login_id,
        src.user_region_id,
        src.user_territory_id,
        src.user_s3_id,
        src.user_manager_id,
        src.user_fullname,
        src.user_createtime,
        src.user_lastchanged,
        src.user_lastloggedin,
        src.user_locked,
        src.email_notification,
        src.user_s3_key,
        src.user_s3_username,
        src.user_orgentity,
        src.user_email,
        src.user_phone,
        src.user_fax,
        src.user_mobile,
        src.user_comment,
        src.user_type,
        src.workflow_notes,
        src.deleted,
        decode(deleted, 1, 'Yes', 'No')                     as deleted_decode,
        src.enforce_tls,
        src.user_allowassign,
        src.user_level,
        (
            select
                lk_ul.lv_charval1
            from
                halodb.vw_gom_lv lk_ul
            where
                    lk_ul.lv_refid = 105
                and lk_ul.lv_numval1 = src.user_level
        )                                                   as user_level_decode,
        src.user_max_assign,
        src.default_lang,
        src.default_country,
        coalesce(src.user_lastchanged, src.user_createtime) last_modified_date,
        src.rowid                                           as source_rowid
    from
        halodb.vw_gom_users src;

