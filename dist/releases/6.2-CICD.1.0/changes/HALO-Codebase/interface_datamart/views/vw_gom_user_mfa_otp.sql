-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329968770 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_user_mfa_otp.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_user_mfa_otp.sql:null:d31622ddb8d112e1e7c4f21096354e96e87e47cb:create

create or replace force editionable view interface_datamart.vw_gom_user_mfa_otp (
    user_login_id,
    otp,
    otp_expired,
    otp_generated,
    otp_used,
    source_rowid
) as
    select
        src.user_login_id,
        src.otp,
        src.otp_expired,
        src.otp_generated,
        src.otp_used,
        src.rowid as source_rowid
    from
        halodb.vw_gom_user_mfa_otp src;

