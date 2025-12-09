-- liquibase formatted sql
-- changeset HALO:1764324116997 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_download_url_object_clob.sql
-- sqlcl_snapshot src/database/halo/functions/gom_download_url_object_clob.sql:null:28d9cddc2c502bf6489ddab7e799b7f3a2257173:create

create or replace function halo.gom_download_url_object_clob (
    p_object_url varchar2
) return clob is 
------------------------------------------------ 
-- Purpose:            Returns a CLOB object based on a URL 
-- Input/Output:       p_object_url: URL of object (i.e. S3 pre-signed URL. Make sure that HALO can actually access the endpoint) 
-- Changes:            1.0, 16-09-2021, Created (PSP) HALO 4.0, JIRA HAL-104
------------------------------------------------ 
    l_response clob;
begin 
    
     -- Clear any existing headers (headers are cached within the same session)
    apex_web_service.g_request_headers.delete();
     -- Make http request   
    if p_object_url is not null then
        l_response := apex_web_service.make_rest_request(
            p_url         => p_object_url,
            p_http_method => 'GET'
        );
        if apex_web_service.g_status_code = 200 then
            return l_response;
        else
            -- Return error (we do not know the format of the URL response as it depends on the target, so we return the full error response)
            return 'Unable to download file - please verify that a valid URL was provided. Error: ' || l_response;
        end if;

    else
        return 'Please provide a URL';
    end if;

exception
    when others then
        -- Technical error (we were not able to make the HTTP call)
        return 'Unable to call the file url - please verify that a valid URL was provided, and ensure that HALO has access to the endpoint. For HTTPs URLs, make sure that the SSL certificate is availble in the database wallet.'
        ;
end;
/

