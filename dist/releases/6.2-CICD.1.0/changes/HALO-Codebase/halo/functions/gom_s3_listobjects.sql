-- liquibase formatted sql
-- changeset HALO:1764324608768 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_s3_listobjects.sql
-- sqlcl_snapshot src/database/halo/functions/gom_s3_listobjects.sql:null:57745c620d323967281dab7d11db0f195ea287ec:create

create or replace function halo.gom_s3_listobjects (
    p_folder varchar2,
    p_bucket varchar2 default null
) return clob is 
------------------------------------------------ 
-- Purpose:            Returns a list of S3 objects in a folder (as XML) 
-- Input/Output:       p_folder: S3 folder name (name of the folder for which to return the content) 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
--                     2.0, 2019-12-28 PSP, Update to support use of AWS API proxy instead of direct calls to the AWS S3 REST API  [HALO Patch 2.1.1 / CSSERVICE-21896] 
--                     3.0, 2020-04-19 PSP, HALO 2.2: Updated to remove the process record folder - instead this is provided in the p_folder input parameter to make the function more generally usable 
--                     4.0, 2020-06-01 PSP, HALO 2.2: Updated due to Test Defect - Signature PDF document fails to download (Testdefect-24261). length of v_url increased to 1000 
--                     4.0, 2020-06-01 PSP, HALO 2.3: added support for custom bucket 
------------------------------------------------ 
    v_request    utl_http.req;
    v_response   utl_http.resp;
    v_buffer     varchar2(32767);
    v_folder     varchar2(4000);
    v_url        varchar2(1000);
    v_name       varchar2(1000);
    v_value      varchar2(1024);
    v_amount     number(15) := 32767;
    responsebody clob;
    eob          boolean;
    l_walletpath varchar2(1000);
    l_bucket     varchar2(1000);
begin
    dbms_lob.createtemporary(responsebody, false); 
  -- Get S3 folder name 
    v_folder := aws_url_encode(p_folder); 
   
  -- Use default or custom bucket 
    if p_bucket is null then
        l_bucket := gom_get_common_profile_value('S3 Integration', 'S3_BUCKETNAME');
    else
        l_bucket := p_bucket;
    end if;

    v_url := gom_get_common_profile_value('S3 Integration', 'S3_HOST')
             || '/'
             || l_bucket
             || '/?list-type=2&prefix='
             || v_folder
             || '&delimiter=/'; 
   
   
  -- Set the Oracle wallet (used for HTTPs calls) 
    l_walletpath := gom_get_common_profile_value('Oracle Wallet', 'Path');
    if l_walletpath is not null then
        utl_http.set_wallet(l_walletpath);
    else
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_UPLOAD_S3_OBJECT_BLOB', 4,
                                 'ERROR: GOM_UPLOAD_S3_OBJECT_BLOB: Oracle Wallet - Path not configured in Common application parameters. Webservice call may fail if using HTTPs.'
                                 );
    end if;

    v_request := utl_http.begin_request(v_url, 'GET', 'HTTP/1.1');
    utl_http.set_header(v_request, 'Content-Type', 'text/xml; charset=UTF-8');   
   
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
end;
/

