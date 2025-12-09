-- liquibase formatted sql
-- changeset HALO:1764246098310 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_s3_getobject.sql
-- sqlcl_snapshot src/database/halo/functions/gom_s3_getobject.sql:null:6e65524cd12c785763ec572b274592c26da71321:create

create or replace function halo.gom_s3_getobject (
    p_object varchar2
) return clob is 
------------------------------------------------ 
-- Purpose:            Returns an S3 text object 
-- Input/Output:       p_object: S3 object name (name of the object to download) 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
    v_request       utl_http.req;
    v_response      utl_http.resp;
    v_buffer        varchar2(32767);
    v_authorization varchar2(4000);
    v_host          varchar2(255);
    v_date          varchar(255);
    v_object        varchar2(4000);
    v_url           varchar2(255);
    v_name          varchar2(1000);
    v_value         varchar2(1024);
    v_amount        number(15) := 32767;
    responsebody    clob;
    eob             boolean;
begin
    dbms_lob.createtemporary(responsebody, false);
    v_authorization := amazon_signature_sh1_system('GET'
                                                   || chr(10)
                                                   || chr(10)
                                                   || chr(10)
                                                   || gom_s3_date_time()
                                                   || chr(10)
                                                   || '/'
                                                   || gom_get_common_profile_value('S3 Integration', 'S3_BUCKETNAME')
                                                   || '/' || p_object);

    v_url := gom_get_common_profile_value('S3 Integration', 'S3_HOST')
             || '/'
             || gom_get_common_profile_value('S3 Integration', 'S3_BUCKETNAME')
             || '/'
             || p_object;

    v_host := gom_get_common_profile_value('S3 Integration', 'S3_BUCKETNAME')
              || '.s3.amazonaws.com';
    v_date := gom_s3_date_time();
    utl_http.set_body_charset('UTF-8');
    v_request := utl_http.begin_request(v_url, 'GET', 'HTTP/1.1');
    utl_http.set_header(v_request, 'Authorization', v_authorization);
    utl_http.set_header(v_request, 'Date', v_date);
    utl_http.set_header(v_request, 'Host', v_host); 
 -- utl_http.set_header(v_request, 'Content-Type', 'text/plain'); 
    v_response := utl_http.get_response(v_request);
    eob := false; -- END-OF-BODY flag (Boolean) 
    while not ( eob ) loop
        begin
            utl_http.read_text(v_response, v_buffer, 2000);
            if
                v_buffer is not null
                and length(v_buffer) > 0
            then
                dbms_lob.append(responsebody, v_buffer);
            end if;

        exception
            when utl_http.end_of_body then
                eob := true;
        end;
    end loop;

    utl_http.end_response(v_response);
    utl_http.end_request(v_request);
    return responsebody;
end gom_s3_getobject;
/

