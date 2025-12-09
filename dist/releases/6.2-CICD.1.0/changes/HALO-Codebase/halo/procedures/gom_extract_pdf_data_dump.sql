-- liquibase formatted sql
-- changeset HALO:1764246484926 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_extract_pdf_data_dump.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_extract_pdf_data_dump.sql:null:360e0145d2381543a5697487f8ee073c254c584f:create

create or replace procedure halo.gom_extract_pdf_data_dump (
    p_wf_task_instance_id in number
) as

------------------------------------------------  
-- Purpose:           This procedure push all non-primary documents for data extraction and save the returned json into gom_attachment.related_narrative.
-- Input/Output:       
-- Changes:            1.0 2023-01-13, Created   JIRA-HLP-3398
--                     2.0, 2023-01-17 psp, updated task completion to use generic setup. Removed error raise request (errors are handled by automation framework)              
--                     3.0, 2023-01-28 psp, updated the v_count (rowcount does not work on a cursor until all rows are retrieved) https://insife.atlassian.net/browse/HLP-3409
------------------------------------------------   

    l_master_id               number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_id                      gom_attachment.id%type := null;
    l_object_store_ref_key    gom_attachment.object_store_ref_key%type;
    l_api                     varchar2(1000) := gom_get_common_profile_value('PDF Extract', 'URL');
    l_requestbody             clob;
    l_response                clob;
    pdf_signed_url            varchar2(2000) := '';
    extract_exp exception;
    v_count                   number := 0;
    v_errorstring             varchar2(4000);
    l_wf_task_instance_taskid gom_wf_task_instance.wf_task_instance_taskid%type;
    l_nexttask_id             number;
    cursor attachment_doc is
    select
        id,
        object_store_ref_key
    from
        gom_attachment
    where
            master_id = l_master_id
        and nvl(is_primary, 0) = 0
        and upper(object_store_ref_key) like '%.PDF';

begin
    select
        count(1)
    into v_count
    from
        gom_attachment
    where
            master_id = l_master_id
        and nvl(is_primary, 0) = 0
        and upper(object_store_ref_key) like '%.PDF';

    if v_count = 0 then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 0,
            p_notes        => 'INFO: There is no non primary PDF to extract data.' || l_master_id,
            p_pending_jobs => 0
        );

    else
        for i in attachment_doc loop
            l_id := i.id;
            l_object_store_ref_key := i.object_store_ref_key;
            if l_api is null then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 1,
                    p_notes        => 'ERROR: Configuration missing.Could not find target API for pdf extraction' || l_master_id,
                    p_pending_jobs => 0
                );

                v_errorstring := 'ERROR: Configuration missing.Could not find target API for pdf extraction'
                                 || l_master_id
                                 || '. p_wf_task_instance_id:'
                                 || p_wf_task_instance_id
                                 || '.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA_DUMP', 'GOM_EXTRACT_PDF_DATA_DUMP', 4,
                                         v_errorstring);
                return;
            end if;

  -- pdf_signed_url := GOM_GET_COMMON_PROFILE_VALUE('PDF_EXTRACTION', 'PRIMARY0');
            pdf_signed_url := gom_s3_presigned_url(l_object_store_ref_key);
            begin
                select
                    json_object(
                        'presigned_url' value pdf_signed_url
                    format json)
                into l_requestbody
                from
                    dual;

            exception
                when others then
                    gom_update_task_notes(
                        p_instance_id  => p_wf_task_instance_id,
                        p_flag         => 1,
                        p_notes        => 'ERROR: Unable to prepare API request with pre signed url.',
                        p_pending_jobs => 0
                    );

                    v_errorstring := 'ERROR: Unable to prepare API request with pre signed url.'
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace();

                    halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA_DUMP', 'GOM_EXTRACT_PDF_DATA_DUMP', 4,
                                             v_errorstring);
                --RAISE extract_exp;
                    return;
            end;

            apex_web_service.g_request_headers.delete();
            apex_web_service.g_request_headers(1).name := 'Content-Type';
            apex_web_service.g_request_headers(1).value := 'application/json';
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
                        p_notes        => 'ERROR: Failed to send PDF for extraction.',
                        p_pending_jobs => 0
                    );

                    v_errorstring := 'ERROR: Failed to send PDF for extraction. JSON REQUEST:'
                                     || l_requestbody
                                     || chr(13)
                                     || chr(10)
                                     || 'JSON RESPONSE:'
                                     || l_response
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace();

                    halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA_DUMP', 'GOM_EXTRACT_PDF_DATA_DUMP', 4,
                                             v_errorstring);
                    raise extract_exp;
                end if;

            exception
                when others then
                    gom_update_task_notes(
                        p_instance_id  => p_wf_task_instance_id,
                        p_flag         => 1,
                        p_notes        => 'ERROR: Failed to send PDF for extraction.',
                        p_pending_jobs => 0
                    );

                    v_errorstring := 'ERROR: Failed to send PDF for extraction.'
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace();

                    halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA_DUMP', 'GOM_EXTRACT_PDF_DATA_DUMP', 4,
                                             v_errorstring);
                    raise extract_exp;
            end;

            begin
                update gom_attachment
                set
                    related_narrative = l_response
                where
                    id = l_id;

            exception
                when others then
                    gom_update_task_notes(
                        p_instance_id  => p_wf_task_instance_id,
                        p_flag         => 1,
                        p_notes        => 'ERROR: Failed to update in Gom_Attachment.',
                        p_pending_jobs => 0
                    );

                    v_errorstring := 'ERROR: Failed to update in Gom_Attachment.'
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace();

                    halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA_DUMP', 'GOM_EXTRACT_PDF_DATA_DUMP', 4,
                                             v_errorstring);
                    raise extract_exp;
            end;

            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'SUCCESSFUL',
                p_pending_jobs => 0
            );

            v_errorstring := 'SUCCESSFUL for master_id: '
                             || l_master_id
                             || '. p_wf_task_instance_id:'
                             || p_wf_task_instance_id
                             || '.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA_DUMP', 'GOM_EXTRACT_PDF_DATA_DUMP', 2,
                                     v_errorstring);
        end loop;
    end if;

    begin
        gom_complete_wf_step_bot(p_wf_task_instance_id);
    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'ERROR: Could not get next workflow task id.',
                p_pending_jobs => 0
            );

            v_errorstring := 'ERROR: Could not get next workflow task id.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA_DUMP', 'GOM_EXTRACT_PDF_DATA_DUMP', 4,
                                     v_errorstring);
            return;
    end;

exception
    when extract_exp then
        halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA_DUMP', 'GOM_EXTRACT_PDF_DATA_DUMP', 4,
                                 'Exception block in the end');
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'ERROR: Unexpected error PDF for extraction.',
            p_pending_jobs => 0
        );

        v_errorstring := 'ERROR: Unexpected error PDF for extraction.'
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace();

        halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA_DUMP', 'GOM_EXTRACT_PDF_DATA_DUMP', 4,
                                 v_errorstring);
end;
/

