-- liquibase formatted sql
-- changeset HALO:1764246559111 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\halo_frgt_pwd_mobile_user.sql
-- sqlcl_snapshot src/database/halo/procedures/halo_frgt_pwd_mobile_user.sql:null:eba09af8b349bdd721cde15a3215373d8497e0a9:create

create or replace procedure halo.halo_frgt_pwd_mobile_user /******************************************************************************************************************
File Name     : HALO_FRGT_PWD_MOBILE_USER
Purpose       : To import User JSON data to HALO DB using restful function as part of HALO 2.3 Release
Input         : JSON Format data
******************************************************************************************************************/ (
    p_json_text in varchar2,
    p_resp      out varchar2
) as

    v_json_text  varchar2(4000);
    v_user_email varchar2(255);
    v_otp        number;
    v_resp       varchar2(4000);
begin
    v_json_text := p_json_text;
    for case_rec in (
        select
            *
        from
            json_table ( to_clob(v_json_text), '$[*]'
                columns (
                    user_login_id varchar2 path '$.USER_LOGIN_ID'
                )
            )
    ) loop
        begin
            select
                user_email
            into v_user_email
            from
                gom_users
            where
                upper(user_login_id) = upper(case_rec.user_login_id);

        exception
            when others then
                v_user_email := null;
        end;

        if v_user_email is not null then
            delete from gom_user_mfa_otp
            where
                upper(user_login_id) = upper(case_rec.user_login_id);

            insert into gom_user_mfa_otp (
                user_login_id,
                otp
            ) values ( case_rec.user_login_id,
                       round(dbms_random.value(100000, 999999)) ) returning otp into v_otp;

        end if;

    end loop;

    if
        v_user_email is not null
        and v_otp is not null
    then
        apex_mail.send(
            p_to        => v_user_email,
            p_from      => gom_get_common_profile_value('Core config', 'Sender email address'),
            p_body      => v_otp,
            p_body_html => v_otp,
            p_subj      => 'OTP :('
                      || v_otp
                      || ')'
        );

        apex_mail.push_queue;
        select
            json_object(
                'success' value 'TRUE',
                'message' value 'OTP Shared on registered Email Address'
            )
        into v_resp
        from
            dual;

    else
        select
            json_object(
                'success' value 'FALSE',
                'message' value 'User has no registered email Address'
            )
        into v_resp
        from
            dual;

    end if;

    p_resp := v_resp;
    commit;
exception
    when others then
        p_resp := sqlerrm;
        gom_write_log('ERROR:  HALO_FRGT_PWD_MOBILE_USER: Unexpected error ' || sqlerrm);
end halo_frgt_pwd_mobile_user;
/

