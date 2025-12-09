-- liquibase formatted sql
-- changeset HALO:1764246526205 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_submit_report_to_api.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_submit_report_to_api.sql:null:c72908c8dd39e08899ad813565854459ee2058ac:create

create or replace procedure halo.gom_submit_report_to_api (
    p_wf_task_instance_id in number
) is 
/* 
------------------------------------------------  
Purpose:           This automation calls an API to submit the generated reports with attachment in HALO: 

1. Build json including attachments 
2. Call endpoint (defined in System switch: Device intake API > URL) and pass json as request body 
3. Update the workflow history of the record and complete the step 
4. On errors: Stop, and flag the workflow step. Details are written to the workflow history 

Input/Output:      p_wf_task_instance_id: Task instance to complete
-- Changes:        1.0 2022-10-11 Ajay Jain: Created  HLP-2402
				   1.1 2022-10-26 Ajay Jain: Added new switched and json changed as per new specification  HLP-2402 
                   2.0 2022-11-10 PSP: Updated error handling to stop processing if not url is provided  
--				   2.1 2022-10-26 Ajay Jain: Added revision  HLP-2402 
--				   2.2 2022-11-14 Ajay Jain: Corrected json format for id field.  HLP-2402
--				   2.3 2022-11-18 Ajay Jain: HLP-2755 - Changed the query add parent revision to join
--				   2.4 2022-12-29 Ajay Jain: HLP-3305 - Changed the query to add revision for gom_orgentities to join
------------------------------------------------  
*/

    l_master_id        number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_parent_master_id number;
    l_revision         number := gom_current_prec_revision(l_master_id);
    l_mir              xmltype;
    l_xml_doc          clob;
    l_key              varchar2(4000);
    l_master_folder    varchar2(1000) := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                                      || '/'
                                      || get_unique_key(l_master_id)
                                      || '/';
    l_requestbody      clob;
    l_xapikey          varchar2(1000) := gom_decrypt(gom_get_common_profile_value('SUBMIT_REPORT_API', 'API_KEY'));
    l_api              varchar2(1000) := gom_get_common_profile_value('SUBMIT_REPORT_API', 'API_URL');
    l_app_id           varchar2(1000) := gom_get_common_profile_value('SUBMIT_REPORT_API', 'X-App-Id');
    l_id               varchar2(1000);
    l_title            varchar2(1000) := gom_get_common_profile_value('SUBMIT_REPORT_API', 'title');
    l_body             varchar2(1000) := gom_get_common_profile_value('SUBMIT_REPORT_API', 'body');
    l_reporttype       varchar2(1000) := gom_get_common_profile_value('SUBMIT_REPORT_API', 'reportType');
    l_reportworkflow   varchar2(1000) := gom_get_common_profile_value('SUBMIT_REPORT_API', 'reportWorkflow');
    l_response         clob;
    l_count_master_id  number;
begin 

    -- Make sure that an API url is provided - if not, the rest call fails maliciously bypassing normal exception handling!
    if l_api is null then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'API endpoint is not configured',
            p_pending_jobs => 0
        );

        return;
    end if;
    --------------------
    -- 1. Get the genrated XML for submission for the master id and revision
    --------------------

    begin
        select
            key
        into l_key
        from
            (
                select
                    gom_s3_presigned_url(xt."Key", 1) key
                from
                    gom_process_master,
                    xmltable ( xmlnamespaces ( default 'http://s3.amazonaws.com/doc/2006-03-01/' ),
                    'ListBucketResult/Contents'
                            passing ( sys.xmltype.createxml(gom_s3_listobjects(gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER'
                            )
                                                                               || '/'
                                                                               || get_unique_key(l_master_id, l_revision) || '/')) )
                        columns
                            "Key" varchar2(4000) path 'Key'
                    ) xt
                where
                    ( master_id = l_master_id )
                    and nvl(master_deactivated, 0) = 0
                    and ( instr(
                        upper(xt."Key"),
                        '.XML'
                    ) > 0 )
                    and current_revision = 1
                    and rownum = 1 -- Currently, we only support one file
            );

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Unable to download MIR file',
                p_pending_jobs => 0
            );

            return;
    end;

    dbms_lob.createtemporary(l_xml_doc, false);
    l_xml_doc := gom_download_url_object_clob(l_key);
    begin
        select
            go.sender_local_code
        into l_id
        from
            mir_contact_info_reporter mr,
            gom_process_master        gm,
            gom_process_master        gp,
            gom_orgentities           go,
            mir_reporter_details      md
        where
                gm.master_parent_id = gp.master_id
            and gm.current_revision = 1
            and gp.current_revision = 1
            and nvl(gp.master_deactivated, 0) = 0
            and gp.master_id = mr.master_id
            and gp.revision = mr.revision
            and mr.mir_contact_info_mfr_rep_details_id = md.mir_reporter_details_id
            and md.map_org_entities_id = go.orgentities_id
            and go.current_revision = 1
            and gm.master_id = l_master_id;

    exception
        when no_data_found then
            l_id := null;
    end;

    gom_write_log('INFO: GOM_SUBMIT_REPORT_TO_API: l_id to API' || l_id);
    --------------------
    -- 2. Build json including attachments and MIR XML
    --------------------
    begin
        select
            json_object(
                'envelope' value
                    json_object(
                        'receiverOrganisation' value
                            json_object(
                                'id' value l_id
                            )
                    returning clob),
                        'reportType' value l_reporttype,
                        'report' value l_xml_doc,
                        'reportWorkflow' value l_reportworkflow,
                        'notification' value
                    json_object(
                        'title' value l_title,
                        'body' value l_body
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
            gom_write_log('ERROR: GOM_SUBMIT_REPORT_TO_API: Response from API' || l_response);
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed to forward the MIR to source API.' || l_response,
                p_pending_jobs => 0
            );

            return;
        end if;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed to forward the MIR to source API.' || sqlerrm,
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
            p_notes        => 'The MIR export failed for unexpected reasons',
            p_pending_jobs => 0
        );

        gom_write_log('ERROR: GOM_SUBMIT_REPORT_TO_API: Unexpected error during sending the file to API' || sqlerrm);
end gom_submit_report_to_api;
/

