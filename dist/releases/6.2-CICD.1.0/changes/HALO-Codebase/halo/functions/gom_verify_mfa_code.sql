-- liquibase formatted sql
-- changeset HALO:1764246101541 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_verify_mfa_code.sql
-- sqlcl_snapshot src/database/halo/functions/gom_verify_mfa_code.sql:null:e4bbe22527829e36b6321fca5a40ce044c987438:create

create or replace function halo.gom_verify_mfa_code (
    p_user_login_id varchar2,
    p_mfa_code      varchar2
) return varchar2 is
------------------------------------------------ 
-- Purpose:            Calls endpoint to verify an MFA code for the specified user
-- Input/Output:        
-- Version:            1.0, 11-09-2020 PSP, Created, HALO 2.3
------------------------------------------------ 
    v_err      varchar2(32000);
    v_response varchar2(32000);
    v_phone    gom_users.user_mobile%type;
begin
    begin
        select
            user_mobile
        into v_phone
        from
            gom_users
        where
                p_user_login_id = user_login_id
            and nvl(deleted, 0) = 0
            and user_mobile is not null;

    exception
        when no_data_found then
            return 'ERROR: We could not find a user with a valid phone number';
    end;

    apex_web_service.g_request_headers(1).name := 'x-api-key';
    apex_web_service.g_request_headers(1).value := gom_decrypt(gom_get_common_profile_value('MFA', 'API Key'));

    v_response := apex_web_service.make_rest_request(
        p_url         => gom_get_common_profile_value(
            parameter => 'MFA',
            key       => 'Verify MFA Code URL',
            flip      => 0
        ),
        p_http_method => 'POST',
        p_body        => '{"mobile":"'
                  || v_phone
                  || '","mfa":"'
                  || p_mfa_code
                  || '"}'
    );

    return v_response;
exception
    when others then
        return 'ERROR: GOM_SEND_MFA_CODE: '
               || sqlerrm
               || '. Details: '
               || v_response;
end;
/

