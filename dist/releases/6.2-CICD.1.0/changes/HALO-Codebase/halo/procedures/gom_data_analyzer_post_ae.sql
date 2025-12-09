-- liquibase formatted sql
-- changeset HALO:1764324919555 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_data_analyzer_post_ae.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_data_analyzer_post_ae.sql:null:413ac780cc08fbadfe172897f84e4f663d23dc56:create

create or replace procedure halo.gom_data_analyzer_post_ae (
    p_json     in clob,
    p_response out clob
) is 
------------------------------------------------ 
-- Purpose:            Sends a JSON ADR form (basic intake form, page 151) to the AE Data analyzer endpoint
-- Input/Output:        
-- Version:            1.0, 19-May-2021
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
-- Build the URL structure
    l_url      varchar2(1000) := gom_get_common_profile_value(
        parameter => 'Data analyzer ADR',
        key       => 'URL'
    )
                            || '?customer_id='
                            || gom_get_common_profile_value(
        parameter => 'Data analyzer ADR',
        key       => 'Customer ID'
    )
                            || '&token='
                            || gom_decrypt(gom_get_common_profile_value(
        parameter => 'Data analyzer ADR',
        key       => 'API Key'
    ));
    l_response clob;
begin
    -- Clear any existing headers
    apex_web_service.g_request_headers.delete();
 
    -- Make request (POST)
    l_response := apex_web_service.make_rest_request(
        p_url         => l_url,
        p_body        => p_json,
        p_http_method => 'POST'
    );

    p_response := l_response;
exception
    when others then
        gom_write_log('GOM_DATA_ANALYZER_POST_AE: Unexpected error '
                      || sqlerrm
                      || '. Make sure to configure AE Data analyzer switches in System configuration > Data analyzer ADR. Endpoint response: ' || l_response
                      );
end;
/

