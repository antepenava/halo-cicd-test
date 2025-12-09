-- liquibase formatted sql
-- changeset HALO:1764246491909 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_hv_send_sae_status_to_api_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_hv_send_sae_status_to_api_bot.sql:null:918b672257be7ed973c2214fa2ea5c070a84e5ad:create

create or replace procedure halo.gom_hv_send_sae_status_to_api_bot (
    p_wf_task_instance_id in number
) is 
/* 
------------------------------------------------  
Purpose: This automation updates sets HV status fields and calls an API to send status updates from HALO to Vigilance HUB:
Input/Output:      p_wf_task_instance_id: Task instance to complete
-- Changes:        1.0 2024-04-03 JD: Created CUST-172
--                 2.0 2025-07-08 JD HLP-13780 MHRA Bloods Backport 
------------------------------------------------  
*/
    l_master_id            number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_master_type          number;
    l_child_unique_id      number;
    l_event_type           number;  -- 1 = SAE / 2 = SAR
    l_report_type          number; -- 1 = Incident / 2 = Footnote
    l_target_page_id       number;  -- 5040 = SAE / 5041 = SAR
    l_requestbody          clob;
    l_xapikey              varchar2(1000);-- := GOM_DECRYPT(GOM_GET_COMMON_PROFILE_VALUE('SEND_FOOTNOTE_API', 'API_KEY')); 
    l_api                  varchar2(1000);-- := GOM_GET_COMMON_PROFILE_VALUE('SEND_FOOTNOTE_API', 'API_URL'); 
    l_app_id               varchar2(1000);-- := GOM_GET_COMMON_PROFILE_VALUE('SEND_FOOTNOTE_API', 'X-App-Id'); 
    l_response             clob;
    l_hv_master_id         number;
    l_hv_revision          number;
    l_footnote_wf_id       number := gom_get_common_profile_value('Haemovigilance', 'Footnote Workflow ID');
    l_sae_wf_id            number := gom_get_common_profile_value('Haemovigilance', 'SAE Workflow ID');
    l_sar_wf_id            number := gom_get_common_profile_value('Haemovigilance', 'SAR Workflow ID');
    l_excluded             number;
    l_cur_regulator_status varchar2(255);
    l_cur_reporter_status  varchar2(255);
    l_new_regulator_status varchar2(255);
    l_new_reporter_status  varchar2(255);
    l_report_status        varchar2(255);
    l_confirmation         number;
    l_wf_step              varchar2(255);
    l_count                number;
    l_send_update          number := 0;
    l_complete_step        number := 0;
