-- liquibase formatted sql
-- changeset HALO:1764246522441 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_send_notification_to_api.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_send_notification_to_api.sql:null:c01baac07d94d4e923d72a50f071644a01ceae55:create

create or replace procedure halo.gom_send_notification_to_api (
    p_wf_task_instance_id in number
) is 
/* 
------------------------------------------------  
Purpose:           This automation calls an API to Send notification with user questions from HALO to Vigilance:
1. Build json including attachments 
2. Call endpoint (defined in System switch: Device intake API > URL) and pass json as request body 
3. Update the workflow history of the record and complete the step 
4. On errors: Stop, and flag the workflow step. Details are written to the workflow history 
Input/Output:      p_wf_task_instance_id: Task instance to complete
-- Changes:        1.0 2022-11-01 Ajay Jain: Created  HLP-2436 Send "notification with user questions" from HALO to Vigilance
--				   1.0 2022-11-18 Ajay Jain: HLP-2436 changes made to find the id for PSR/Trend/SAE records
------------------------------------------------  
*/
    l_master_id        number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_parent_master_id number;
    l_revision         number;
    l_mir              xmltype;
    l_xml_doc          clob;
    l_key              varchar2(4000);
    l_master_folder    varchar2(1000) := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                                      || '/'
                                      || get_unique_key(l_master_id)
                                      || '/';
    l_requestbody      clob;
    l_xapikey          varchar2(1000) := gom_decrypt(gom_get_common_profile_value('SEND_NOTIFICATION_API', 'API_KEY'));
    l_api              varchar2(1000) := gom_get_common_profile_value('SEND_NOTIFICATION_API', 'API_URL');
    l_app_id           varchar2(1000) := gom_get_common_profile_value('SEND_NOTIFICATION_API', 'X-App-Id');
    l_id               varchar2(1000);
    l_title            varchar2(1000) := gom_get_common_profile_value('SEND_NOTIFICATION_API', 'title');
    l_resource         varchar2(1000) := gom_get_common_profile_value('SEND_NOTIFICATION_API', 'resource');
    l_response         clob;
    l_count_master_id  number;
    l_master_contents  clob;
begin 
    --------------------
    -- 1. Get the id, version and body
    --------------------
    dbms_lob.createtemporary(l_xml_doc, false);
    dbms_lob.createtemporary(l_response, false);
    dbms_lob.createtemporary(l_master_contents, false);
    dbms_lob.createtemporary(l_requestbody, false);
    l_xml_doc := gom_download_url_object_clob(l_key);
    begin
        select
            nca_ref_num
        into l_id
        from
            mir_admin_info     c,
            gom_process_master m,
            gom_process_master p
        where
                m.master_parent_id = p.master_id
            and p.master_id = c.master_id
            and p.revision = c.revision
            and p.current_revision = 1
            and m.master_id = l_master_id;

    exception
        when no_data_found then
            l_id := null;
    end;

    if l_id is null then
        select
            p.master_title
        into l_id
        from
            gom_process_master m,
            gom_process_master p
        where
                m.master_parent_id = p.master_id
            and p.current_revision = 1
            and m.current_revision = 1
            and m.master_id = l_master_id;

    end if;

    select
        gp.revision
    into l_revision
    from
        gom_process_master gm,
        gom_process_master gp
    where
            gm.master_id = l_master_id
        and gm.master_parent_id = gp.master_id
        and gp.current_revision = 1
        and gm.current_revision = 1;

    select
        master_contents
    into l_master_contents
    from
        gom_process_master
    where
        master_id = l_master_id;
    --------------------
    -- 2. Build json including attachments and MIR XML
    --------------------
    begin
        select
            json_object(
                'notifications' value json_arrayagg(
                    json_object(
                        'target' value
                            json_object(
                                'resource' value l_resource,
                                'id' value l_id,
                                'version' value l_revision
                            ),
                                'notification' value
                            json_object(
                                'title' value l_title,
                                'body' value l_master_contents
                            returning clob)
                    returning clob)
                returning clob)
            returning clob)
        into l_requestbody
        from
            dual;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Unable to prepare the MIR file for export' || sqlerrm,
                p_pending_jobs => 0
            );

            return;
    end;
    --------------------
    -- 3. Rest call to Device intake
    --------------------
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
                p_notes        => 'Failed to forward the MIR to source API.'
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
                p_notes        => 'Failed to forward the MIR to source API.'
                           || utl_http.get_detailed_sqlerrm
                           || sqlerrm,
                p_pending_jobs => 0
            );

            return;
    end;
    -- Update the workflow history
    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 0,
        p_notes        => 'MIR file successfully generated and passed on to the source API.',
        p_pending_jobs => 0
    );  
    -- Complete workflow step
    gom_complete_wf_step(p_wf_task_instance_id, current_date);
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'The MIR export failed for unexpected reasons'
                       || utl_http.get_detailed_sqlerrm
                       || sqlerrm,
            p_pending_jobs => 0
        );
end gom_send_notification_to_api;
/

