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


-- sqlcl_snapshot {"hash":"d31622ddb8d112e1e7c4f21096354e96e87e47cb","type":"VIEW","name":"VW_GOM_USER_MFA_OTP","schemaName":"INTERFACE_DATAMART","sxml":""}