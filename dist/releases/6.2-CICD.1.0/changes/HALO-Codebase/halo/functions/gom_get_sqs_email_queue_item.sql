-- liquibase formatted sql
-- changeset HALO:1764324126214 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_sqs_email_queue_item.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_sqs_email_queue_item.sql:null:8b9e1c584c1fb88dbaaedb1f03d50fc609ce0c64:create

create or replace function halo.gom_get_sqs_email_queue_item return clob is 
------------------------------------------------ 
-- Purpose:            Returns the next SQS queue item 
-- Input/Output:       Return the json representation of the received email. 
-- Version:            1.0, 2020-06-21 PSP, Created 
--                     1.1, 2022-03-17 PSP, Added visibility timeout
--                     1.2 2022-04-10 PSP: Added API KEY. Added null return if no url is present.
--                     1.3 2024-01-15 AJ: Error handeling changed.
------------------------------------------------ 
    v_url      varchar2(1000);
    l_response clob;
    v_apikey   varchar2(1000);
begin 
  
  -- Get QUEUE URL
    v_url := gom_get_common_profile_value('SQS Email receiver', 'URL');
    v_apikey := gom_decrypt(gom_get_common_profile_value('SQS', 'API KEY'));
    if v_url is not null then
        apex_web_service.g_request_headers.delete();
        
        /* Set Content Type */
        apex_web_service.g_request_headers(1).name := 'Content-Type';
        apex_web_service.g_request_headers(1).value := 'application/json; charset=UTF-8';
        apex_web_service.g_request_headers(2).name := 'x-api-key';
        apex_web_service.g_request_headers(2).value := v_apikey;
        l_response := apex_web_service.make_rest_request(
            p_url         => v_url,
            p_http_method => 'GET'
        );
        return l_response;
    end if;

    return null;
exception
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_SQS_EMAIL_QUEUE_ITEM', 4,
                                 'ERROR: GOM_GET_SQS_EMAIL_QUEUE_ITEM: Unable to retrieve from queue - ' || sqlerrm);

        return null;
end;
/

