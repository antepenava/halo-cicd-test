-- liquibase formatted sql
-- changeset HALO:1764324980039 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_upload_onedrive_object_blob.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_upload_onedrive_object_blob.sql:null:a9021e822d503396a625e4b9e5a51a3c8f4f8fbb:create

create or replace procedure halo.gom_upload_onedrive_object_blob (
    p_blob     in blob,
    p_folder   in varchar2,
    p_filename in varchar2,
    p_err      out varchar2
) is 
------------------------------------------------ 
-- Purpose:            Calls the MICROSOFT ONEDRIVE webservice to upload a blob object. The user must be signed in using the Azure authentication for the integration to work 
-- Input/Output:        
-- Version:            1.0, 23-JUL-2020 
-- Changes:            1.0, Created (PSP) 
--                     2.0, ´22-08-2021, PSP. Updated to refresh Azure token - JIRA HAL-72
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
    v_weburl     varchar2(4000);
    v_size       number;
    v_id         varchar2(1000);
begin
    if v_rootfolder is null
       or v_rootdrive is null then
        gom_write_log('ERROR: GOM_UPLOAD_ONEDRIVE_OBJECT_BLOB: Please make sure that the Onedrive integration system configuration parameters are setup correctly (Root folder and Drive ID)'
        );
    else
        gom_azure_login(
            p_client        => gom_decrypt(gom_get_common_profile_value('Onedrive Integration', 'Client ID')),
            p_secret        => gom_decrypt(gom_get_common_profile_value('Onedrive Integration', 'Secret')),
            p_user_login_id => v('APP_USER')
        );

        apex_web_service.g_request_headers.delete();
        apex_web_service.g_request_headers(1).name := 'Authorization';
        apex_web_service.g_request_headers(1).value := 'Bearer ' || get_azure_tok;
 
     /* Set Content Type */
        apex_web_service.g_request_headers(2).name := 'Content-Type';
    /* Set Webservice Response Output */
        apex_web_service.g_request_headers(2).value := 'application/octet-stream';
        v_response := apex_web_service.make_rest_request(
            p_url         => gom_get_common_profile_value('Onedrive Integration', 'Graph endpoint')
                     || '/v1.0/drives/'
                     || v_rootdrive
                     || '/items/root:/'
                     || v_rootfolder
                     || '/'
                     || p_folder
                     || '/'
                     || onedrive_url_encode(p_filename)
                     || ':/content',
            p_body_blob   => p_blob,
            p_http_method => 'PUT'
        );

        if v_response is not null then
            select
                jt.weburl,
                jt.fsize,
                jt.id
            into
                v_weburl,
                v_size,
                v_id
            from
                (
                    json_table ( v_response format json, '$'
                        columns (
                            weburl varchar2 ( 4000 ) path '$."webUrl"' default '' on error,
                            fsize number path '$."size"' default 0 on error,
                            id varchar2 ( 1000 ) path '$."id"' default '' on error
                        )
                    )
                as jt );

            if length(v_weburl) > 0 then
                p_err := v_weburl;
            else
                p_err := 'We could not upload to the working folder: ' || v_response;
            end if;

            gom_write_log('GOM_UPLOAD_ONEDRIVE_OBJECT_BLOB: ' || v_response);
        else
            p_err := 'ERROR: GOM_GET_ONEDRIVE_OBJECT - Unable to generate download URL';
        end if;

    end if;
exception
    when others then
        if sqlcode = '-29273' then
            p_err := 'ERROR: GOM_UPLOAD_ONEDRIVE_OBJECT_BLOB: We could not upload to the working folder. Make sure that you are logged in using a valid Azure account (HALO SSO login). If you are using a valid account, try to log out and in again to synchronize the access to Onedrive.'
            ;
        else
            select
                utl_http.get_detailed_sqlerrm
            into v_err
            from
                dual;

            p_err := 'ERROR: GOM_UPLOAD_ONEDRIVE_OBJECT_BLOB: We could not upload to the working folder. '
                     || sqlerrm
                     || '. Details: '
                     || v_err
                     || sqlcode
                     || v_response;

        end if;
end;
/

