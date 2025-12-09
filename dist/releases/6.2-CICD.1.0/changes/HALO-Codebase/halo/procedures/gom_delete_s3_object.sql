-- liquibase formatted sql
-- changeset HALO:1764324923926 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_delete_s3_object.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_delete_s3_object.sql:null:36668172dbc98dde9b3dd769f5d543f7b17046ed:create

create or replace procedure halo.gom_delete_s3_object (
    p_object_key in varchar2,
    p_bucket     in varchar2 default null
) is ------------------------------------------------ 
-- Purpose:           This procedure deletes an S3 upload 
-- Input/Output:      s_object_key: The AWS key of the object to delete 
-- Changes:            1.0 2020-05-02 PSP: Created (HALO 2.2) 
--                     2.0, 2020-09-05 PSP: Added custom bucket support - HALO 2.3
------------------------------------------------  
    v_request    utl_http.req;
    v_response   utl_http.resp;
    v_key        varchar2(4000);
    l_url        varchar2(4000);
    l_walletpath varchar2(1000);
    l_bucket     varchar2(1000);
begin
    if p_object_key is not null then 
 
    -- Encode filename (e.g. replace blank spaces) 
        v_key := aws_url_encode(p_object_key); 
    
    -- Get default bucket if nothing is specified
        if p_bucket is null then
            l_bucket := gom_get_common_profile_value('S3 Integration', 'S3_BUCKETNAME');
        else
            l_bucket := p_bucket;
        end if;
        
     
    -- Get http header attribute values 
        l_url := gom_get_common_profile_value('S3 Integration', 'S3_HOST')
                 || '/'
                 || l_bucket
                 || '/'
                 || v_key; 
    
    -- Set Oracle wallet 
        l_walletpath := gom_get_common_profile_value('Oracle Wallet', 'Path');
        if l_walletpath is not null then
            utl_http.set_wallet(l_walletpath);
        else
            gom_write_log('ERROR: GOM_DELETE_S3_OBJECT: Oracle Wallet - Path not configured in Common application parameters. Webservice call may fail if using HTTPs.'
            );
        end if; 
 
    -- Make http webservice call 
        v_request := utl_http.begin_request(l_url, 'DELETE', 'HTTP/1.1');
        utl_http.set_header(v_request, 'Content-Type', 'text/xml; charset=UTF-8');   
   
     
    -- Write the object as a stream (to support large objects) 
        begin
            v_response := utl_http.get_response(v_request);
        exception
            when utl_http.end_of_body then
                utl_http.end_response(v_response);
                utl_http.end_request(v_request);
        end;

        gom_write_log('INFO: Deletion of '
                      || v_key
                      || ' completed. '
                      || v_response.reason_phrase
                      || ' ' || v_response.status_code);

        utl_http.end_response(v_response);
        utl_http.end_request(v_request);
    else
        raise_application_error(-20001, 'Something went wrong in the deletion of '
                                        || v_key
                                        || '. '
                                        || v_response.reason_phrase
                                        || ' '
                                        || v_response.status_code);
    end if;
end;
/

