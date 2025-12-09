-- liquibase formatted sql
-- changeset HALO:1764243469831 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_onedrive_objects.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_onedrive_objects.sql:null:30d39ecd852e8dca28db4619bf16ecc05b892600:create

create or replace function halo.gom_get_onedrive_objects (
    p_folder varchar2
) return clob is 
------------------------------------------------ 
-- Purpose:            Calls the MICROSOFT ONEDRIVE and returns objects (for the specified folder). The user must be signed in using the Azure authentication for the integration to work 
-- Input/Output:        
-- Version:            1.0, 23-JUL-2020 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 

    v_objects    clob;
    v_temp       clob;
    v_err        varchar2(32000);
    v_rootfolder varchar2(1000) := gom_get_common_profile_value(
        parameter => 'Onedrive integration',
        key       => 'Root folder'
    );
    v_rootdrive  varchar2(1000) := gom_get_common_profile_value(
        parameter => 'Onedrive integration',
        key       => 'Drive ID'
    );
begin
    if v_rootfolder is null
       or v_rootdrive is null then
        return 'ERROR: GOM_GET_ONEDRIVE_OBJECTS: Please make sure that the Onedrive integration system configuration parameters are setup correctly (Root folder and Drive ID)'
        ;
    else
        apex_web_service.g_request_headers.delete();
        apex_web_service.g_request_headers(1).name := 'Authorization';
        apex_web_service.g_request_headers(1).value := 'Bearer ' || get_azure_tok;
        v_objects := apex_web_service.make_rest_request(   
             -- Examples - Other, related GRAPH API calls     
             -- Search sites:    p_url                  => 'https://graph.microsoft.com/v1.0/sites?search=Product', 
             -- List drives:     p_url                  => 'https://graph.microsoft.com/v1.0/sites/insife.sharepoint.com,b451eff5-f8c1-4fb4-ba35-9870acd59b87,e5b52b4c-c84f-4c4e-8b95-b434d0aac8d2/drives', 
             -- List children    p_url                  => 'https://graph.microsoft.com/v1.0/drives/' || v_rootdrive ||  '/root:/' || v_rootfolder ||  ':/children',                  
            p_url         => gom_get_common_profile_value('Onedrive Integration', 'Graph endpoint')
                     || '/v1.0/drives/'
                     || v_rootdrive
                     || '/root:/'
                     || v_rootfolder
                     || '/'
                     || p_folder
                     || ':/search(q='''')',
            p_http_method => 'GET'
        );

        if v_objects is not null then
            return v_objects;
        else
            return 'ERROR: GOM_GET_ONEDRIVE_OBJECTS: Unable to get onedrive details for the current user. Make sure that you are signed in with a valid Azure account.'
            ;
        end if;
    end if;
exception
    when others then
        if sqlcode = '-29273' then
            return 'ERROR: GOM_GET_ONEDRIVE_OBJECTS: We hit an error when trying to connect to your onedrive account. Make sure that you are logged in using a valid Azure account (HALO SSO login). If you are using a valid account, try to log out and in again to synchronize the access to Onedrive.'
            ;
        else
            select
                utl_http.get_detailed_sqlerrm
            into v_err
            from
                dual;

            return 'ERROR: GOM_GET_ONEDRIVE_OBJECTS: '
                   || sqlerrm
                   || '. Details: '
                   || v_err
                   || sqlcode;
        end if;
end;
/

