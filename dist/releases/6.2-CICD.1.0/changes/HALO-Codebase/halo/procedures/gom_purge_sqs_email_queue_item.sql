-- liquibase formatted sql
-- changeset HALO:1764324949934 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_purge_sqs_email_queue_item.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_purge_sqs_email_queue_item.sql:null:3ab08a7e616bb2a3bd4cc10a9e2563c921f2ce5a:create

create or replace procedure halo.gom_purge_sqs_email_queue_item (
    p_handle in varchar2
) is ------------------------------------------------ 
-- Purpose:           This procedure delete an SQS message 
-- Input/Output:      p_handle: Handle of the SQS message 
-- Changes:            1.0 2020-06-21 PSP: Created 
--                     1.1 2022-04-10 PSP: Added API KEY
------------------------------------------------  
    v_url      varchar2(1000);
    l_response clob;
    v_apikey   varchar2(1000);
begin    
 
    -- Get http header attribute values 
    v_url := gom_get_common_profile_value('SQS Email purger', 'URL')
             || '/?ReceiptHandle='
             || apex_util.url_encode(p_handle);

    v_apikey := gom_decrypt(gom_get_common_profile_value('SQS', 'API KEY'));
    if v_url is not null then
        apex_web_service.g_request_headers.delete();
        apex_web_service.g_request_headers(1).name := 'x-api-key';
        apex_web_service.g_request_headers(1).value := v_apikey;
        l_response := apex_web_service.make_rest_request(
            p_url         => v_url,
            p_http_method => 'DELETE'
        );
        gom_write_log('INFO: GOM_PURGE_SQS_EMAIL_QUEUE_ITEM ' || l_response);
    end if;

end;
/

