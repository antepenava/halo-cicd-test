-- liquibase formatted sql
-- changeset HALO:1764324930387 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_format_excel.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_format_excel.sql:null:4b44d1ed9ef03366ad4c54ddb1cd32159b671446:create

create or replace procedure halo.gom_format_excel (
    p_excel_blob           in blob,
    p_formattet_excel_blob out blob
) is ------------------------------------------------ 
-- Purpose:           Removes formatting from an Excel document
-- Input/Output:      p_excel_blob: BLOB file with formattet Excel
--                    p_formatted_excel: BLOB file with Exceldocument where cell-formatting is removed
-- Changes:           1.0 2020-05-02 PSP: Created (HALO 3.1)  JIRA HAL-90
------------------------------------------------  
    ------------------------------------------------ 

    l_api_url       varchar2(1000) := gom_get_common_profile_value(
        parameter => 'Data Loader',
        key       => 'Excel formatter API'
    );
    l_response      clob;
    l_presignedurl  varchar2(4000);
    l_filename      varchar2(100) := gom_format_excel_seq.nextval || '.xlsx';
    l_processed_url varchar2(4000);
    l_processfolder varchar2(1000) := 'Excelformatter/';
begin
    if
        l_api_url is not null
        and p_excel_blob is not null
    then
        gom_write_log('INFO: GOM_FORMAT_EXCEL - Loading file');    
        -- Upload to S3 and make presigned URL
        gom_upload_s3_object_blob(
            p_blobfile => p_excel_blob,
            p_filename => l_filename,
            p_folder   => l_processfolder
        );
        l_presignedurl := gom_s3_presigned_url(p_object => l_processfolder || l_filename);
        apex_web_service.g_request_headers.delete();
        
        /* Set Content Type */
        apex_web_service.g_request_headers(1).name := 'Content-Type';
        
        /* Set Webservice Response Output */
        apex_web_service.g_request_headers(1).value := 'application/octet-stream';
        
        -- REST call

        l_response := apex_web_service.make_rest_request(
            p_url         => l_api_url,
            p_body        => '{"url":'
                      || l_presignedurl
                      || '}',
            p_http_method => 'POST'
        );   
        
        -- Read response from webservice
        if l_response is not null then
            gom_write_log('INFO: GOM_FORMAT_EXCEL Processing response from formatter.: ' || l_response);
            select
                jt.url
            into l_processed_url
            from
                (
                    json_table ( l_response format json, '$'
                        columns (
                            url varchar2 ( 4000 ) path '$."url"' default '' on error
                        )
                    )
                as jt ); 
            -- Download the formatted document
            if l_processed_url is not null then
                gom_write_log('INFO: GOM_FORMAT_EXCEL Downloading formatted doc.: ' || l_processed_url);
                p_formattet_excel_blob := gom_download_url_object_blob(l_processed_url);
                gom_write_log('INFO: Downloaded! URL: ' || l_processed_url);
            else
                gom_write_log('ERROR: GOM_FORMAT_EXCEL: Response from formatter: ' || l_response);
            end if;

        end if;

        gom_write_log('INFO: GOM_FORMAT_EXCEL: Presigned url: '
                      || l_presignedurl
                      || '. Response from webservice: '
                      || l_response
                      || '. Size of Excel document: ' || dbms_lob.getlength(p_formattet_excel_blob));

    else
        -- Formatter not configured - just return unformatted document
        p_formattet_excel_blob := p_excel_blob;
        gom_write_log('ERROR: GOM_FORMAT_EXCEL: Formatter not configured - returning raw document');
    end if;
exception
    when others then
        gom_write_log('ERROR: GOM_FORMAT_EXCEL: '
                      || sqlerrm
                      || '. Processed URL: ' || l_response);
end;
/

