-- liquibase formatted sql
-- changeset HALO:1764246559314 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\halo_reset_pwd_mobile_user.sql
-- sqlcl_snapshot src/database/halo/procedures/halo_reset_pwd_mobile_user.sql:null:482e4174ae184c35df5dcd519f9484259993f3ba:create

create or replace procedure halo.halo_reset_pwd_mobile_user /******************************************************************************************************************
File Name     : HALO_RESET_PWD_MOBILE_USER
Purpose       : To import User JSON data to HALO DB using restful function as part of HALO 2.3 Release
Input         : JSON Format data
******************************************************************************************************************/ (
    p_json_text in varchar2,
    p_resp      out varchar2
) as

    v_user_login_id varchar2(255);
    v_otp           number;
    v_resp          varchar2(4000);
    is_valid_otp    number;
    v_user_s3_key   varchar2(255);
    v_json_text     varchar2(4000);
begin
    v_json_text := p_json_text;
    for case_rec in (
        select
            *
        from
            json_table ( to_clob(v_json_text), '$[*]'
                columns (
                    user_login_id varchar2 path '$.USER_LOGIN_ID',
                    user_s3_key varchar2 path '$.USER_S3_KEY',
                    otp number path '$.OTP'
                )
            )
    ) loop
        v_user_login_id := case_rec.user_login_id;
        v_user_s3_key := case_rec.user_s3_key;
        v_otp := case_rec.otp;
    end loop;

    select
        count(1)
    into is_valid_otp
    from
        gom_user_mfa_otp
    where
            upper(user_login_id) = upper(v_user_login_id)
        and otp = v_otp
        and systimestamp < otp_generated + interval '30' minute
        and otp_used = 0
        and otp_expired = 0;

    if is_valid_otp > 0 then
        update gom_users
        set
            user_s3_key = v_user_s3_key
        where
            upper(user_login_id) = upper(v_user_login_id);

        select
            json_object(
                'success' value 'TRUE',
                'message' value 'Password Updated Successfully'
            )
        into v_resp
        from
            dual;

    else
        select
            json_object(
                'success' value 'FALSE',
                'message' value 'User Authentication Failed, Generate OTP again'
            )
        into v_resp
        from
            dual;

    end if;

    delete from gom_user_mfa_otp
    where
        upper(user_login_id) = upper(v_user_login_id);

    p_resp := v_resp;
    commit;
exception
    when others then
        gom_write_log('ERROR: HALO_RESET_PWD_MOBILE_USER: Unexpected error ' || sqlerrm);
end halo_reset_pwd_mobile_user;
/

