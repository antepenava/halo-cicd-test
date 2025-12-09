-- liquibase formatted sql
-- changeset HALO:1764246562791 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\treegrid_referential_api_call.sql
-- sqlcl_snapshot src/database/halo/procedures/treegrid_referential_api_call.sql:null:7ed055ed215ca2b096127c14beff89b25ca56e6d:create

create or replace procedure halo.treegrid_referential_api_call (
    p_parent_id         in varchar2,
    p_whodd_version     in varchar2,
    p_lang_code         in varchar2,
    p_tenant_id         in varchar2,
    p_selection_type_in in varchar2,
    p_xml_response_out  out clob
) is

    l_url_base varchar2(4000);
    l_full_url varchar2(4000);
    x_api_key  varchar2(1000);
    l_response clob;
begin
    select
        lv_charval2
    into l_url_base
    from
        gom_lv
    where
            lv_refid = 45
        and lv_charval1 = 'Core config'
        and lv_charval3 = 'BASE_URL';

    x_api_key := gom_decrypt(gom_get_common_profile_value('Treegrid key', 'API_KEY'));
    l_full_url := l_url_base
                  || '/ords/halo/treegriddata/fetchwhodddetail'
                  || '?parentId='
                  || utl_url.escape(p_parent_id)
                  || '&whoddVersion='
                  || utl_url.escape(p_whodd_version)
                  || '&langCode='
                  || utl_url.escape(p_lang_code)
                  || '&tenantId='
                  || utl_url.escape(p_tenant_id)
                  || '&selectionType='
                  || utl_url.escape(p_selection_type_in);

    apex_web_service.g_request_headers.delete;
    apex_web_service.g_request_headers(1).name := 'Authorization';
    apex_web_service.g_request_headers(1).value := x_api_key;
    apex_web_service.g_request_headers(2).name := 'User-Agent';
    apex_web_service.g_request_headers(2).value := 'Mozilla/5.0';
    apex_web_service.g_request_headers(3).name := 'Accept';
    apex_web_service.g_request_headers(3).value := 'application/xml';
    l_response := apex_web_service.make_rest_request(
        p_url         => l_full_url,
        p_http_method => 'GET'
    );
    p_xml_response_out := l_response;
exception
    when others then
        halo_db_logger.write_log('API',
                                 'HALO',
                                 null,
                                 'TREEGRID_REFERENTIAL_API_CALL',
                                 4,
                                 ' EXCEPTION: '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace());
end;
/

