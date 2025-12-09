-- liquibase formatted sql
-- changeset HALO:1764246504072 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_pdf_merge.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_pdf_merge.sql:null:7179b1711f24292fef3148b2220a94ef2907deb6:create

create or replace procedure halo.gom_pdf_merge (
    p_urls     in clob,
    p_filename in varchar2,
    p_response out varchar2,
    p_error    out varchar2
) is ------------------------------------------------ 
-- Purpose:           This procedure merges multiple PDF files into a single PDF 
-- Input/Output:      p_urls: URLs of documents to merge (must be presigned AWS URLs) 
--                    p_filename: Name of the merged document 
--                    p_response: The response from the merging webservice 
--                    p_error: Errors (if any) 
--                     
-- Version:            2020-01-13, 1.0 Created (PSP) [HALO Patch 2.1.1 / CSSERVICE-21896] 
--                     2020-09-13, 2.0 (PSP): Updated to use inhouse PDF merge component (JSON structure updated to match new solution and API Key header added)
--                     2021-04-11, 3.0 (PSP): Data type updated to CLOB for the url input 
--                     2022-10-28, 4.0 (JD): Updated gom_write_log call to resolve ORA-12899 issue as described in Jira HLP-2538
------------------------------------------------  
    url          varchar2(4000) := gom_get_common_profile_value('PDF Merger', 'URL');
    name         varchar2(4000);
    document     clob;
    content      clob;
    responsebody clob;
    status       varchar2(1000);
    err          varchar2(30000);
begin
    dbms_lob.createtemporary(responsebody, false);
    dbms_lob.createtemporary(content, false); 
        -- content := replace(replace('{"urls": [' || p_urls || '], "inlinePdf": true, "fileName": "' || p_filename || '"}',chr(10),''),chr(13),''); 

    status := 'Processing content..';
    content := replace(
        replace('{"data": [{"file": ['
                || p_urls
                || ']}]}',
                chr(10),
                ''),
        chr(13),
        ''
    );

    status := 'Make request content..';
    apex_web_service.g_request_headers.delete();
    apex_web_service.g_request_headers(1).name := 'content-type';
    apex_web_service.g_request_headers(1).value := 'application/json; charset=UTF-8';
    apex_web_service.g_request_headers(2).name := 'x-api-key';
    apex_web_service.g_request_headers(2).value := gom_decrypt(gom_get_common_profile_value('PDF Merger', 'Authorization key'));

    responsebody := apex_web_service.make_rest_request(
        p_url         => url,
        p_body        => content,
        p_http_method => 'POST'
    );

    if responsebody is not null then
        select
            json_query(responsebody, '$.outputFile' with wrapper) as value
        into p_response
        from
            dual;

    end if;

    status := 'Post-processing..';
    p_response := replace(
        replace(
            replace(p_response, '"', ''),
            ']',
            ''
        ),
        '[',
        ''
    );

    gom_write_log('INFO: GOM_PDF_MERGE: ' || p_response);
exception
    when others then
        select
            utl_http.get_detailed_sqlerrm
        into err
        from
            dual;

        p_error := 'GOM_PDF_MERGE: '
                   || status
                   || '. '
                   || err
                   || '. '
                   || sqlerrm;

end;
/

