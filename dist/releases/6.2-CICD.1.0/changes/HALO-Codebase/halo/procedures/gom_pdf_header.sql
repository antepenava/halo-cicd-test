-- liquibase formatted sql
-- changeset HALO:1764324943997 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_pdf_header.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_pdf_header.sql:null:edc5be8b41c8dc0c9eec2b4bce3384197fdf5ffe:create

create or replace procedure halo.gom_pdf_header (
    p_url         in varchar2,
    p_filename    in varchar2,
    p_response    out varchar2,
    p_error       out varchar2,
    p_leftheader  in varchar2 default null,
    p_rightheader in varchar2 default null,
    p_leftfooter  in varchar2 default null,
    p_rightfooter in varchar2 default null,
    p_top         number default 30,
    p_bottom      number default 30,
    p_right       number default 66
) is
------------------------------------------------
-- Purpose:           This procedure applies a PDF header to an existing PDF file
-- Input/Output:      p_url: URLs of document to merge (must be presigned AWS URLs)
--                    p_filename: Name of the merged document
--                    p_response: The response from the merging webservice
--                    p_error: Errors (if any)
--                    
-- Version:            2020-08-24, 1.0 Created (PSP) HALO 2.3
------------------------------------------------ 
    req           utl_http.req;
    res           utl_http.resp;
    url           varchar2(4000) := gom_get_common_profile_value('PDF Header', 'URL');
    name          varchar2(4000);
    document      clob;
    content       varchar2(32000);
    req_length    number;
    buffer        varchar2(3000); -- OBS: The buffer is higher than 2000 to avoid ORA-06502: PL/SQL: numeric or value error: character string buffer too small
    amount        pls_integer := 2000;
    offset        pls_integer := 1;
    walletpath    varchar2(1000);
    err           varchar2(32000);
    responsebody  clob;
    eob           boolean;
    l_rightfooter varchar2(1000);
    l_rightheader varchar2(1000);
begin
    dbms_lob.createtemporary(responsebody, false);
                                              
        -- JSON input       
        
        -- Add {"position": "all",	"type": "line"} to set a line in either header or footer

    if p_rightfooter = '[Page number]' then
        l_rightfooter := '{"position": "right", "type": "pageNumber", "value": "Page:"}';
    else
        l_rightfooter := '{"position": "right","type": "text","value": "'
                         || p_rightfooter
                         || '"}';
    end if;

    if p_rightheader = '[Page number]' then
        l_rightheader := '{"position": "right", "type": "pageNumber", "value": "Page:"}';
    else
        l_rightheader := '{"position": "right","type": "text","value": "'
                         || p_rightheader
                         || '"}';
    end if;

    content := '{"data": [{"file": ['
               || p_url
               || '], "format": {"margin": {"top":'
               || p_top
               || ', "left": 30, "bottom": '
               || p_bottom
               || ', "right": '
               || p_right
               || '}, "Header": [{"position": "left","type": "text","value":"'
               || p_leftheader
               || '"}, '
               || l_rightheader
               || '],'
               || '"Footer": [{"position": "left","type": "text","value": "'
               || p_leftfooter
               || '"}, '
               || l_rightfooter
               || ']}}]}';

    gom_write_log('INFO: GOM_PDF_HEADER - Body: ' || content);
    walletpath := gom_get_common_profile_value('Oracle Wallet', 'Path');
    if walletpath is not null then
        utl_http.set_wallet(walletpath);
    else
        gom_write_log('ERROR: GOM_PDF_HEADER: Oracle Wallet - Path not configured in Common application parameters. Webservice call may fail if using HTTPs.'
        );
    end if;

    utl_http.set_body_charset('UTF-8');
    req := utl_http.begin_request(url, 'POST', ' HTTP/1.1');
    select
        utl_http.get_detailed_sqlerrm
    into err
    from
        dual;

    if err is not null then
        gom_write_log('ERROR: GOM_PDF_HEADER: http request failed with error message: '
                      || err || sqlerrm);
    end if;

    gom_write_log('INFO: GOM_PDF_HEADER - request ok:');
    utl_http.set_header(req, 'user-agent', 'mozilla/4.0');
    utl_http.set_header(req, 'content-type', 'application/json; charset=UTF-8');
    utl_http.set_header(req,
                        'x-api-key',
                        gom_decrypt(gom_get_common_profile_value('PDF Header', 'API Key')));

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
                    gom_write_log('ERROR: GOM_PDF_HEADER Failed read. Amount: '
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
                    gom_write_log('ERROR: GOM_PDF_HEADER Failed write_text. Amount: '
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
                    gom_write_log('ERROR: GOM_PDF_HEADER Failed set offset. Amount: '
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
            jt.outputfile
        into p_response
        from
            (
                json_table ( responsebody format json, '$'
                    columns (
                        outputfile varchar2 ( 4000 ) path '$."outputFile"' default '' on error
                    )
                )
            as jt );

    end if;

    gom_write_log('GOM_PDF_HEADER: Response: ' || responsebody);
    if p_response is null then
        p_response := responsebody;
    end if; -- Error scenario

    utl_http.end_response(res);
    utl_http.end_request(req);
exception
    when others then
        select
            utl_http.get_detailed_sqlerrm
        into err
        from
            dual;

        p_error := 'GOM_PDF_HEADER: '
                   || err
                   || '. '
                   || sqlerrm;
end;
/

