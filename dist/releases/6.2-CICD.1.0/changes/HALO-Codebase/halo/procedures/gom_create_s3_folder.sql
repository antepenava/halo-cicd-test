-- liquibase formatted sql
-- changeset HALO:1764324919409 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_create_s3_folder.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_create_s3_folder.sql:null:de969dd8b9c18584a75af1bfda82d06db72a78a9:create

create or replace procedure halo.gom_create_s3_folder (
    p_folder in varchar2
) is ------------------------------------------------ 
-- Purpose:           This procedure creates an S3 folder 
-- Input/Output:      p_folder: name of the folder to create 
-- Changes:            1.0 2020-05-02 PSP: Created (HALO 2.2) 
------------------------------------------------  
    v_request    utl_http.req;
    v_response   utl_http.resp;
    v_url        varchar2(4000);
    v_walletpath varchar2(1000);
begin
    if p_folder is not null then 
  
    -- Set Oracle wallet 
        v_walletpath := gom_get_common_profile_value('Oracle Wallet', 'Path');
        if v_walletpath is not null then
            utl_http.set_wallet(v_walletpath);
        else
            gom_write_log('ERROR: GOM_CREATE_S3_FOLDER: Oracle Wallet - Path not configured in Common application parameters. Webservice call may fail if using HTTPs.'
            );
        end if; 
 
    /* Get presigned URL for upload */
        v_url := gom_s3_presigned_url(
            p_object       => p_folder,
            p_strip_quotes => 1,
            p_type         => 'POST'
        ); 
    -- Make http webservice call 
        v_request := utl_http.begin_request(v_url, 'PUT', 'HTTP/1.1');
        utl_http.set_header(v_request, 'Content-Type', 'binary/octet-stream');
        utl_http.set_header(v_request, 'Expect', '100-continue');
        utl_http.set_header(v_request, 'Content-length', 0); 
    -- Hardcoded to the generic binary format octet-stream. In S3, this is added as a metadata tag which will be send as Content-type when downloading the file again.  
    -- This type must be added as a binary format in the API configuration in AWS to ensure that the body is treated as binary. 

        begin
            v_response := utl_http.get_response(v_request);
        exception
            when utl_http.end_of_body then
                utl_http.end_response(v_response);
                utl_http.end_request(v_request);
        end;

        utl_http.end_response(v_response);
        utl_http.end_request(v_request);
        gom_write_log('INFO: Creation of folder '
                      || p_folder
                      || ' completed. '
                      || v_response.reason_phrase
                      || ' ' || v_response.status_code);

    else
        raise_application_error(-20001, 'Something went wrong in the creation of the folder '
                                        || p_folder
                                        || '. '
                                        || v_response.reason_phrase
                                        || ' '
                                        || v_response.status_code);
    end if;
end;
/

