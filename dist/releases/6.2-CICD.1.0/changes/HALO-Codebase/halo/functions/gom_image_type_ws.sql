-- liquibase formatted sql
-- changeset HALO:1764324606523 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_image_type_ws.sql
-- sqlcl_snapshot src/database/halo/functions/gom_image_type_ws.sql:null:978ade019b57a639a5f793268d57565d0c042ca6:create

create or replace function halo.gom_image_type_ws (
    p_object in varchar2,
    p_bucket in varchar2 default null
) return clob is 
------------------------------------------------ 
-- Purpose:            Determines the type of an image
-- Input/Output:       Object (S3) to analyze, Output: Type
-- Version:            1.0, 2021-02-27 API Key added (PSP) 
------------------------------------------------ 
    req        utl_http.req;
    res        utl_http.resp;
    url        varchar2(4000) := gom_get_common_profile_value('ImageType', 'URL');
    name       varchar2(4000);
    document   clob;
    json       clob;
    l_input    clob;
    l_bucket   varchar2(500);
    l_raw      raw(32767);
    l_string   varchar2(32767);
    req_length number;
    buffer     varchar2(2000);
    amount     pls_integer := 2000;
    offset     pls_integer := 1;
    walletpath varchar2(1000);
begin
    l_bucket := p_bucket; 
       -- Use default bucket if nothing else is provided 
    if l_bucket is null then
        l_bucket := gom_get_common_profile_value('S3 Integration', 'S3_BUCKETNAME');
    end if;
    dbms_lob.createtemporary(json, false);
    dbms_lob.createtemporary(l_input, false); 
        
        -- l_input := gom_format_json(inputtext);
    l_input := '{"image":"'
               || gom_s3_presigned_url(
        p_bucket       => l_bucket,
        p_object       => p_object,
        p_strip_quotes => 1
    )
               || '"}';

    walletpath := gom_get_common_profile_value('Oracle Wallet', 'Path');
    if walletpath is not null then
        utl_http.set_wallet(walletpath);
    else
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_IMAGE_TYPE_WS', 4,
                                 'GOM_IMAGE_TYPE_WS: Oracle Wallet - Path not configured in Common application parameters. Webservice call may fail if using HTTPs.'
                                 );
    end if;

    utl_http.set_body_charset('UTF-8');
    req := utl_http.begin_request(url, 'POST', ' HTTP/1.1');
    if utl_http.get_detailed_sqlerrm is not null then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_IMAGE_TYPE_WS', 4,
                                 'ERROR: GOM_IMAGE_TYPE_WS: http request failed with error message: ' || utl_http.get_detailed_sqlerrm
                                 );
    end if;

    utl_http.set_header(req, 'user-agent', 'mozilla/4.0');
    utl_http.set_header(req,
                        'x-api-key',
                        gom_decrypt(gom_get_common_profile_value('ImageType', 'API Key')));

    utl_http.set_header(req, 'content-type', 'application/json');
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

    utl_http.end_response(res);
    utl_http.end_request(req);
    return json;
exception
    when others then
        return
            json_object(
                'ERROR' value 'GOM_IMAGE_TYPE_WS: Retrieving data from Comprehend WS failed '
                              || ' failed. Details: '
                              || substr(sqlerrm, 1, 2000)
            );
end;
/

