-- liquibase formatted sql
-- changeset HALO:1764243458158 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_download_s3_object_blob.sql
-- sqlcl_snapshot src/database/halo/functions/gom_download_s3_object_blob.sql:null:83bbb0276f40b79ad9aa94fc03ad5ebb1647e4d2:create

create or replace function halo.gom_download_s3_object_blob (
    p_object     varchar2,
    p_bucketname varchar2 default null
) return blob is 
------------------------------------------------ 
-- Purpose:            Returns an S3 object 
-- Input/Output:       p_object: S3 object to download 
-- Changes:            1.0, 2019-12-28, Created (PSP) 
--                     2.0, 2020-02-01, PSP Updated supported content types to allow all types (*/*)  [HALO Patch 2.1.1 / CSSERVICE-21896] 
--                     3.0, 2020-09-08, PSP Added custom bucket support, HALO 2.3
--                     4.0, 2023-03-26, PSP, Updated to support on prem attachment storage https://insife.atlassian.net/browse/HLP-4378
------------------------------------------------ 
    v_request        utl_http.req;
    v_response       utl_http.resp;
    v_buffer         varchar2(32767);
    v_folder         varchar2(4000);
    v_url            varchar2(1000);
    v_name           varchar2(1000);
    l_walletpath     varchar2(1000);
    binarydoc        blob;
    l_raw            raw(32767);
    l_bucket         varchar2(255);
    l_attachmenttype varchar2(20) := gom_get_common_profile_value('Attachments', 'Attachment storage type');
    l_base_url       varchar2(255) := gom_get_common_profile_value('On premise attachments', 'Base URL');
begin 

   -- Get URL 
    l_bucket := p_bucketname; 
   -- Use default bucket if nothing else is provided 
    if l_bucket is null then
        l_bucket := gom_get_common_profile_value('S3 Integration', 'S3_BUCKETNAME');
    end if;
    if l_attachmenttype = 'On premise' then
        v_url := l_base_url
                 || '/'
                 || p_object;
        binarydoc := gom_download_url_object_blob(v_url);
    else
        v_url := gom_get_common_profile_value('S3 Integration', 'S3_HOST')
                 || '/'
                 || l_bucket
                 || '/'
                 || aws_url_encode(p_object); 
        -- Set the Oracle wallet (used for HTTPs calls) 
        l_walletpath := gom_get_common_profile_value('Oracle Wallet', 'Path');
        if l_walletpath is not null then
            utl_http.set_wallet(l_walletpath);
        else
            halo_db_logger.write_log('Core', 'HALO', null, 'GOM_DOWNLOAD_S3_OBJECT_BLOB', 4,
                                     'ERROR: GOM_DOWNLOAD_S3_OBJECT_BLOB: Oracle Wallet - Path not configured in Common application parameters. Webservice call may fail if using HTTPs.'
                                     );
        end if;

        v_request := utl_http.begin_request(v_url, 'GET', 'HTTP/1.1'); 

        -- Set the media type (Currently disabled). Here we hardcode all document types to the generic binary format octet-stream. This means that we can only download files from S3 if they have this as their meta-data tag for Content-type 
        -- utl_http.set_header(v_request,'Accept', 'binary/octet-stream'); 

        -- Accept all content types 
        utl_http.set_header(v_request, 'Accept', '*/*');
        v_response := utl_http.get_response(v_request);
        dbms_lob.createtemporary(binarydoc, false);
        begin
            loop
                utl_http.read_raw(v_response, l_raw, 32766);
                dbms_lob.writeappend(binarydoc,
                                     utl_raw.length(l_raw),
                                     l_raw);
            end loop;
        exception
            when utl_http.end_of_body then
                utl_http.end_response(v_response);
                utl_http.end_request(v_request);
        end;

        utl_http.end_response(v_response);
    end if;

    utl_http.end_request(v_request);
    return binarydoc;
end;
/

