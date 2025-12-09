-- liquibase formatted sql
-- changeset HALO:1764324125372 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_onedrive_drives.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_onedrive_drives.sql:null:9fc727f7c1195ac8488d0eaa6c2f0dd71bddf5b0:create

create or replace function halo.gom_get_onedrive_drives (
    p_sitename          varchar2,
    p_show_row_response number default 0
) return clob is ------------------------------------------------ 
/* -- Purpose:            Calls the MICROSOFT ONEDRIVE and returns available drives. The user must be signed in using the Azure authentication for the integration to work 
--                     This is an administrative function used to setup onedrive - it is NOT used by the HALO application during normal operation.
-- Input/Output:        
--                     p_sitename: ID of the site to show
                        OBS: To get the site ID, go to https://<tenant>.sharepoint.com/sites/<site-url>/_api/site/id - i.e. https://insifecloud.sharepoint.com/sites/bayer/_api/site/id 
                        Use the value of the property Edm.Guid
--                     p_filter: Search string to filter on listed sites                 
-- Version:            1.0, 23-JUL-2020 
-- Changes:            1.0, Created (PSP) 
--                     2.0, PSP 22-08-2021, Updated to limit output from debug function, JIRA HAL-72
--                     3.0, PSP 07-07-2022, Updated the parameters to allow return of the raw Graph API response 
*/
------------------------------------------------ 
    v_objects  clob;
    v_temp     clob;
    v_err      varchar2(32000);
    v_response varchar2(32000);
    v_site     varchar2(4000);
    v_list     varchar2(4000);
begin 
 
-------------------------------------  
-- 1. Get all available sites - the list is showing sites available to the configured Azure Client ID and secret (System Configuration > OneDrive > Client ID)
------------------------------------- 
    apex_web_service.g_request_headers.delete();
    apex_web_service.g_request_headers(1).name := 'Authorization';
    apex_web_service.g_request_headers(1).value := 'Bearer ' || get_azure_tok;
    if p_sitename is null
       or p_show_row_response = 1 then
        v_objects := apex_web_service.make_rest_request(
            p_url         => gom_get_common_profile_value('Onedrive Integration', 'Graph endpoint')
                     || '/v1.0/sites?search=',
            p_http_method => 'GET'
        );

        if v_objects is not null then
            select
                    listagg(jt.name
                            || ' ('
                            || jt.id
                            || ')',
                            chr(13))
                    || chr(13)
                    || '(Only first 30 rows shown..)'
            into v_list
            from
                (
                    json_table ( v_objects format json, '$'
                        columns (
                            nested path '$.value[*]'
                                columns (
                                    id varchar2 ( 4000 ) path '$."id"' default '' on error,
                                    name varchar2 ( 4000 ) path '$."name"' default '' on error,
                                    lineno for ordinality
                                )
                        )
                    )
                as jt )
            where
                jt.lineno < 30;

        end if;

    else
        apex_web_service.g_request_headers(1).name := 'Authorization';
        apex_web_service.g_request_headers(1).value := 'Bearer ' || get_azure_tok;
        v_objects := apex_web_service.make_rest_request(
            p_url         => gom_get_common_profile_value('Onedrive Integration', 'Graph endpoint')
                     || '/v1.0/sites/'
                     || p_sitename
                     || '/drives',
            p_http_method => 'GET'
        );

        if v_objects is not null then
            select
                    listagg(jt.name
                            || ' ('
                            || jt.id
                            || ')',
                            chr(13))
                    || chr(13)
                    || '(Only first 30 rows shown..)'
            into v_list
            from
                (
                    json_table ( v_objects format json, '$'
                        columns (
                            nested path '$.value[*]'
                                columns (
                                    id varchar2 ( 4000 ) path '$."id"' default '' on error,
                                    name varchar2 ( 4000 ) path '$."name"' default '' on error,
                                    lineno for ordinality
                                )
                        )
                    )
                as jt )
            where
                jt.lineno < 30;

        end if;

    end if;

    return v_list;
exception
    when others then
        if sqlcode = '-29273' then
            return 'ERROR: GOM_GET_ONEDRIVE_DRIVES: We hit an error when trying to connect to your onedrive account. Make sure that you are logged in using a valid Azure account (HALO SSO login). If you are using a valid account, try to log out and in again to synchronize the access to Onedrive.'
            ;
        else
            select
                utl_http.get_detailed_sqlerrm
            into v_err
            from
                dual;

            return 'ERROR: GOM_GET_ONEDRIVE_DRIVES: '
                   || sqlerrm
                   || '. Details: '
                   || v_err
                   || sqlcode;
        end if;
end;
/

