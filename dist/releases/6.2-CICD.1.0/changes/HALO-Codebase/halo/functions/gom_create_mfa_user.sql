-- liquibase formatted sql
-- changeset HALO:1764243456639 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_create_mfa_user.sql
-- sqlcl_snapshot src/database/halo/functions/gom_create_mfa_user.sql:null:e2c87d31d00b7c6f1ead49fa5b452a0b7f397ca6:create

create or replace function halo.gom_create_mfa_user (
    p_user_login_id_add varchar2
) return varchar2 is
------------------------------------------------ 
-- Purpose:            Calls endpoint to add a user to the MFA setup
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
                p_user_login_id_add = user_login_id
            and nvl(deleted, 0) = 0
            and user_mobile is not null;

    exception
        when no_data_found then
            return 'ERROR: We could not find a user with a valid phone number';
    end;

    apex_web_service.g_request_headers.delete();
    v_response := apex_web_service.make_rest_request(
        p_url         => gom_get_common_profile_value(
            parameter => 'MFA',
            key       => 'Add User',
            flip      => 0
        ),
        p_http_method => 'POST',
        p_body        => '{"mobile":"'
                  || v_phone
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

