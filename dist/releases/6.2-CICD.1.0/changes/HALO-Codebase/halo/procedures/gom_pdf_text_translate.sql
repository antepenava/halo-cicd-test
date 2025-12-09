-- liquibase formatted sql
-- changeset HALO:1764246504153 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_pdf_text_translate.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_pdf_text_translate.sql:null:ccdee3ba83379f17fb2c9a42a982398f7d93d858:create

create or replace procedure halo.gom_pdf_text_translate (
    p_wf_task_instance_id in number
) as

------------------------------------------------  
-- Purpose:           This procedure push all non-primary documents for data extraction and save the returned json into gom_attachment.related_narrative.
-- Input/Output:       
-- Changes:            1.0 2023-04-21, Created Neha Dongre
--                     
------------------------------------------------   

    l_master_id               number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_id                      gom_attachment.id%type := null;
    l_object_store_ref_key    gom_attachment.object_store_ref_key%type;
    l_requestbody             clob;
    l_response                clob;
    pdf_signed_url            varchar2(2000) := '';
    extract_exp exception;
    v_count                   number := 0;
    v_errorstring             varchar2(4000);
    l_wf_task_instance_taskid gom_wf_task_instance.wf_task_instance_taskid%type;
    l_nexttask_id             number;
    l_case_json               varchar2(4000);
    v_result                  clob;
    cursor attachment_doc is
    select
        id,
        object_store_ref_key,
        related_narrative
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
        begin
            for i in attachment_doc loop
                v_result := null;
                begin
                    v_result := gom_translate_ws(i.related_narrative);
                exception
                    when others then
                        v_result := 'Translation failed';
                end;

                begin
                    update gom_attachment
                    set
                        related_narrative = v_result
                    where
                        id = i.id;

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

                        halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_PDF_TEXT_TRANSLATE', 'GOM_PDF_TEXT_TRANSLATE', 4,
                                                 v_errorstring);
                        raise extract_exp;
                end;

            end loop;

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

            halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_PDF_TEXT_TRANSLATE', 'GOM_PDF_TEXT_TRANSLATE', 2,
                                     v_errorstring);
        end;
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

            halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_PDF_TEXT_TRANSLATE', 'GOM_PDF_TEXT_TRANSLATE', 4,
                                     v_errorstring);
            return;
    end;

exception
    when extract_exp then
        halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_PDF_TEXT_TRANSLATE', 'GOM_PDF_TEXT_TRANSLATE', 4,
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

        halo_db_logger.write_log('PDF_Extraction', 'HALO', 'GOM_PDF_TEXT_TRANSLATE', 'GOM_PDF_TEXT_TRANSLATE', 4,
                                 v_errorstring);
end;
/

