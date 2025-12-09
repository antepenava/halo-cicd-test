-- liquibase formatted sql
-- changeset HALO:1764246099066 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_selenium_ws.sql
-- sqlcl_snapshot src/database/halo/functions/gom_selenium_ws.sql:null:04a9920967e252cd8fb9e86dd03acba76fa446a3:create

create or replace function halo.gom_selenium_ws (
    inputtext in clob
) return clob is 
------------------------------------------------ 
-- Purpose:            Calls the AWS Selenium microservice 
-- Input/Output:       text: Input string, returns CLOB with the JSON result 
-- Version:            2.0 
-- Changes:            1.0, 2018-02-03 Created (PSP) 
-- Changes:            2.0, 2018-02-03 Added closure of http request (PSP) 
------------------------------------------------ 
    req        utl_http.req;
    res        utl_http.resp;
    url        varchar2(4000) := gom_get_common_profile_value('Selenium', 'URL');
    name       varchar2(4000);
    document   clob;
    json       clob;
    l_input    clob;
    l_raw      raw(32767);
    l_string   varchar2(32767);
    req_length number;
    buffer     varchar2(3000);
    amount     pls_integer := 2000;
    offset     pls_integer := 1;
    walletpath varchar2(1000);
begin
    dbms_lob.createtemporary(json, false);
    dbms_lob.createtemporary(l_input, false);
    l_input := inputtext;
    walletpath := gom_get_common_profile_value('Oracle Wallet', 'Path');
    if walletpath is not null then
        utl_http.set_wallet(walletpath);
    else
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_SELENIUM_WS', 4,
                                 'GOM_SELENIUM_WS: Oracle Wallet - Path not configured in Common application parameters. Webservice call may fail if using HTTPs.'
                                 );
    end if;

    utl_http.set_body_charset('UTF-8');
    req := utl_http.begin_request(url, 'POST', ' HTTP/1.1');
    if utl_http.get_detailed_sqlerrm is not null then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_SELENIUM_WS', 4,
                                 'ERROR: GOM_SELENIUM_WS: http request failed with error message: ' || utl_http.get_detailed_sqlerrm)
                                 ;
    end if;

    utl_http.set_header(req, 'user-agent', 'mozilla/4.0');
    utl_http.set_header(req, 'content-type', 'application/json');
    utl_http.set_header(req,
                        'x-api-key',
                        gom_get_common_profile_value('Selenium', 'API Key'));
    req_length := cloblengthb(l_input); 
    -- If Message data under 32kb limit 
    if req_length <= 32767 then
        utl_http.set_header(req, 'Content-Length', req_length);
        utl_http.write_text(req, l_input); 
    -- If Message data more than 32kb    
    elsif req_length > 32767 then
        utl_http.set_header(req, 'Transfer-Encoding', 'chunked');
        while ( offset < req_length ) loop
            dbms_lob.read(l_input, amount, offset, buffer);
            utl_http.write_text(req, buffer);
            offset := offset + amount;
        end loop;

    end if;

    res := utl_http.get_response(req);  
  -- Copy the response into the CLOB. 
    begin
        loop
            utl_http.read_text(res, l_string, 32766);
            dbms_lob.writeappend(json,
                                 length(l_string),
                                 l_string);
        end loop;
    exception
        when utl_http.end_of_body then
            utl_http.end_response(res);
            utl_http.end_request(req);
    end; 
    -- ENABLE FOR DEBUGGING 
    -- HALO_DB_LOGGER.WRITE_LOG ('Core', 'HALO', null, 'GOM_SELENIUM_WS', 4,'GOM_SELENIUM_WS - DEBUG: ' || JSON); 
    utl_http.end_response(res);
    utl_http.end_request(req);
    return json;
exception
    when others then
        halo_db_logger.write_log('Core',
                                 'HALO',
                                 null,
                                 'GOM_SELENIUM_WS',
                                 4,
                                 'GOM_SELENIUM_WS: Retrieving data from Selenium WS failed '
                                 || ' failed. Details: '
                                 || substr(sqlerrm, 1, 2000));
end;
/

