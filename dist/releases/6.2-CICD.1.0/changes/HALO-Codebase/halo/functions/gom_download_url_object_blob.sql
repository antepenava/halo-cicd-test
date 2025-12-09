-- liquibase formatted sql
-- changeset HALO:1764243458270 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_download_url_object_blob.sql
-- sqlcl_snapshot src/database/halo/functions/gom_download_url_object_blob.sql:null:1024872e508ab37c44c7f04e500e3348a9054690:create

create or replace function halo.gom_download_url_object_blob (
    p_object_url varchar2
) return blob is 
------------------------------------------------ 
-- Purpose:            Returns an object based on a URL 
-- Input/Output:       p_object_url: URL of object (i.e. S3 pre-signed URL) 
-- Changes:            1.0, 12-Jan-2020, Created (PSP) HALO 2.2 
--                     2.0, 29-05-2023, https://insife.atlassian.net/browse/HLP-5171 Updated to use APEX http package 
--                     3.0, 30-05-2023, Added replacement of space with %20 
--                     3.1, 27-09-2023, https://insife.atlassian.net/browse/HLP-6502 - Change replace() to utl_url.escape() for On premise systems
--                     3.2, 02-12-2024, GK - HLP-11139 - removed p_wallet_path input parameter from API call
------------------------------------------------ 
    l_blob       blob;
    l_api_wallet varchar2(1000) := gom_get_common_profile_value('Oracle Wallet', 'Path');
    l_att_type   varchar2(100) := gom_get_common_profile_value('Attachments', 'Attachment storage type');
    l_url        varchar2(4000);
begin
    if l_att_type = 'On premise' then
        l_url := utl_url.escape(p_object_url); -- On premise file storage does not support urls with space, special or danish characters
    else
        l_url := replace(p_object_url, ' ', '%20');
    end if;

    apex_web_service.g_request_headers.delete();
    begin
        l_blob := apex_web_service.make_rest_request_b(
            p_url         => l_url,
            p_http_method => 'GET'--, 
        --p_wallet_path => l_api_wallet /*GK - HLP-11139*/
        );
    exception
        when others then
            raise_application_error(-20001, 'GOM_DOWNLOAD_URL_OBJECT_BLOB: Failed to download file ' || apex_web_service.g_status_code
            );
    end;

    if apex_web_service.g_status_code not in ( 200, 202 ) then
        raise_application_error(-20001, 'GOM_DOWNLOAD_URL_OBJECT_BLOB: Rest call (upload) failed with error code ' || apex_web_service.g_status_code
        );
    end if;

    return l_blob;
end;
/

