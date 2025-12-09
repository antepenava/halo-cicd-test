-- liquibase formatted sql
-- changeset HALO:1764246474679 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_delete_onedrive_object.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_delete_onedrive_object.sql:null:9f90fbe51fbaf67870696f4b7f8c7edfff974eb9:create

create or replace procedure halo.gom_delete_onedrive_object (
    p_item_id in varchar2,
    p_err     out varchar2
) is 
------------------------------------------------ 
-- Purpose:            Calls the MICROSOFT ONEDRIVE webservice to delete a onedrive object (file). The user must be signed in using the Azure authentication for the integration to work 
-- Input/Output:        
-- Version:            1.0, 23-JUL-2020 
-- Changes:            1.0, Created (PSP) 
--                     2.0, PSP, Added call to login procedure to make sure Azure token is refreshed. JIRA HALO-72
------------------------------------------------ 

    v_rootfolder varchar2(1000) := gom_get_common_profile_value(
        parameter => 'Onedrive integration',
        key       => 'Root folder'
    );
    v_rootdrive  varchar2(1000) := gom_get_common_profile_value(
        parameter => 'Onedrive integration',
        key       => 'Drive ID'
    );
    v_response   clob;
    v_err        clob;
begin
    gom_azure_login(
        p_client        => gom_decrypt(gom_get_common_profile_value('Onedrive Integration', 'Client ID')),
        p_secret        => gom_decrypt(gom_get_common_profile_value('Onedrive Integration', 'Secret')),
        p_user_login_id => v('APP_USER')
    );

    if v_rootfolder is null
       or v_rootdrive is null then
        p_err := 'ERROR: GOM_DELETE_ONEDRIVE_OBJECT: Please make sure that the Onedrive integration system configuration parameters are setup correctly (Root folder and Drive ID)'
        ;
    else
        apex_web_service.g_request_headers.delete();
        apex_web_service.g_request_headers(1).name := 'Authorization';
        apex_web_service.g_request_headers(1).value := 'Bearer ' || get_azure_tok;
        v_response := apex_web_service.make_rest_request(
            p_url         => gom_get_common_profile_value('Onedrive Integration', 'Graph endpoint')
                     || '/v1.0/drives/'
                     || v_rootdrive
                     || '/items/'
                     || p_item_id,
            p_http_method => 'DELETE'
        );

        p_err := v_response;
    end if;

exception
    when others then
        if sqlcode = '-29273' then
            p_err := 'ERROR: GOM_DELETE_ONEDRIVE_OBJECT: We hit an error when trying to connect to your onedrive account. Make sure that you are logged in using a valid Azure account (HALO SSO login). If you are using a valid account, try to log out and in again to synchronize the access to Onedrive.'
            ;
        else
            select
                utl_http.get_detailed_sqlerrm
            into v_err
            from
                dual;

            p_err := 'ERROR: GOM_DELETE_ONEDRIVE_OBJECT: '
                     || sqlerrm
                     || '. Details: '
                     || v_err
                     || sqlcode;
        end if;
end;
/

