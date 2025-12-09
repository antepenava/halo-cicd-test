-- liquibase formatted sql
-- changeset HALO:1764324916607 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_config_migration_call.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_config_migration_call.sql:null:7c3d2d2ea08fe174a116307c69965e2f3eb57cad:create

create or replace procedure halo.gom_config_migration_call as 
--call api to get json response from source enviroment
--use json response to insert json with import package

    l_api      varchar2(1000) := 'https://halodev.insife.cloud/ords/halo/config migration/gom_lv_export';
    l_response clob;
    l_body     clob;
begin
    apex_web_service.g_request_headers.delete();
    apex_web_service.g_request_headers(1).name := 'P_LV_REFID';
    apex_web_service.g_request_headers(1).value := 104;
    apex_web_service.g_request_headers(2).name := 'User-Agent';
    apex_web_service.g_request_headers(2).value := 'Mozilla/5.0';
    l_response := apex_web_service.make_rest_request(
        p_url         => l_api,
        p_body        => null,
        p_http_method => 'POST'
    );

    l_body := l_response;
    gom_import_config.gom_lv_data_import(l_body);
end gom_config_migration_call;
/

