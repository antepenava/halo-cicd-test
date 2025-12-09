-- liquibase formatted sql
-- changeset HALODB:1764329908178 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_user_mfa_otp.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_user_mfa_otp.sql:null:fb559904f3d27d697ae0c2b77fa08c79470f0b59:create

create or replace force editionable view halodb.vw_gom_user_mfa_otp (
    gom_user_mfa_otp_id,
    user_login_id,
    otp,
    otp_generated,
    otp_used,
    otp_expired,
    entity_id
) as
    select
        src.gom_user_mfa_otp_id,
        src.user_login_id,
        src.otp,
        src.otp_generated,
        src.otp_used,
        src.otp_expired,
        src.entity_id
    from
        halodb.gom_user_mfa_otp src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

