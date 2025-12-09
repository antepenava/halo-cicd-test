-- liquibase formatted sql
-- changeset HALO:1764246559403 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\halo_valid_mobile_user.sql
-- sqlcl_snapshot src/database/halo/procedures/halo_valid_mobile_user.sql:null:01f82c9f6e10b105855214e679cbd4c1666c9af3:create

create or replace procedure halo.halo_valid_mobile_user /******************************************************************************************************************
File Name     : HALO_VALID_MOBILE_USER
Purpose       : To import User JSON data to HALO DB using restful function as part of HALO 2.3 Release
Input         : JSON Format data
******************************************************************************************************************/ (
    p_json_text in varchar2,
    p_resp      out varchar2
) as

    v_json_text     varchar2(4000);
    v_user_login_id varchar2(255);
    v_user_pwd      varchar2(255);
    v_resp          varchar2(4000);
    v_count         number;
begin
    v_json_text := p_json_text;
    for case_rec in (
        select
            *
        from
            json_table ( to_clob(v_json_text), '$[*]'
                columns (
                    user_login_id varchar2 path '$.USER_LOGIN_ID',
                    user_s3_key varchar2 path '$.USER_S3_KEY'
                )
            )
    ) loop
        v_user_login_id := case_rec.user_login_id;
        v_user_pwd := case_rec.user_s3_key;
        select
            count(1)
        into v_count
        from
            gom_users
        where
                upper(user_login_id) = upper(v_user_login_id)
            and user_s3_key = v_user_pwd;

    end loop;

    if v_count > 0 then
        select
            json_object(
                'success' value 'TRUE',
                'message' value 'User Authenticated Successfully'
            )
        into v_resp
        from
            dual;

    else
        select
            json_object(
                'success' value 'FALSE',
                'message' value 'User Authentication Failed'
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
        gom_write_log('ERROR:  HALO_VALID_MOBILE_USER: Unexpected error ' || sqlerrm);
end halo_valid_mobile_user;
/

