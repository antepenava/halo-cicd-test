-- liquibase formatted sql
-- changeset HALO:1764246477221 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_document_entity_extraction.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_document_entity_extraction.sql:null:5b1d4fc362b7c0c52a56ea0be705bdec55bd5664:create

create or replace procedure halo.gom_document_entity_extraction (
    p_wf_task_instance_id in number
) as
   ------------------------------------------------
   -- Purpose:           This procedure extract entity from classified form and populate metadata.

   ------------------------------------------------
    l_master_id             number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision              number := gom_current_prec_revision(l_master_id);
   --l_id                          gom_attachment.id%TYPE := NULL;
    l_object_store_ref_key  gom_attachment.object_store_ref_key%type;
    l_doc_case_json         gom_attachment.doc_case_json%type;
   --l_filename                    gom_attachment.filename%TYPE;
   --l_requestbody                 CLOB;
   --l_response                    CLOB;
    pdf_signed_url          varchar2(4000) := '';
   --extract_exp                   EXCEPTION;
    v_errorstring           varchar2(4000);
   --l_wf_task_instance_taskid     gom_wf_task_instance.wf_task_instance_taskid%TYPE;
   --l_nexttask_id                 NUMBER;
   --form_group_config             CLOB;
   --getform_classification_json   CLOB;
    language_code           varchar2(6);
    form_config             clob;
    getform_entity          clob;
    l_form_id               number;
   --count_record                  NUMBER;
   --cioms_count_record            NUMBER;
   --json_test                     CLOB;
    form_name               varchar(20);
    output_filename         varchar2(255);
    output_url              clob;
    total_count_record      number;
    unstructured_form_count number;
    cursor attachment_cursor is
    select
        object_store_ref_key,
        doc_case_json,
        reference_notes as form_id
    from
        gom_attachment
    where
            master_id = l_master_id
        and revision = l_revision
        and reference_notes is not null
        and reference_notes > 0;

