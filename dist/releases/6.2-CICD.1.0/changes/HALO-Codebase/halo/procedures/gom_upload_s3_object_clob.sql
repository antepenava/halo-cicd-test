-- liquibase formatted sql
-- changeset HALO:1764324980250 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_upload_s3_object_clob.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_upload_s3_object_clob.sql:null:7942237471f22370d1b813471aaf0f1a850b5271:create

create or replace procedure halo.gom_upload_s3_object_clob (
    p_clobfile   in clob,
    p_filename   in varchar2,
    p_folder     in varchar2,
    p_bucketname in varchar2 default null
) is ------------------------------------------------ 
-- Purpose:           This procedure uploads files to AWS S3 - takes a CLOB and target folder as input 
-- Input/Output:      p_CLOBFILE: CLOB to upload 
--                    p_FILENAME: Filename of upload file 
--                    p_FOLDER: Target S3 folder - i.e. GOM_GET_COMMON_PROFILE_VALUE('S3 Integration', 'S3_PROCESSREC_FOLDER') + / + GET_UNIQUE_KEY(p_process_record_id => l_master_id)
-- Version:            2.0  
-- Changes:            1.0 2018-12-13, Created (PSP) 
--                     2.0 2018-08-01 PSP, Updated http request - adding request closure 
--                     3.0 2019-12-28 PSP, Updated to use Proxy API instead of direct S3 REST API call. This removes the need for handling S3 REST authorization tokens.  [HALO Patch 2.1.1 / CSSERVICE-21896] 
--                     4.0 2020-04-16 PSP: Added criteria to check if a valid folder is provided. Exception handling removed - errors in this procedure should be handled by the caller  
--                     5.0 2020-05-02 PSP: HALO 2.2 Updated to use the presigned URL for upload (to mitigate the 10mb limit of the AWS API Gateway) 
--                     6.0 2020-09-03 PSP: Added support for custom bucket (HALO 2.3) 
------------------------------------------------  
    v_request    utl_http.req;
    v_response   clob;
    v_buffer     raw(32767);
    v_length     integer;
    v_offset     number(15) := 1;
    v_value      varchar2(1024);
    v_amount     number(15) := 32767;
    v_filename   varchar2(500);
    l_url        varchar2(4000);
    l_walletpath varchar2(1000);
    l_bucket     varchar2(1000);
begin
    if
        length(p_filename) > 1
        and length(p_folder) > 1
        and p_clobfile is not null
    then
        l_bucket := p_bucketname; 
       -- Use default bucket if nothing else is provided 
        if l_bucket is null then
            l_bucket := gom_get_common_profile_value('S3 Integration', 'S3_BUCKETNAME');
        end if; 
 
 
    -- Encode filename (e.g. replace blank spaces) 
        v_filename := aws_url_encode(p_filename);
        v_length := dbms_lob.getlength(p_clobfile);
        gom_write_log('INFO: GOM_UPLOAD_S3_OBJECT_CLOB - CLOB length: ' || v_length);
  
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

        apex_web_service.g_request_headers.delete();
        v_response := apex_web_service.make_rest_request(
            p_url         => l_url,
            p_http_method => 'PUT',
            p_body        => p_clobfile
        );

        gom_write_log('INFO: Upload of '
                      || v_filename
                      || ' to folder '
                      || nvl(p_folder, '<not provided>') || ' completed successfully.');

    else
        raise_application_error(-20001,
                                'Something went wrong in the upload to the file servers for ('
                                || p_filename
                                || ') in folder ('
                                || p_folder
                                || ') and file size: '
                                || dbms_lob.getlength(p_clobfile)
                                || '. '
                                || sqlerrm);
    end if;
exception
    when others then
        gom_write_log('ERROR: GOM_UPLOAD_S3_OBJECT_CLOB. Length:  '
                      || v_length
                      || '. '
                      || sqlerrm
                      || ' ' || utl_http.get_detailed_sqlerrm);
end;
/

