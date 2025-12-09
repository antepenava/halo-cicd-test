-- liquibase formatted sql
-- changeset HALO:1764324608006 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_oauth_check_credentials.sql
-- sqlcl_snapshot src/database/halo/functions/gom_oauth_check_credentials.sql:null:3c33e97d7d5350c561a0e4b6a95a2fcb50c414b4:create

create or replace function halo.gom_oauth_check_credentials (
    p_username varchar2,
    p_password varchar2
) return varchar2 is ------------------------------------------------ 
-- Purpose:         Checks user credentials against an OAUTH endpoint (e.g. Azure)            
-- Input/Output:    p_username: username, p_password: user password      
-- Version:         1.0 PSP (2019-10-03) Created        
------------------------------------------------ 
    req           utl_http.req;
    res           utl_http.resp;
    url           varchar2(4000) := 'https://login.microsoftonline.com/organizations/oauth2/v2.0/token';
    l_pw_ok_multi varchar2(2000) := 'you must use multi-factor authentication';
    l_pw_ok       varchar2(2000) := 'The request body must contain the following parameter';
    l_raw         raw(32767);
    walletpath    varchar2(1000);
    l_string      varchar2(32000);
    l_length      number;
    eob           boolean;
    v_buffer      varchar2(2000);
    v_error       varchar2(32000);
    payload       varchar2(32000);
    client_id     varchar2(255);
begin
    walletpath := gom_get_common_profile_value('Oracle Wallet', 'Path');
    client_id := gom_get_common_profile_value('Authentication > Azure', 'Client ID');
    if walletpath is not null then
        utl_http.set_wallet(walletpath);
    else
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_OAUTH_CHECK_CREDENTIALS', 4,
                                 'GOM_OAUTH_CHECK_CREDENTIALS error setting oracle database wallet ' || sqlerrm);
    end if;

    utl_http.set_body_charset('UTF-8');
    req := utl_http.begin_request(url, 'POST', ' HTTP/1.1');
    if utl_http.get_detailed_sqlerrm is not null then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_OAUTH_CHECK_CREDENTIALS', 4,
                                 'GOM_OAUTH_CHECK_CREDENTIALS HTTP error ' || sqlerrm);
    end if;

    payload := 'client_id='
               || client_id
               || '&scope=user.read%20openid%20profile%20offline_access&username='
               || apex_util.url_encode(p_username)
               || '&password='
               || apex_util.url_encode(p_password)
               || '&grant_type=password';

    l_length := length(payload); 
     
    -- Set request headers 
    utl_http.set_header(req, 'Content-Type', 'application/x-www-form-urlencoded');
    utl_http.set_header(req, 'content-length', l_length); 
     
    -- Write request body 
    utl_http.write_text(req, payload);
    res := utl_http.get_response(req);  
   
    -- Get response 
    utl_http.read_text(res, l_string, 32000); 
     
    -- End / cleanup 
    utl_http.end_response(res);
    utl_http.end_request(req); 
     
    -- Log (information only) response from authenticator 
    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_OAUTH_CHECK_CREDENTIALS', 2,
                             'INFO: GOM_OAUTH_CHECK_CREDENTIALS: Authentication result for '
                             || p_username
                             || ': '
                             || l_string); 
     
   -- Return result of authentication  
    if instr(l_string, l_pw_ok_multi) > 0
    or instr(l_string, l_pw_ok) > 0 then
        return 1;
    else
        return 0;
    end if;

exception
    when others then
        return -1;
end;
/

