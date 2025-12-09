-- liquibase formatted sql
-- changeset HALO:1764324980177 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_upload_s3_object_blob.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_upload_s3_object_blob.sql:null:cab5dcd54b66ed4db401e853a520f28f0010a378:create

create or replace procedure halo.gom_upload_s3_object_blob (
    p_blobfile   in blob,
    p_filename   in varchar2,
    p_folder     in varchar2,
    p_bucketname in varchar2 default null
) is ------------------------------------------------ 
-- Purpose:           This procedure uploads files to AWS S3 - taks a BLOB and target folder as input 
-- Input/Output:      p_BLOBFILE: BLOB to upload 
--                    p_FILENAME: Filename of upload file 
--                    p_FOLDER: Target S3 folder   
-- Version:            2.0  
-- Changes:            1.0 2018-12-13, Created (PSP) 
--                     2.0 2018-08-01 PSP, Updated http request - adding request closure 
--                     3.0 2019-12-28 PSP, Updated to use Proxy API instead of direct S3 REST API call. This removes the need for handling S3 REST authorization tokens.  [HALO Patch 2.1.1 / CSSERVICE-21896] 
--                     4.0 2020-04-16 PSP: Added criteria to check if a valid folder is provided. Exception handling removed - errors in this procedure should be handled by the caller  
--                     5.0 2020-05-02 PSP: HALO 2.2 Updated to use the presigned URL for upload (to mitigate the 10mb limit of the AWS API Gateway) 
--                     6.0 2020-09-03 PSP: Added support for custom bucket (HALO 2.3)
--                     7.0 2024-05-20 SB: https://insife.atlassian.net/browse/HLP-9269
------------------------------------------------  
    v_request    utl_http.req;
    v_response   utl_http.resp;
    v_buffer     raw(32767);
    v_length     integer;
    v_offset     number(15) := 1;
    v_value      varchar2(1024);
    v_amount     number(15) := 32767;
    v_filename   varchar2(500);
    l_url        varchar2(4000);
    l_walletpath varchar2(1000);
    l_bucket     varchar2(1000);
    resp         clob;
begin
    if
        length(p_filename) > 1
        and length(p_folder) > 1
        and p_blobfile is not null
    then
        l_bucket := p_bucketname; 
       -- Use default bucket if nothing else is provided 
        if l_bucket is null then
            l_bucket := gom_get_common_profile_value('S3 Integration', 'S3_BUCKETNAME');
        end if; 
 
 
    -- Encode filename (e.g. replace blank spaces) 
        v_filename := aws_url_encode(p_filename);
        v_length := dbms_lob.getlength(p_blobfile); 
     
    -- Set Oracle wallet 
        l_walletpath := gom_get_common_profile_value('Oracle Wallet', 'Path');
        if l_walletpath is not null then
            utl_http.set_wallet(l_walletpath);
        else
            gom_write_log('ERROR: GOM_UPLOAD_S3_OBJECT_BLOB: Oracle Wallet - Path not configured in Common application parameters. Webservice call may fail if using HTTPs.'
            );
        end if; 
 
    /* Get presigned URL for upload */
        l_url := gom_s3_presigned_url(
            p_object       => p_folder || p_filename,
            p_strip_quotes => 1,
            p_type         => 'POST',
            p_bucket       => l_bucket
        ); 
    /* Alternative upload method - use AWS API Gateway configured in the system configuration profile S3_HOST */ 
    /* L_Url :=  Gom_Get_Common_Profile_Value('S3 Integration','S3_HOST') || '/'|| Gom_Get_Common_Profile_Value('S3 Integration','S3_BUCKETNAME') || '/' || p_FOLDER || v_filename; */

        v_request := utl_http.begin_request(l_url, 'PUT', 'HTTP/1.1'); 
    -- Hardcoded to the generic binary format octet-stream. In S3, this is added as a metadata tag which will be send as Content-type when downloading the file again. This type must be added as a binary format in the API configuration in AWS to ensure that the body is treated as binary. 
        utl_http.set_header(v_request, 'Content-Type', 'binary/octet-stream');
        utl_http.set_header(v_request, 'Expect', '100-continue');
        utl_http.set_header(v_request, 'Content-length', v_length); 
    -- Write the object as a stream (to support large objects) 
        begin
            while v_offset <= v_length loop
                dbms_lob.read(p_blobfile, v_amount, v_offset, v_buffer);
                utl_http.write_raw(v_request, v_buffer);
                v_offset := v_offset + v_amount;
            end loop;
        end;

        begin
            v_response := utl_http.get_response(v_request);
            utl_http.read_text(v_response, resp);
        exception
            when utl_http.end_of_body then
                utl_http.end_response(v_response);
                utl_http.end_request(v_request);
        end;

        utl_http.end_response(v_response);
        utl_http.end_request(v_request);
        gom_write_log('INFO: Upload of '
                      || v_filename
                      || ' to folder '
                      || nvl(p_folder, '<not provided>')
                      || ' completed. ' || resp);

    else
        raise_application_error(-20001,
                                'ERROR: GOM_UPLOAD_S3_OBJECT_BLOB - Something went wrong in the upload to the file servers for ('
                                || p_filename
                                || ') in folder ('
                                || p_folder
                                || ') and file size: '
                                || dbms_lob.getlength(p_blobfile)
                                || '. '
                                || utl_http.get_detailed_sqlerrm);
    end if;
exception
    when others then
        gom_write_log('ERROR: GOM_UPLOAD_S3_OBJECT_BLOB - Upload of '
                      || v_filename
                      || ' to folder '
                      || nvl(p_folder, '<not provided>')
                      || ' failed. ' || utl_http.get_detailed_sqlerrm);

        raise_application_error(-20001,
                                'ERROR: GOM_UPLOAD_S3_OBJECT_BLOB - Something went wrong in the upload to the file servers for ('
                                || p_filename
                                || ') in folder ('
                                || p_folder
                                || ') and file size: '
                                || dbms_lob.getlength(p_blobfile)
                                || '. '
                                || utl_http.get_detailed_sqlerrm);

end;
/

