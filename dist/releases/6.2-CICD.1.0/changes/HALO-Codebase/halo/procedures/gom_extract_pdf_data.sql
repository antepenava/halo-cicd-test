-- liquibase formatted sql
-- changeset HALO:1764324930006 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_extract_pdf_data.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_extract_pdf_data.sql:null:3fbc14cbd200d673b2a49a13ebf1e15ec52e1979:create

create or replace procedure halo.gom_extract_pdf_data (
    p_wf_task_instance_id in number
) as

------------------------------------------------  
-- Purpose:           This procedure extracts pdf data and save the output in halo Gom_attachment.doc_case_json for primary document. 
-- Input/Output:       
-- Changes:            1.0 2023-01-13, Created   JIRA-HLP-3396
--                     2.0, 2023-01-17 psp, updated task completion to use generic setup. Removed error raise request (errors are handled by automation framework)              
--                                          Error handling update to work when no PDFs are attached                
------------------------------------------------   

    l_master_id               number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_id                      gom_attachment.id%type := null;
    l_object_store_ref_key    gom_attachment.object_store_ref_key%type;
    l_doc_case_json           gom_attachment.doc_case_json%type;
    l_filename                gom_attachment.filename%type;
    l_api                     varchar2(1000);
    l_api_pdf                 varchar2(1000) := 'http://ec2-52-213-38-88.eu-west-1.compute.amazonaws.com/api/pdfdata'; --GOM_GET_COMMON_PROFILE_VALUE('CLIENT_CASE_SUBMIT_API', 'MIR_API_URL'); 
    l_jsonapi                 varchar2(1000) := 'http://ec2-52-213-38-88.eu-west-1.compute.amazonaws.com/api/pdfdatar3'; --to push doc json to API
    l_requestbody             clob;
    l_response                clob;
    pdf_signed_url            varchar2(4000) := '';
    extract_exp exception;
    v_errorstring             varchar2(4000);
    l_wf_task_instance_taskid gom_wf_task_instance.wf_task_instance_taskid%type;
    l_nexttask_id             number;
begin
    begin
        select
            id,
            object_store_ref_key,
            filename,
            doc_case_json
        into
            l_id,
            l_object_store_ref_key,
            l_filename,
            l_doc_case_json
        from
            gom_attachment
        where
                master_id = l_master_id
            and is_primary = 1
            and upper(object_store_ref_key) like '%.PDF';

    exception
        when too_many_rows then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 0,
                p_notes        => 'ERROR: Data incorrect.Multiple primary document for masterid: ' || l_master_id,
                p_pending_jobs => 0
            );

            v_errorstring := 'ERROR: Data incorrect. Multiple primary document for masterid: '
                             || l_master_id
                             || '. p_wf_task_instance_id:'
                             || p_wf_task_instance_id
                             || '.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA', 'GOM_EXTRACT_PDF_DATA', 4,
                                     v_errorstring); ---module, user, package,procedure
        when no_data_found then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 0,
                p_notes        => 'Warning: Nothing to process',
                p_pending_jobs => 0
            );

            v_errorstring := 'INFO: Could not find any primary document for master_id: '
                             || l_master_id
                             || '. p_wf_task_instance_id:'
                             || p_wf_task_instance_id
                             || '.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA', 'GOM_EXTRACT_PDF_DATA', 4,
                                     v_errorstring);
            gom_complete_wf_step_bot(p_wf_task_instance_id); /* Nothing to process so we just move ahead */
            return;
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'ERROR: Unspecified error while finding primary document',
                p_pending_jobs => 0
            );

            v_errorstring := 'ERROR: Unspecified error while finding primary document for master_id: '
                             || l_master_id
                             || '. p_wf_task_instance_id:'
                             || p_wf_task_instance_id
                             || '.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA', 'GOM_EXTRACT_PDF_DATA', 4,
                                     v_errorstring);
            return;
    end;

    if upper(l_filename) like 'F4_%' then
        l_api := l_jsonapi; --l_api_PDF;
        begin
            /*SELECT
                JSON_OBJECT(
                    'data' VALUE l_doc_case_json
                FORMAT JSON RETURNING CLOB)
            INTO l_requestbody
            FROM
                dual;*/
            l_requestbody := l_doc_case_json;
            --dbms_output.put_line(l_requestbody);
        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 1,
                    p_notes        => 'ERROR: Unable to send doc json request, please contact administrator.',
                    p_pending_jobs => 0
                );

                v_errorstring := 'ERROR: Unable to doc json request to API.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA', 'GOM_EXTRACT_PDF_DATA', 4,
                                         v_errorstring);
                return;
        end;

    else
        l_api := l_api_pdf; --l_jsonAPI;

        begin
            pdf_signed_url := gom_s3_presigned_url(l_object_store_ref_key);
        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 1,
                    p_notes        => 'ERROR: Unable to get pre signed url, please contact administrator.',
                    p_pending_jobs => 0
                );

                v_errorstring := 'ERROR: Unable to get pre signed url.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA', 'GOM_EXTRACT_PDF_DATA', 4,
                                         v_errorstring);
                return;
        end;

        begin
            select
                json_object(
                    'presigned_url' value pdf_signed_url
                format json)
            into l_requestbody
            from
                dual;
    
            --dbms_output.put_line(l_requestbody);
        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 1,
                    p_notes        => 'ERROR: Unable to prepare API request with pre signed url, please contact administrator.',
                    p_pending_jobs => 0
                );

                v_errorstring := 'ERROR: Unable to prepare API request with pre signed url.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA', 'GOM_EXTRACT_PDF_DATA', 4,
                                         v_errorstring);
                return;
        end;

    end if;

    halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA', 'GOM_EXTRACT_PDF_DATA', 2,
                             'FileName:' || l_filename);

    if l_api is null then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'ERROR: Configuration missing. Could not find target API for pdf extraction',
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

        halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA', 'GOM_EXTRACT_PDF_DATA', 4,
                                 v_errorstring);
        return;
    end if;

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
                p_notes        => 'ERROR: Failed to send PDF for extraction. HTTP Error.',
                p_pending_jobs => 0
            );

            v_errorstring := 'ERROR: Failed to send PDF for extraction.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA', 'GOM_EXTRACT_PDF_DATA', 4,
                                     v_errorstring);
            return;
        end if;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'ERROR: Failed to send PDF for extraction. Unspecified error.',
                p_pending_jobs => 0
            );

            v_errorstring := 'ERROR: Failed to send PDF for extraction. Unspecified error.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA', 'GOM_EXTRACT_PDF_DATA', 4,
                                     v_errorstring);
            return;
    end;

    begin
        update gom_attachment
        set
            doc_case_json = l_response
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

            halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA', 'GOM_EXTRACT_PDF_DATA', 4,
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

    halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA', 'GOM_EXTRACT_PDF_DATA', 2,
                             v_errorstring);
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

            halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA', 'GOM_EXTRACT_PDF_DATA_DUMP', 4,
                                     v_errorstring);
            return;
    end;

exception
    when extract_exp then
        halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA', 'GOM_EXTRACT_PDF_DATA', 4,
                                 'Exception block in the end');
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'ERROR: Unexpected error PDF for extraction.',
            p_pending_jobs => 0
        );

        v_errorstring := 'ERROR:  Unexpected error PDF for extraction.'
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace();

        halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_EXTRACT_PDF_DATA', 'GOM_EXTRACT_PDF_DATA', 4,
                                 v_errorstring);
end;
/