begin
   -- Total record count
    select
        count(*)
    into total_count_record
    from
        gom_attachment
    where
            master_id = l_master_id
        and revision = l_revision;

   -- unstructured form record count
    select
        count(*)
    into unstructured_form_count
    from
        gom_attachment
    where
            master_id = l_master_id
        and revision = l_revision
        and lower(keywords) like '%unstructured%';

    if total_count_record = unstructured_form_count then
        gom_complete_wf_step_bot(p_wf_task_instance_id);
    end if;
    select
        count(*)
    into total_count_record
    from
        gom_attachment
    where
            master_id = l_master_id
        and revision = l_revision
        and reference_notes is not null;

    if total_count_record = 0 then
        halo_db_logger.write_log('CI', 'HALO', 'PDF_EXTRACTION', 'GOM_DOCUMENT_ENTITY_EXTRACTION', 2,
                                 'reload started for master id: ' || l_master_id);

        commit;
        return;
    end if;

    halo_db_logger.write_log('CI', 'HALO', 'PDF_EXTRACTION', 'GOM_DOCUMENT_ENTITY_EXTRACTION', 2,
                             'extraction started for master id: ' || l_master_id);

    for attachment_rec in attachment_cursor loop
        halo_db_logger.write_log('CI', 'HALO', 'PDF_EXTRACTION', 'GOM_DOCUMENT_ENTITY_EXTRACTION', 2,
                                 'master_id: ' || attachment_rec.form_id);
      -- Fetch values from the cursor into variables
        l_form_id := attachment_rec.form_id;
        l_object_store_ref_key := attachment_rec.object_store_ref_key;
        l_doc_case_json := attachment_rec.doc_case_json;

      --DBMS_OUTPUT.PUT_LINE('Processing document: ' ||  l_object_store_ref_key || CHR(10) || 'form_id:' || l_form_id );  --|| CHR(10) || 'json:' || l_doc_case_json);
        begin
         -- get presigned url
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

                halo_db_logger.write_log('CI', 'HALO', 'PDF_EXTRACTION', 'GOM_DOCUMENT_ENTITY_EXTRACTION', 4,
                                         v_errorstring);
                return;
        end;

      --DBMS_OUTPUT.PUT_LINE('URL:' || pdf_signed_url);
      --halo_db_logger.write_log('CI', 'HALO', 'PDF_EXTRACTION', 'GOM_DOCUMENT_ENTITY_EXTRACTION', 2,'presigned url: '|| pdf_signed_url);

      -- get language code , form_name
        select
            language_code,
            form_name
        into
            language_code,
            form_name
        from
            gom_form_master_config
        where
            gom_form_master_config_id = l_form_id;

      --DBMS_OUTPUT.PUT_LINE(' form_name language_code:' || form_name || language_code);
        halo_db_logger.write_log('CI', 'HALO', 'PDF_EXTRACTION', 'GOM_DOCUMENT_ENTITY_EXTRACTION', 2,
                                 'form and language_code: '
                                 || form_name
                                 || language_code);

      -- get form configs(l_form_id)
        form_config := gom_ci_getform_config(l_form_id, form_name);
        output_filename := l_master_id
                           || '/'
                           || to_char(sysdate, 'YYYYMMDDHHMMSS')
                           || '_'
                           || lower(form_name)
                           || '.json';

        select
            gom_s3_presigned_url(
                p_object => 'Response/' || output_filename,
                p_type   => 'POST'
            )
        into output_url
        from
            dual;

      --DBMS_OUTPUT.PUT_LINE(output_filename);
      --DBMS_OUTPUT.PUT_LINE(output_url);
      --Function GOM_CI_GETENTITY call to get entity
        begin
            getform_entity := gom_ci_getformentity(pdf_signed_url, language_code, form_name, form_config, '{}',
                                                   output_filename, output_url);
         --DBMS_OUTPUT.PUT_LINE('getform_entity:' || SUBSTR(getform_entity,1,2000));
            halo_db_logger.write_log('CI',
                                     'HALO',
                                     'PDF_EXTRACTION',
                                     'GOM_DOCUMENT_ENTITY_EXTRACTION',
                                     2,
                                     'getform_entity_json: '
                                     || substr(getform_entity, 1, 1000));

        exception
            when others then
                halo_db_logger.write_log('CI', 'HALO', 'PDF_EXTRACTION', 'GOM_DOCUMENT_ENTITY_EXTRACTION', 4,
                                         sqlerrm);
                return;
        end;

      --select json_text into json_test from json_table;
      --gom_ci_process_metadata_insert_call to insert data into gom_master_metadata
        begin
            gom_ci_process_metadata_insert_call(getform_entity, l_master_id, l_form_id);
            halo_db_logger.write_log('CI', 'HALO', 'PDF_EXTRACTION', 'GOM_DOCUMENT_ENTITY_EXTRACTION', 2,
                                     'DATA INSERTED INTO GOM_MASTER_METADATA for wf id: ' || l_master_id);

        exception
            when others then
                rollback;
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 1,
                    p_notes        => 'ERROR: While inserting metadata',
                    p_pending_jobs => 0
                );

                return;
        end;

    end loop;

    begin
        update gom_master_metadata
        set
            dataelement_value = (
                case
                    when meddra_coding.get_llt_code(dataelement_value) is not null then
                        to_clob(meddra_coding.get_llt_code(dataelement_value))
                    else
                        dataelement_value -- Keep the existing value if the condition is not met or if GET_LLT_CODE returns NULL
                end
            )
        where
                dataelement_name = 'PATIENT_MEDICAL_HISTORY_MEDDRA_CODE'
            and master_id = l_master_id
            and master_revision = 1;

    end;

    halo_db_logger.write_log('CI', 'HALO', 'PDF_EXTRACTION', 'GOM_DOCUMENT_ENTITY_EXTRACTION', 2,
                             'DOC PROCESSED.');
    begin
        gom_complete_wf_step_bot(p_wf_task_instance_id);
        return;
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

            halo_db_logger.write_log('CI', 'HALO', 'PDF_EXTRACTION', 'GOM_DOCUMENT_ENTITY_EXTRACTION', 4,
                                     v_errorstring);
            return;
    end;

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

        halo_db_logger.write_log('CI', 'HALO', 'PDF_EXTRACTION', 'GOM_DOCUMENT_ENTITY_EXTRACTION', 4,
                                 v_errorstring);                                                                                                                       ---module, user, package,procedure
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

        halo_db_logger.write_log('CI', 'HALO', 'PDF_EXTRACTION', 'GOM_DOCUMENT_ENTITY_EXTRACTION', 4,
                                 v_errorstring);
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

        halo_db_logger.write_log('CI', 'HALO', 'PDF_EXTRACTION', 'GOM_DOCUMENT_ENTITY_EXTRACTION', 4,
                                 v_errorstring);
        return;
end gom_document_entity_extraction;
/

