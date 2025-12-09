-- liquibase formatted sql
-- changeset HALO:1764246477086 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_document_classification.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_document_classification.sql:null:372bacc4214641287b248f7d209dd5084e64914a:create

create or replace procedure halo.gom_document_classification (
    p_wf_task_instance_id in number
) as 
    ------------------------------------------------  
    -- Purpose: This procedure CLASSIFY each document and link structured form into GOM_PROCESS_MASTER_LINKED_RECORDS table and update gom_attachment table keywords .  
    ------------------------------------------------   
    l_master_id                 number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision                  number := gom_current_prec_revision(l_master_id);
    l_id                        gom_attachment.id%type := null;
    l_object_store_ref_key      gom_attachment.object_store_ref_key%type;
    l_document_text             gom_attachment.doc_case_json%type;
    l_filename                  gom_attachment.filename%type;
    pdf_signed_url              varchar2(4000) := '';
    extract_exp exception;
    v_errorstring               varchar2(4000);
    l_wf_task_instance_taskid   gom_wf_task_instance.wf_task_instance_taskid%type;
    l_nexttask_id               number;
    form_group_config           clob;
    getform_classification_json clob;
    v_form_id                   number;
    v_form_name                 varchar(100);
    v_linkid_count              number;
    count_record                number;
    total_count_record          number;
    cursor attachment_cursor is
    select
        id,
        object_store_ref_key,
        filename,
        related_narrative
    from
        gom_attachment
    where
            master_id = l_master_id
        and revision = l_revision
        and filename not like '%.html%'
        and filename not like '%Original email%';

