-- liquibase formatted sql
-- changeset HALO:1764243456810 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_create_onedrive_folder.sql
-- sqlcl_snapshot src/database/halo/functions/gom_create_onedrive_folder.sql:null:ef5177bfe893dd58d71f3867cd04b919313c61dd:create

create or replace function halo.gom_create_onedrive_folder (
    p_folder varchar2
) return clob is 
------------------------------------------------ 
-- Purpose:            Calls the MICROSOFT ONEDRIVE and to create a new folder. The user must be signed in using the Azure authentication for the integration to work 
-- Input/Output:        
-- Version:            1.0, 23-JUL-2020 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 

    v_response   clob;
    v_err        varchar2(32000);
    v_json       clob;
    v_rootfolder varchar2(1000) := gom_get_common_profile_value(
        parameter => 'Onedrive integration',
        key       => 'Root folder'
    );
    v_rootdrive  varchar2(1000) := gom_get_common_profile_value(
        parameter => 'Onedrive integration',
        key       => 'Drive ID'
    );
    v_url        varchar2(1000);
begin
    if v_rootfolder is null
       or v_rootdrive is null then
        return 'ERROR: GOM_CREATE_ONEDRIVE_FOLDER: Please make sure that the Onedrive integration system configuration parameters are setup correctly (Root folder and Drive ID)'
        ;
    else
        v_json := '{"name": "'
                  || p_folder
                  || '", "folder": { }, "@microsoft.graph.conflictBehavior": "replace"}';
        apex_web_service.g_request_headers.delete();
        apex_web_service.g_request_headers(1).name := 'Content-Type';
        apex_web_service.g_request_headers(1).value := 'application/json';
        apex_web_service.g_request_headers(1).name := 'Authorization';
        apex_web_service.g_request_headers(1).value := 'Bearer ' || get_azure_tok;
        v_response := apex_web_service.make_rest_request(
            p_url         => gom_get_common_profile_value('Onedrive Integration', 'Graph endpoint')
                     || '/v1.0/drives/'
                     || v_rootdrive
                     || '/root:/'
                     || v_rootfolder
                     || ':/children',
            p_http_method => 'POST',
            p_body        => v_json
        );

        if v_response is not null then
            select
                jt.url
            into v_url
            from
                (
                    json_table ( v_response format json, '$'
                        columns (
                            url varchar2 ( 4000 ) path '$."webUrl"' default '' on error
                        )
                    )
                as jt );

            if v_url is not null then
                return v_url;
            else
                return v_response;
            end if;
        else
            return 'ERROR: GOM_CREATE_ONEDRIVE_FOLDER: Unable to get onedrive details for the current user. Make sure that you are signed in with a valid Azure account.' || v_response
            ;
        end if;

    end if;
exception
    when others then
        if sqlcode = '-29273' then
            return 'ERROR: GOM_CREATE_ONEDRIVE_FOLDER: We hit an error when trying to connect to your onedrive account. Make sure that you are logged in using a valid Azure account (HALO SSO login). If you are using a valid account, try to log out and in again to synchronize the access to Onedrive.'
            ;
        else
            select
                utl_http.get_detailed_sqlerrm
            into v_err
            from
                dual;

            return 'ERROR: GOM_CREATE_ONEDRIVE_FOLDER: '
                   || sqlerrm
                   || '. Details: '
                   || v_err
                   || sqlcode;
        end if;
end;
/

