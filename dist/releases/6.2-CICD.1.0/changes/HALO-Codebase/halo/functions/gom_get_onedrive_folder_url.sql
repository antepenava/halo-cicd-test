-- liquibase formatted sql
-- changeset HALO:1764243469756 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_onedrive_folder_url.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_onedrive_folder_url.sql:null:fde0dd957d77a718fedb2eb5065a914373521ad3:create

create or replace function halo.gom_get_onedrive_folder_url (
    p_master_id number,
    p_revision  number default null
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Calls the MICROSOFT ONEDRIVE and return a direct link for a record folder. The user must be signed in using the Azure authentication for the integration to work 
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
    v_url        varchar2(32000);
    v_folder     varchar2(1000) := get_unique_key_onedrive(
        p_master_id => p_master_id,
        p_revision  => p_revision
    );
begin
    if v_rootfolder is null
       or v_rootdrive is null then
        return 'ERROR: GOM_GET_ONEDRIVE_FOLDER_URL: Please make sure that the Onedrive integration system configuration parameters are setup correctly (Root folder and Drive ID'
        ;
    else
        apex_web_service.g_request_headers.delete();
        apex_web_service.g_request_headers(1).name := 'Authorization';
        apex_web_service.g_request_headers(1).value := 'Bearer ' || get_azure_tok;
        v_objects := apex_web_service.make_rest_request(
            p_url         => gom_get_common_profile_value('Onedrive Integration', 'Graph endpoint')
                     || '/v1.0/drives/'
                     || v_rootdrive
                     || '/root:/'
                     || v_rootfolder
                     || '/'
                     || v_folder
                     || ':/search(q='''')',
            p_http_method => 'GET'
        );

        if v_objects is not null then
            select
                jt.url
            into v_url
            from
                (
                    json_table ( v_objects format json, '$'
                        columns (
                            nested path '$.value[*]'
                                columns (
                                    url varchar2 ( 4000 ) path '$."webUrl"' default '' on error,
                                    name varchar2 ( 4000 ) path '$."name"' default '' on error,
                                    fsize number path '$."size"' default 0 on error
                                )
                        )
                    )
                as jt )
            where
                jt.fsize = 0 -- folder 
                ;

            select
                jt.code
            into v_err
            from
                (
                    json_table ( v_objects format json, '$'
                        columns (
                            nested path '$.error[*]'
                                columns (
                                    code varchar2 ( 4000 ) path '$."code"' default '' on error
                                )
                        )
                    )
                as jt );

            if length(v_url) > 0 then
                return v_url;
            elsif v_err = 'itemNotFound' then
                return gom_create_onedrive_folder(v_folder);
            else
                return v_err;
            end if;

        else
            return 'ERR OR: GOM_GET_ONEDRIVE_FOLDER_URL - Unable to call Onedrive';
        end if;

    end if;
exception
    when others then
        if sqlcode = '-29273' then
            return 'ERROR: GOM_GET_ONEDRIVE_FOLDER_URL: We hit an error when trying to connect to your onedrive account. Make sure that you are logged in using a valid Azure account (HALO SSO login). If you are using a valid account, try to log out and in again to synchronize the access to Onedrive.'
            ;
        else
            select
                utl_http.get_detailed_sqlerrm
            into v_err
            from
                dual;

            return 'ERROR: GOM_GET_ONEDRIVE_FOLDER_URL: '
                   || sqlerrm
                   || '. Details: '
                   || v_err
                   || sqlcode;
        end if;
end;
/

