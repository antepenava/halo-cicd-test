-- liquibase formatted sql
-- changeset HALODB:1764329908773 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_users.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_users.sql:null:6e2339928ff24a64d93a13b19a726a901df2f991:create

create or replace force editionable view halodb.vw_gom_users (
    user_id,
    user_login_id,
    user_fullname,
    user_region_id,
    user_territory_id,
    user_createtime,
    user_lastchanged,
    user_lastloggedin,
    user_locked,
    email_notification,
    user_s3_id,
    user_s3_key,
    user_s3_username,
    user_orgentity,
    user_email,
    user_phone,
    user_fax,
    user_mobile,
    user_comment,
    user_type,
    user_manager_id,
    workflow_notes,
    deleted,
    enforce_tls,
    user_allowassign,
    user_level,
    user_max_assign,
    default_lang,
    default_country,
    last_modified_date,
    entity_id
) as
    select
        src.user_id,
        src.user_login_id,
        src.user_fullname,
        src.user_region_id,
        src.user_territory_id,
        src.user_createtime,
        src.user_lastchanged,
        src.user_lastloggedin,
        src.user_locked,
        src.email_notification,
        src.user_s3_id,
        src.user_s3_key,
        src.user_s3_username,
        src.user_orgentity,
        src.user_email,
        src.user_phone,
        src.user_fax,
        src.user_mobile,
        src.user_comment,
        src.user_type,
        src.user_manager_id,
        src.workflow_notes,
        src.deleted,
        src.enforce_tls,
        src.user_allowassign,
        src.user_level,
        src.user_max_assign,
        src.default_lang,
        src.default_country,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_users src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
        or exists (
            select
                1
            from
                gom_user_entities gue
            where
                    gue.user_id = src.user_id
                and gue.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
                and gue.nullified_date is null
        );

