-- liquibase formatted sql
-- changeset HALO:1764324941057 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_office_to_pdf.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_office_to_pdf.sql:null:df595ee824b66d11e5b0227d5a61a3b6abaf20fa:create

create or replace procedure halo.gom_office_to_pdf (
    p_url      in varchar2,
    p_filename in varchar2,
    p_response out varchar2,
    p_error    out varchar2
) is ------------------------------------------------ 
-- Purpose:           This procedure renders an office document to PDF 
-- Input/Output:      p_url: URL of document to render (must be presigned AWS URL) 
--                    p_filename: Name of the PDF document 
--                    p_response: The response from the merging webservice 
--                    p_error: Errors (if any) 
--                     
-- Version:           2020-07-21, 1.0 Created (PSP) [HALO Patch 2.2x] 
------------------------------------------------  

    req          utl_http.req;
    res          utl_http.resp;
    url          varchar2(4000) := gom_get_common_profile_value('OFFICE-to-PDF', 'URL');
    name         varchar2(4000);
    document     clob;
    content      varchar2(32000);
    req_length   number;
    buffer       varchar2(3000); -- OBS: The buffer is higher than 2000 to avoid ORA-06502: PL/SQL: numeric or value error: character string buffer too small 
    amount       pls_integer := 2000;
    offset       pls_integer := 1;
    walletpath   varchar2(1000);
    err          varchar2(32000);
    responsebody clob;
    eob          boolean;
begin
    dbms_lob.createtemporary(responsebody, false); 
 
        -- API specific syntax 
    select
        json_object(
            'url' value p_url,
            'fileName' value p_filename
        )
    into content
    from
        dual;

    gom_write_log('INFO: GOM_OFFICE_TO_PDF - Body: ' || content);
    walletpath := gom_get_common_profile_value('Oracle Wallet', 'Path');
    if walletpath is not null then
        utl_http.set_wallet(walletpath);
    else
        gom_write_log('ERROR: GOM_OFFICE_TO_PDF: Oracle Wallet - Path not configured in Common application parameters. Webservice call may fail if using HTTPs.'
        );
    end if;

    utl_http.set_body_charset('UTF-8');
    utl_http.set_transfer_timeout(2000);
    req := utl_http.begin_request(url, 'POST', ' HTTP/1.1');
    select
        utl_http.get_detailed_sqlerrm
    into err
    from
        dual;

    if err is not null then
        gom_write_log('ERROR: GOM_OFFICE_TO_PDF: http request failed with error message: '
                      || err || sqlerrm);
    end if;

    utl_http.set_header(req, 'user-agent', 'mozilla/4.0');
    utl_http.set_header(req, 'content-type', 'application/json; charset=UTF-8');
    utl_http.set_header(req,
                        'Authorization',
                        gom_decrypt(gom_get_common_profile_value('PDF Merger', 'Authorization key')));

    utl_http.set_header(req,
                        'x-api-key',
                        gom_decrypt(gom_get_common_profile_value('PDF Merger', 'API Key')));

    req_length := lengthb(content); 
 
        -- If Message data under 32kb limit 
    if req_length <= 32767 then
        utl_http.set_header(req, 'Content-Length', req_length);
        utl_http.write_text(req, content); 
         
        -- If Message data more than 32kb    
    elsif req_length > 32767 then
        utl_http.set_header(req, 'Transfer-Encoding', 'chunked');
        while ( offset < req_length ) loop
            begin
                dbms_lob.read(content, amount, offset, buffer);
            exception
                when others then
                    gom_write_log('ERROR: GOM_OFFICE_TO_PDF Failed read. Amount: '
                                  || amount
                                  || ', offset: '
                                  || offset
                                  || ', buffer '
                                  || buffer
                                  || '. ' || sqlerrm);
            end;

            begin
                utl_http.write_text(req, buffer);
            exception
                when others then
                    gom_write_log('ERROR: GOM_OFFICE_TO_PDF Failed write_text. Amount: '
                                  || amount
                                  || ', offset: '
                                  || offset
                                  || ', buffer '
                                  || buffer
                                  || '. ' || sqlerrm);
            end;

            begin
                offset := offset + amount;
            exception
                when others then
                    gom_write_log('ERROR: GOM_OFFICE_TO_PDF Failed set offset. Amount: '
                                  || amount
                                  || ', offset: '
                                  || offset
                                  || ', buffer '
                                  || buffer
                                  || '. ' || sqlerrm);
            end;

        end loop;

    end if; 
 
        -- utl_http.set_header(v_request, 'Content-Type', 'text/plain'); 
    res := utl_http.get_response(req);
    eob := false; -- END-OF-BODY flag (Boolean) 

    while not ( eob ) loop
        begin
            utl_http.read_text(res, buffer, 2000);
            if
                buffer is not null
                and length(buffer) > 0
            then
                dbms_lob.append(responsebody, buffer);
            end if;

        exception
            when utl_http.end_of_body then
                eob := true;
        end;
    end loop;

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

    gom_write_log('INFO: GOM_OFFICE_TO_PDF: ' || responsebody);
    utl_http.end_response(res);
    utl_http.end_request(req);
exception
    when others then
        select
            utl_http.get_detailed_sqlerrm
        into err
        from
            dual;

        p_error := 'GOM_OFFICE_TO_PDF: '
                   || err
                   || '. '
                   || sqlerrm;
end;
/

