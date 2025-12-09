-- liquibase formatted sql
-- changeset HALO:1764246491368 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_html_to_pdf.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_html_to_pdf.sql:null:acd84db2950bdc038ca2e0a6128df7cdf7cbaf93:create

create or replace procedure halo.gom_html_to_pdf (
    p_html     in clob,
    p_filename in varchar2,
    p_response out varchar2,
    p_error    out varchar2
) is ------------------------------------------------ 
-- Purpose:           This procedure creates a PDF from HTML 
-- Input/Output:      p_HTML: HTML string to convert into a PDF 
--                    p_filename: Name of the generated document 
--                    p_response: PDF document from the generation webservice 
--                    p_error: Errors (if any) 
-- Version:           2020-01-13, 1.0 Created (PSP)  [HALO Patch 2.1.1 / CSSERVICE-21896] 
--                    2020-05-01, 2.0 Updated to hide the authorization key (HALO 2.2) 
--                    2021-11-13, 3.0 Updated to use APEX rest call instead of UTL_HTTP 
--                    2023-01-29, 4.0 Updated to support CLOB input  https://insife.atlassian.net/browse/HLP-3409
--                    2023-05-30, 5.0 Added wallet to the call (required for non-AWS infrastructure - i.e. DKMA)
--					  2025-05-20, 6.0 Removed Authorisation and added x-api-key to authenticate the AWS call(HLP-12952)

------------------------------------------------  

    url          varchar2(4000) := gom_get_common_profile_value('HTML-to-PDF', 'URL');
    l_x_api_key  varchar2(4000) := gom_decrypt(gom_get_common_profile_value('HTML-to-PDF', 'x-api-key'));
    name         varchar2(4000);
    document     clob;
    content      clob;
    err          varchar2(32000);
    responsebody clob;
    l_api_wallet varchar2(1000) := gom_get_common_profile_value('Oracle Wallet', 'Path');
begin
    dbms_lob.createtemporary(responsebody, false);
    select
        json_object(
            'html' value p_html,
            'inlinePdf' value 'true'
        format json,
            'fileName' value p_filename,
            'options' value '{"landscape": "false", "printBackground": false}'
        format json returning clob)
    into content
    from
        dual;

    apex_web_service.g_request_headers.delete();
    apex_web_service.g_request_headers(1).name := 'x-api-key';
    apex_web_service.g_request_headers(1).value := l_x_api_key;
        /* Set Content Type */
    apex_web_service.g_request_headers(2).name := 'Content-Type';
        /* Set Webservice Response Output */
    apex_web_service.g_request_headers(2).value := 'application/json;charset=UTF-8';
    responsebody := apex_web_service.make_rest_request(
        p_url         => url,
        p_body        => content,
        p_wallet_path => l_api_wallet,
        p_http_method => 'POST'
    );

    gom_write_log('INFO: GOM_HTML_TO_PDF : ' || responsebody);
    if responsebody is not null then
        select
            json_query(responsebody, '$.pdf' with wrapper) as value
        into p_response
        from
            dual;

    end if;

    p_response := replace(
        replace(
            replace(p_response, '"', ''),
            ']',
            ''
        ),
        '[',
        ''
    );

    gom_write_log('INFO: GOM_HTML_TO_PDF: Returning ' || p_response);
exception
    when others then
        p_error := 'GOM_HTML_TO_PDF: '
                   || err
                   || '. '
                   || sqlerrm;
end;
/

