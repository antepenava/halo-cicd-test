-- liquibase formatted sql
-- changeset HALO:1764246504014 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_pdf_icsr_translate.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_pdf_icsr_translate.sql:null:2057e8dfe23281ad3028dfffb4c886574e669696:create

create or replace procedure halo.gom_pdf_icsr_translate (
    p_wf_task_instance_id in number
) as

------------------------------------------------  
-- Purpose:           This procedure extracts pdf data and save the output in halo Gom_attachment.doc_case_json for primary document. 
-- Input/Output:       
-- Changes:            1.0 2023-04-21, Created  Neha Dongre           
------------------------------------------------   

    l_master_id               number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_id                      gom_attachment.id%type := null;
    l_object_store_ref_key    gom_attachment.object_store_ref_key%type;
    l_requestbody             clob;
    l_response                clob;
    pdf_signed_url            varchar2(4000) := '';
    extract_exp exception;
    v_errorstring             varchar2(4000);
    l_wf_task_instance_taskid gom_wf_task_instance.wf_task_instance_taskid%type;
    l_nexttask_id             number;
    l_case_json               varchar2(4000);
    v_result                  varchar2(4000);
begin
    begin
        select
            id,
            object_store_ref_key,
            doc_case_json
        into
            l_id,
            l_object_store_ref_key,
            l_case_json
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

            halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_PDF_ICSR_TRANSLATE', 'GOM_PDF_ICSR_TRANSLATE', 4,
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

            halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_PDF_ICSR_TRANSLATE', 'GOM_PDF_ICSR_TRANSLATE', 4,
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

            halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_PDF_ICSR_TRANSLATE', 'GOM_PDF_ICSR_TRANSLATE', 4,
                                     v_errorstring);
            return;
    end;

    begin
        v_result := gom_translate_ws(l_case_json);
    exception
        when others then
            v_result := 'Translation failed';
    end;

    begin
        update gom_attachment
        set
            doc_case_json = v_result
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

            halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_PDF_ICSR_TRANSLATE', 'GOM_PDF_ICSR_TRANSLATE', 4,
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

    halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_PDF_ICSR_TRANSLATE', 'GOM_PDF_ICSR_TRANSLATE', 2,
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

            halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_PDF_ICSR_TRANSLATE', 'GOM_PDF_ICSR_TRANSLATE_DUMP', 4,
                                     v_errorstring);
            return;
    end;

exception
    when extract_exp then
        halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_PDF_ICSR_TRANSLATE', 'GOM_PDF_ICSR_TRANSLATE', 4,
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

        halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_PDF_ICSR_TRANSLATE', 'GOM_PDF_ICSR_TRANSLATE', 4,
                                 v_errorstring);
end;
/

