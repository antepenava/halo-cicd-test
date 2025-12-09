-- liquibase formatted sql
-- changeset HALO:1764246460884 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_azure_login.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_azure_login.sql:null:68453333f482161245c42e8c254eed8cae0c67ed:create

create or replace procedure halo.gom_azure_login (
    p_client        in varchar2,
    p_secret        in varchar2,
    p_user_login_id in varchar2 default 'SYSTEM'
) is 
------------------------------------------------ 
-- Purpose:            Log into Azure and get token (for API calls using Microsoft graph)
/*
  The procedure requires configuration of an Azure application registration. The registration should have the following permissions configured:
  Files.ReadWrite.All
  Sites.Read.All
  Type: Application
  Create a client secret for the configured App registration and add in HALO system configuration
*/
-- Input/Output:        
-- Version:            1.0, 12-sep-2020
-- Changes:            1.0, Created (PSP) 
--                     2.0, 22-08-2021, Updated to log all logins and to default to the SYSTEM user, PSP. JIRA HALO-72
--                     3.0, 20-02-2022, Updated to set the max reponse wait time to 20 secs. JIRA HLP-178 (PSP)
------------------------------------------------ 

    v_response        clob;
    v_tok             varchar2(4000);
    v_exp             timestamp;
    v_user            varchar2(500);
    l_maxresponsetime number := 20; -- Secs to wait for response
begin
    if p_client is not null then
        v_user := p_user_login_id;
        if p_user_login_id is null then
            v_user := 'SYSTEM';
        end if;
        -- Check existing token
        begin
            select
                tok,
                token_created
            into
                v_tok,
                v_exp
            from
                (
                    select
                        tok,
                        token_created
                    from
                        gom_user_tok
                    where
                        upper(user_login_id) = v_user
                )
            where
                ( cast(current_timestamp as date) - cast(token_created as date) ) * 1440 < 30; -- Refresh if token is > 30 mins old
            halo_db_logger.write_log('Core', 'HALO', null, 'GOM_AZURE_LOGIN', 1,
                                     'INFO: GOM_AZURE_LOGIN: Using existing token for '
                                     || v_user
                                     || '. Expiry: '
                                     || v_exp);

        exception
            when no_data_found then
                halo_db_logger.write_log('Core', 'HALO', null, 'GOM_AZURE_LOGIN', 1,
                                         'INFO: GOM_AZURE_LOGIN: Getting token for ' || v_user);
            -- Get new token
                apex_web_service.g_request_headers.delete();
                apex_web_service.g_request_headers(1).name := 'Content-Type';
                apex_web_service.g_request_headers(1).value := 'application/x-www-form-urlencoded';
                v_response := apex_web_service.make_rest_request(
                    p_url              => gom_get_common_profile_value(
                        parameter => 'Onedrive integration',
                        key       => 'Token endpoint'
                    ), 
                        -- Get a token for the specified client valid for calls to the graph.microsoft.com service
                    p_body             => 'client_id='
                              || p_client
                              || '&scope=https%3A%2F%2Fgraph.microsoft.com%2F.default&client_secret='
                              || apex_util.url_encode(p_secret)
                              || '&grant_type=client_credentials',
                    p_transfer_timeout => l_maxresponsetime,
                    p_http_method      => 'POST'
                );

                select
                    jt.tok
                into v_tok
                from
                    (
                        json_table ( v_response format json, '$'
                            columns (
                                tok varchar2 ( 4000 ) path '$."access_token"' default '' on error
                            )
                        )
                    as jt );

                if v_tok is null then
                    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_AZURE_LOGIN', 4,
                                             'ERROR: GOM_AZURE_LOGIN: Unable to create new token for '
                                             || v_user
                                             || ': '
                                             || v_response);
                else
                    delete from gom_user_tok
                    where
                        upper(v_user) = upper(user_login_id);

                    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_AZURE_LOGIN', 1,
                                             'INFO: GOM_AZURE_LOGIN: Cleared obsolete token for ' || v_user);

                    insert into gom_user_tok (
                        tok,
                        user_login_id,
                        token_created
                    ) values ( v_tok,
                               upper(v_user),
                               current_timestamp );

                    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_AZURE_LOGIN', 1,
                                             'INFO: GOM_AZURE_LOGIN: Generated new token for ' || v_user);

                end if;

        end;

    end if;
exception
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_AZURE_LOGIN', 4,
                                 'ERROR: GOM_AZURE_LOGIN: Unexpected error '
                                 || sqlerrm
                                 || '. '
                                 || v_response);
end;
/

