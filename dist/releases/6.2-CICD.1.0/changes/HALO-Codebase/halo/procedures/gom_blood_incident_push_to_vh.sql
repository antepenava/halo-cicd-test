-- liquibase formatted sql
-- changeset HALO:1764324914325 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_blood_incident_push_to_vh.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_blood_incident_push_to_vh.sql:null:3ee90dae0d2b023d3c011b6198a602efc470cd53:create

create or replace procedure halo.gom_blood_incident_push_to_vh is 
/* 
------------------------------------------------  
Purpose: Procedure to send status updates for migrated Haemovigilance incidents to VigilanceHub
Input/Output:      none
-- Changes:        1.0 2025-07-08 JD HLP-13780 MHRA Bloods Backport 
------------------------------------------------  
*/
    l_sae_wf_id   number := gom_get_common_profile_value('Haemovigilance', 'SAE Workflow ID');
    l_sar_wf_id   number := gom_get_common_profile_value('Haemovigilance', 'SAR Workflow ID');
    l_sae_xapikey varchar2(1000) := gom_get_common_profile_value('SEND_HV_SAE_UPDATES_API', 'API_KEY');
    l_sae_api     varchar2(1000) := gom_get_common_profile_value('SEND_HV_SAE_UPDATES_API', 'API_URL');
    l_sae_app_id  varchar2(1000) := gom_get_common_profile_value('SEND_HV_SAE_UPDATES_API', 'X-App-Id');
    l_sar_xapikey varchar2(1000) := gom_get_common_profile_value('SEND_HV_SAR_UPDATES_API', 'API_KEY');
    l_sar_api     varchar2(1000) := gom_get_common_profile_value('SEND_HV_SAR_UPDATES_API', 'API_URL');
    l_sar_app_id  varchar2(1000) := gom_get_common_profile_value('SEND_HV_SAR_UPDATES_API', 'X-App-Id');
    l_requestbody clob;
    l_response    clob;
begin
    for z in (
        select
            gm.master_id,
            gm.revision,
            decode(gm.master_wf_id, l_sae_wf_id, 1, l_sar_wf_id, 2) event_type
        from
                 gom_process_master gm
            join gom_incident_import_log giil on giil.master_id = gm.master_id
        where
                gm.current_revision = 1
            and giil.master_type = 0
            and giil.is_migrated = 1
            and nvl(gm.master_deactivated, 0) = 0
            and gm.master_wf_id in ( l_sae_wf_id, l_sar_wf_id )
            and gm.master_title like 'Migrated Incident:%' --include migrated only
            and gm.master_status is null 
     --not processed yet
    ) loop

		/*generate status JSON*/
        begin
            select
                generate_halo_hv_json(z.master_id)
            into l_requestbody
            from
                dual;

        exception
            when others then
                gom_write_log('ERROR: HV_MIGRATION_STATUS - Failed generating JSON: ' || dbms_lob.substr(l_requestbody, 3500));
                return;
        end;	

		/*call SAE API Endpoint*/
        if z.event_type = 1 then
            apex_web_service.g_request_headers.delete();
            apex_web_service.g_request_headers(1).name := 'Content-Type';
            apex_web_service.g_request_headers(1).value := 'application/json';
            apex_web_service.g_request_headers(2).name := 'Authorization';
            apex_web_service.g_request_headers(2).value := l_sae_xapikey;
            apex_web_service.g_request_headers(3).name := 'X-App-Id';
            apex_web_service.g_request_headers(3).value := l_sae_app_id;
            begin
                l_response := apex_web_service.make_rest_request(
                    p_url         => l_sae_api,
                    p_body        => l_requestbody,
                    p_http_method => 'POST'
                );

                if apex_web_service.g_status_code not in ( 200, 202 ) then
                    gom_write_log('ERROR: HV_MIGRATION_STATUS - NEGATIVE RESPONSE:' || dbms_lob.substr(l_response, 3500));
                    return;
                else
					/*mark as processed*/
                    update gom_process_master
                    set
                        master_status = 1
                    where
                            master_id = z.master_id
                        and revision = z.revision;

                    commit;
                end if;

            exception
                when others then
                    gom_write_log('ERROR: HV_MIGRATION_STATUS - API call: ' || utl_http.get_detailed_sqlerrm);
                    return;
            end;	

		/*call SAR API Endpoint*/
        elsif z.event_type = 2 then
            apex_web_service.g_request_headers.delete();
            apex_web_service.g_request_headers(1).name := 'Content-Type';
            apex_web_service.g_request_headers(1).value := 'application/json';
            apex_web_service.g_request_headers(2).name := 'Authorization';
            apex_web_service.g_request_headers(2).value := l_sar_xapikey;
            apex_web_service.g_request_headers(3).name := 'X-App-Id';
            apex_web_service.g_request_headers(3).value := l_sar_app_id;
            begin
                l_response := apex_web_service.make_rest_request(
                    p_url         => l_sar_api,
                    p_body        => l_requestbody,
                    p_http_method => 'POST'
                );

                if apex_web_service.g_status_code not in ( 200, 202 ) then
                    gom_write_log('ERROR: HV_MIGRATION_STATUS - NEGATIVE RESPONSE:' || dbms_lob.substr(l_response, 3500));
                    return;
                else
					/*mark as processed*/
                    update gom_process_master
                    set
                        master_status = 1
                    where
                            master_id = z.master_id
                        and revision = z.revision;

                    commit;
                end if;

            exception
                when others then
                    gom_write_log('ERROR: HV_MIGRATION_STATUS - API call: ' || utl_http.get_detailed_sqlerrm);
                    return;
            end;

        end if; --event_type
    end loop;
exception
    when others then
        gom_write_log('ERROR: HV_MIGRATION_STATUS - Procedure: ' || utl_http.get_detailed_sqlerrm);
end;
/