begin
    dbms_lob.createtemporary(l_response, false);
    dbms_lob.createtemporary(l_requestbody, false);

    /*check report type (footnote or incident)*/
    begin
        select
            case
                when master_wf_id = l_footnote_wf_id then
                    2
                when master_wf_id in ( l_sae_wf_id, l_sar_wf_id ) then
                    1
            end,
            case
                when master_wf_id = l_footnote_wf_id then
                    master_parent_id
                when master_wf_id in ( l_sae_wf_id, l_sar_wf_id ) then
                    master_id
            end,
            master_type
        into
            l_report_type,
            l_hv_master_id,
            l_master_type
        from
            gom_process_master
        where
                master_id = l_master_id
            and current_revision = 1;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Unable to define report type.' || sqlerrm,
                p_pending_jobs => 0
            );

            return;
    end;

    /*check event type (SAE or SAR)*/
    begin
        select
            case
                when master_wf_id = l_sae_wf_id then
                    1
                when master_wf_id = l_sar_wf_id then
                    2
            end
        into l_event_type
        from
            gom_process_master
        where
                master_id = l_hv_master_id
            and current_revision = 1;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Unable to define event type' || sqlerrm,
                p_pending_jobs => 0
            );

            return;
    end;  

    /*get API details and set target page (for SAE or SAR)*/
    if l_event_type = 1 then --SAE
        l_xapikey := gom_get_common_profile_value('SEND_HV_SAE_UPDATES_API', 'API_KEY'); --GOM_DECRYPT(GOM_GET_COMMON_PROFILE_VALUE('SEND_HV_SAE_UPDATES_API', 'API_KEY')); 
        l_api := gom_get_common_profile_value('SEND_HV_SAE_UPDATES_API', 'API_URL');
        l_app_id := gom_get_common_profile_value('SEND_HV_SAE_UPDATES_API', 'X-App-Id');
        l_target_page_id := 5040;
    elsif l_event_type = 2 then --SAR
        l_xapikey := gom_get_common_profile_value('SEND_HV_SAR_UPDATES_API', 'API_KEY'); --GOM_DECRYPT(GOM_GET_COMMON_PROFILE_VALUE('SEND_HV_SAR_UPDATES_API', 'API_KEY')); 
        l_api := gom_get_common_profile_value('SEND_HV_SAR_UPDATES_API', 'API_URL');
        l_app_id := gom_get_common_profile_value('SEND_HV_SAR_UPDATES_API', 'X-App-Id');
        l_target_page_id := 5041;
    else
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Unknown event type' || sqlerrm,
            p_pending_jobs => 0
        );

        return;
    end if;

	/*retrieve current status*/
    select
        nvl(c.child_num_7, 0), --excluded
        c.child_char255_12, --cur_regulator_status
        c.child_char255_13, --cur_reporter_status
        decode(c.child_date_2, null, 'Notification', 'Confirmation'), --report_status / maybe use eventConfirmed / reactionConfirmed (CHILD_NUM_20)
        gom_wf_task_name(gom_wf_current_task_inst_id(l_hv_master_id)),
        c.child_unique_id,
        m.revision
    into
        l_excluded,
        l_cur_regulator_status,
        l_cur_reporter_status,
        l_report_status,
        l_wf_step,
        l_child_unique_id,
        l_hv_revision
    from
        gom_process_master m,
        gom_process_child  c
    where
            m.master_id = l_hv_master_id
        and m.current_revision = 1
        and m.master_id = c.child_id (+)
        and m.revision = c.child_revision (+)
        and c.page_id (+) = l_target_page_id;

	/*calculate new status*/
    if l_report_type = 2 then --footnote

        select
            count(1)
        into l_count
        from
            view_master_types
        where
                type_id = l_master_type
            and wf_id = l_footnote_wf_id
            and upper(type) = 'REQUEST FOR FOOTNOTE';

        if l_count > 0 then
            l_new_reporter_status := 'Footnote required';
            l_new_regulator_status := nvl(l_cur_regulator_status, 'Pending MHRA review');
            l_send_update := 1;
            l_complete_step := 1;
        end if;

    elsif l_report_type = 1 then --SAR / SAE

        if l_wf_step = 'Intake' then
            if l_hv_revision > 1 then
                if
                    l_excluded = 1
                    and ( l_cur_regulator_status is null
                          or l_cur_regulator_status <> 'Excluded' )
                then
                    l_new_reporter_status := 'No Action';
                    l_new_regulator_status := 'Excluded';
                    l_send_update := 1;
                elsif
                    l_report_status = 'Notification'
                    and ( l_cur_regulator_status is null
                          or l_cur_regulator_status <> 'Review pending' )
                    and l_excluded = 0
                then
                    l_new_reporter_status := 'No Action';
                    l_new_regulator_status := 'Review pending';
                    l_send_update := 1;
                end if;
            end if;

            l_complete_step := 2;
        elsif l_wf_step = 'Request confirmation report'
        or l_wf_step = 'Update MHRA status' then
            if
                l_excluded = 1
                and ( l_cur_regulator_status is null
                      or l_cur_regulator_status <> 'Excluded' )
            then
                l_new_reporter_status := 'No Action';
                l_new_regulator_status := 'Excluded';
                l_send_update := 1;
            elsif
                l_event_type = 1
                and l_report_status <> 'Confirmation'
                and l_excluded = 0
            then --SAE (not yet confirmed)

                l_new_reporter_status := 'Submit Confirmation';
                l_new_regulator_status := 'Confirmation required';
                l_send_update := 1;
            elsif
                l_event_type = 2
                and l_report_status <> 'Confirmation'
                and l_excluded = 0
            then --SAR (not yet confirmed)

                l_new_reporter_status := 'No Action';
                l_new_regulator_status := 'Confirmation required';
                l_send_update := 1;
            end if;

            l_complete_step := 1;
        elsif l_wf_step = 'Assessment' then
            if
                l_excluded = 1
                and ( l_cur_regulator_status is null
                      or l_cur_regulator_status <> 'Excluded' )
            then
                l_new_reporter_status := 'No Action';
                l_new_regulator_status := 'Excluded';
                l_send_update := 1;
            elsif
                l_report_status = 'Confirmation'
                and ( l_cur_regulator_status is null
                      or l_cur_regulator_status <> 'Pending MHRA review' )
                and l_excluded = 0
            then
                l_new_reporter_status := 'No Action';
                l_new_regulator_status := 'Pending MHRA review';
                l_send_update := 1;
            end if;
        elsif l_wf_step = 'Close Report' then
            if
                l_excluded = 1
                and ( l_cur_regulator_status is null
                      or l_cur_regulator_status <> 'Excluded' )
            then
                l_new_reporter_status := 'No Action';
                l_new_regulator_status := 'Excluded';
                l_send_update := 1;
            elsif
                l_report_status = 'Confirmation'
                and ( l_cur_regulator_status is null
                      or l_cur_regulator_status <> 'Pending MHRA review' )
                and l_excluded = 0
            then
                l_new_reporter_status := 'No Action';
                l_new_regulator_status := 'Pending MHRA review';
                l_send_update := 1;
            end if;
        elsif l_wf_step = 'Send status update to reporter' then
            if
                l_excluded = 1
                and ( l_cur_regulator_status is null
                      or l_cur_regulator_status <> 'Excluded' )
            then
                l_new_reporter_status := 'No Action';
                l_new_regulator_status := 'Excluded';
                l_send_update := 1;

			--elsif l_report_status = 'Confirmation'  and (l_cur_regulator_status is null or l_cur_regulator_status <> 'Closed') then 
            elsif l_cur_regulator_status is null or l_cur_regulator_status <> 'Closed'
            and l_excluded = 0 then
                l_new_reporter_status := 'No Action';
                l_new_regulator_status := 'Closed';
                l_send_update := 1;
            end if;

            l_complete_step := 1;
        end if; --l_wf_step	
    end if; --l_report_type

	/*SEND UPDATE*/

    if l_send_update = 1 then 

		-- update child table
        update gom_process_child
        set
            child_char255_13 = l_new_reporter_status,
            child_char255_12 = l_new_regulator_status
        where
            child_unique_id = l_child_unique_id;

		--retrieve json
        begin
            select
                generate_halo_hv_json(l_hv_master_id)
            into l_requestbody
            from
                dual;

        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 1,
                    p_notes        => 'Unable to generate json for status update.' || sqlerrm,
                    p_pending_jobs => 0
                );

                return;
        end;

        gom_write_log('DEBUG: GOM_HV_SEND_SAE_STATUS_TO_API_BOT: ' || dbms_lob.substr(l_requestbody, 3500));
        gom_write_log('DEBUG: GOM_HV_SEND_SAE_STATUS_TO_API_BOT: API:'
                      || l_api
                      || ' - l_xApiKey:'
                      || l_xapikey
                      || ' - l_APP_ID:' || l_app_id);
		-- rest API call
        apex_web_service.g_request_headers.delete();
        apex_web_service.g_request_headers(1).name := 'Content-Type';
        apex_web_service.g_request_headers(1).value := 'application/json';
        apex_web_service.g_request_headers(2).name := 'Authorization';
        apex_web_service.g_request_headers(2).value := l_xapikey;
        apex_web_service.g_request_headers(3).name := 'X-App-Id';
        apex_web_service.g_request_headers(3).value := l_app_id;
        begin
            l_response := apex_web_service.make_rest_request(
                p_url         => l_api,
                p_body        => l_requestbody,
                p_http_method => 'POST'
            );

            if apex_web_service.g_status_code not in ( 200, 202 ) then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 1,
                    p_notes        => 'Failed to forward the status update to source API.'
                               || utl_http.get_detailed_sqlerrm
                               || sqlerrm
                               || l_response,
                    p_pending_jobs => 0
                );

                return;
            end if;

        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 1,
                    p_notes        => 'Failed to forward the status update to source API.'
                               || utl_http.get_detailed_sqlerrm
                               || sqlerrm,
                    p_pending_jobs => 0
                );

                return;
        end;

    end if;

	/*COMPLETE STEP*/

    if l_complete_step = 1 then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 0,
            p_notes        => 'HV Status Update processed.',
            p_pending_jobs => 0
        );      
		-- Complete workflow step
        gom_complete_wf_step(p_wf_task_instance_id, current_date);
    elsif l_complete_step = 2 then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 0,
            p_notes        => 'HV Status Update processed.',
            p_pending_jobs => 0
        );
    else
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'HV Status Update processed.',
            p_pending_jobs => 0
        );
    end if;

exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'The status update failed for unexpected reasons'
                       || utl_http.get_detailed_sqlerrm
                       || sqlerrm,
            p_pending_jobs => 0
        );
end gom_hv_send_sae_status_to_api_bot;
/

