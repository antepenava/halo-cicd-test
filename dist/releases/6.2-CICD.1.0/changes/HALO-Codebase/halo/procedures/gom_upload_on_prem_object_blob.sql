-- liquibase formatted sql
-- changeset HALO:1764324979959 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_upload_on_prem_object_blob.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_upload_on_prem_object_blob.sql:null:fb3b226282e49efa83988fa16bc4f40d52033679:create

create or replace procedure halo.gom_upload_on_prem_object_blob (
    p_blobfile in blob,
    p_filename in varchar2,
    p_folder   in varchar2
) is 
------------------------------------------------ 
-- Purpose:           This procedure uploads files to on premise file storage - taks a BLOB and target folder as input    
-- Changes:            1.0 2023-03-17, Created (PSP) 2023-03-07, PSP, Added support for on prem. attachments  https://insife.atlassian.net/browse/HLP-4110
------------------------------------------------  

    l_onpremurl    varchar2(4000 char) := gom_get_common_profile_value('On premise attachments', 'URL');
    l_onpremapikey varchar2(4000 char) := gom_decrypt(gom_get_common_profile_value('On premise attachments', 'API Key'));
    l_response     clob;
    l_api_wallet   varchar2(1000) := gom_get_common_profile_value('Oracle Wallet', 'Path');
begin
    if
        length(p_filename) > 1
        and length(p_folder) > 1
        and p_blobfile is not null
    then 
                
               -- On premise / filesystem storage via API

        apex_web_service.g_request_headers.delete();
        apex_web_service.g_request_headers(1).name := 'api_key';
        apex_web_service.g_request_headers(1).value := l_onpremapikey;
        apex_web_service.g_request_headers(2).name := 'path';
        apex_web_service.g_request_headers(2).value := p_folder;
        apex_web_service.g_request_headers(3).name := 'filename';
        apex_web_service.g_request_headers(3).value := p_filename;
        l_response := apex_web_service.make_rest_request(
            p_url         => l_onpremurl,
            p_body_blob   => p_blobfile,
            p_http_method => 'POST',
            p_wallet_path => l_api_wallet
        );

        if apex_web_service.g_status_code not in ( 200, 202 ) then
            raise_application_error(-20001, 'GOM_UPLOAD_ON_PREM_OBJECT_BLOB: Rest call (upload) failed with error code ' || apex_web_service.g_status_code
            );
        end if;

    end if;    
    /* No exception handling - just raise to caller */
end;
/