begin
    begin
        begin
            -- update in case of unstructured document
            update gom_attachment
            set
                keywords = upper('Unstructured source document')
            where
                    master_id = l_master_id
                and revision = l_revision
                and ( lower(filename) like '%original email%'
                      or lower(filename) like '%.html%' );

            commit;
        end;

        -- CHECK: IF GOM_ATTACHMENT IS ALREADY UPDATED
        select
            count(keywords)
        into count_record
        from
            gom_attachment
        where
                master_id = l_master_id
            and revision = l_revision
            and keywords is not null;

        if count_record > 0 then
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

                    halo_db_logger.write_log('CI', 'HALO', 'GOM_PROCESS_ATTACHMENT', 'GOM_DOCUMENT_CLASSIFICATION', 4,
                                             v_errorstring);
                    return;
            end;
        end if;
        -- get all configured form group configs
        select
            gom_ci_form_group_configuration
        into form_group_config
        from
            dual;

        halo_db_logger.write_log('CI', 'HALO', 'DOCUMENT_CLASSIFICATION', 'GOM_DOCUMENT_CLASSIFICATION', 2,
                                 'form_group_config:' || form_group_config);
            -- Loop through the cursor
        for attachment_rec in attachment_cursor loop
                    -- Fetch values from the cursor into variables
            l_id := attachment_rec.id;
            l_object_store_ref_key := attachment_rec.object_store_ref_key;
            l_filename := attachment_rec.filename;
            l_document_text := regexp_replace(attachment_rec.related_narrative, '''', ' ');
            if l_document_text is null then
                l_document_text := 'NOTEXT';
            end if;
            halo_db_logger.write_log('CI', 'HALO', 'DOCUMENT_CLASSIFICATION', 'GOM_DOCUMENT_CLASSIFICATION', 2,
                                     'processing file name: ' || l_filename);

            begin
                        -- get presigned url
                pdf_signed_url := gom_s3_presigned_url(l_object_store_ref_key);
            exception
                when others then
                    gom_update_task_notes(
                        p_instance_id  => l_wf_task_instance_taskid,
                        p_flag         => 1,
                        p_notes        => 'ERROR: Unable to get pre signed url, please contact administrator.',
                        p_pending_jobs => 0
                    );

                    v_errorstring := 'ERROR: Unable to get pre signed url.'
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace();

                    halo_db_logger.write_log('CI', 'HALO', 'DOCUMENT_CLASSIFICATION', 'GOM_DOCUMENT_CLASSIFICATION', 4,
                                             v_errorstring);
                    return;
            end;

            halo_db_logger.write_log('CI', 'HALO', 'DOCUMENT_CLASSIFICATION', 'GOM_DOCUMENT_CLASSIFICATION', 2,
                                     'presigned url: ' || pdf_signed_url);

                    --get response from api
            begin
                getform_classification_json := gom_ci_getform_classification(l_object_store_ref_key, l_document_text, form_group_config
                );
                        --halo_db_logger.write_log('CI', 'HALO', 'DOCUMENT_CLASSIFICATION', 'GOM_DOCUMENT_CLASSIFICATION', 2,'getform_classification:' || getform_classification_json);
            exception
                when others then
                    halo_db_logger.write_log('CI', 'HALO', 'DOCUMENT_CLASSIFICATION', 'GOM_DOCUMENT_CLASSIFICATION', 4,
                                             'Error while fetching json: ' || sqlerrm);

                    gom_update_task_notes(
                        p_instance_id  => p_wf_task_instance_id,
                        p_flag         => 1,
                        p_notes        => 'Unable to classify documents. Please check general error logs for details.',
                        p_pending_jobs => 0
                    );

                    return;
            end;

            select
                json_value(getform_classification_json, '$.form_id')   as form_id,
                json_value(getform_classification_json, '$.form_name') as form_name
            into
                v_form_id,
                v_form_name
            from
                dual;

            halo_db_logger.write_log('CI', 'HALO', 'DOCUMENT_CLASSIFICATION', 'GOM_DOCUMENT_CLASSIFICATION', 2,
                                     'FORM_ID: '
                                     || v_form_id
                                     || 'and FORM_NAME: '
                                     || v_form_name);

                    -- Update keywords in gom_process master
            begin
                update gom_attachment
                set
                    keywords = upper(v_form_name),
                    reference_notes = v_form_id
                where
                    id = l_id;

                commit;
                halo_db_logger.write_log('CI', 'HALO', 'DOCUMENT_CLASSIFICATION', 'GOM_DOCUMENT_CLASSIFICATION', 2,
                                         'DATA updated into gom_attachment keywors: ' || v_form_name);

            exception
                when others then
                    halo_db_logger.write_log('CI', 'HALO', 'DOCUMENT_CLASSIFICATION', 'GOM_DOCUMENT_CLASSIFICATION', 4,
                                             'Error while updating data: ' || sqlerrm);

                    gom_update_task_notes(
                        p_instance_id  => p_wf_task_instance_id,
                        p_flag         => 1,
                        p_notes        => 'Unable to classify documents. Please check general error logs for details.',
                        p_pending_jobs => 0
                    );

                    return;
            end;

                        -- link structure form into GOM_PROCESS_MASTER_LINKED_RECORDS
                        -- BEGIN        
                        --    IF to_number(v_form_id) > 0 THEN
                        --    halo_db_logger.write_log('CI', 'HALO', 'DOCUMENT_CLASSIFICATION', 'GOM_DOCUMENT_CLASSIFICATION', 2,'DATA  started to insert for form id: '|| v_form_id);
                        --     INSERT INTO GOM_PROCESS_MASTER_LINKED_RECORDS (MASTER_ID, REVISION, LINKED_MASTER_ID, LINK_TYPE_ID, REASON) 
                        --     VALUES (l_master_id, l_revision, v_form_id, l_id, upper(v_form_name));commit;
                        --     halo_db_logger.write_log('CI', 'HALO', 'DOCUMENT_CLASSIFICATION', 'GOM_DOCUMENT_CLASSIFICATION', 2,'DATA INSERTED INTO GOM_PROCESS_MASTER_LINKED_RECORDS for wf id: '|| l_master_id);
                        --    END IF; 
                        --      EXCEPTION 
                        --         WHEN OTHERS THEN 
                        --             ROLLBACK;
                        --             halo_db_logger.write_log('CI', 'HALO', 'DOCUMENT_CLASSIFICATION', 'GOM_DOCUMENT_CLASSIFICATION', 4,'Error while inserting data: '||sqlerrm); 

                        --     gom_update_task_notes(p_instance_id => p_wf_task_instance_id, p_flag => 1, 
                        --     p_notes => 'Unable to classify documents. Please check general error logs for details.', p_pending_jobs => 0);

                        --     return;
                        -- END;

            halo_db_logger.write_log('CI', 'HALO', 'DOCUMENT_CLASSIFICATION', 'GOM_DOCUMENT_CLASSIFICATION', 2,
                                     'FileName:' || l_filename);

        end loop;  
--                commit;
--                DBMS_LOCK.SLEEP(20); 
        begin
            commit;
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

                halo_db_logger.write_log('CI', 'HALO', 'GOM_PROCESS_ATTACHMENT', 'GOM_DOCUMENT_CLASSIFICATION', 4,
                                         v_errorstring);
                return;
        end;

    exception
        when too_many_rows then
            gom_update_task_notes(
                p_instance_id  => l_wf_task_instance_taskid,
                p_flag         => 0,
                p_notes        => 'ERROR: Data incorrect.Multiple primary document for masterid: ' || l_master_id,
                p_pending_jobs => 0
            );

            v_errorstring := 'ERROR: Data incorrect. Multiple primary document for masterid: '
                             || l_master_id
                             || '. l_wf_task_instance_taskid:'
                             || l_wf_task_instance_taskid
                             || '.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('CI', 'HALO', 'DOCUMENT_CLASSIFICATION', 'GOM_DOCUMENT_CLASSIFICATION', 4,
                                     v_errorstring); ---module, user, package,procedure
        when no_data_found then
            gom_update_task_notes(
                p_instance_id  => l_wf_task_instance_taskid,
                p_flag         => 0,
                p_notes        => 'Warning: Nothing to process',
                p_pending_jobs => 0
            );

            v_errorstring := 'INFO: Could not find any primary document for master_id: '
                             || l_master_id
                             || '. l_wf_task_instance_taskid:'
                             || l_wf_task_instance_taskid
                             || '.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('CI', 'HALO', 'DOCUMENT_CLASSIFICATION', 'GOM_DOCUMENT_CLASSIFICATION', 4,
                                     v_errorstring);
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Unable to classify documents. Please check general error logs for details.',
                p_pending_jobs => 0
            );

            return;
        when others then
            gom_update_task_notes(
                p_instance_id  => l_wf_task_instance_taskid,
                p_flag         => 1,
                p_notes        => 'ERROR: Unspecified error while finding primary document',
                p_pending_jobs => 0
            );

            v_errorstring := 'ERROR: Unspecified error while finding primary document for master_id: '
                             || l_master_id
                             || '. l_wf_task_instance_taskid:'
                             || l_wf_task_instance_taskid
                             || '.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('CI', 'HALO', 'DOCUMENT_CLASSIFICATION', 'GOM_DOCUMENT_CLASSIFICATION', 4,
                                     v_errorstring);
            return;
    end;
exception
    when extract_exp then
        halo_db_logger.write_log('CI', 'HALO', 'DOCUMENT_CLASSIFICATION', 'GOM_DOCUMENT_CLASSIFICATION', 4,
                                 'Exception block in the end');
    when others then
        gom_update_task_notes(
            p_instance_id  => l_wf_task_instance_taskid,
            p_flag         => 1,
            p_notes        => 'ERROR: Unexpected error PDF for extraction.',
            p_pending_jobs => 0
        );

        v_errorstring := 'ERROR:  Unexpected error PDF for extraction.'
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace();

        halo_db_logger.write_log('CI', 'HALO', 'DOCUMENT_CLASSIFICATION', 'GOM_DOCUMENT_CLASSIFICATION', 4,
                                 v_errorstring);
end;
/

