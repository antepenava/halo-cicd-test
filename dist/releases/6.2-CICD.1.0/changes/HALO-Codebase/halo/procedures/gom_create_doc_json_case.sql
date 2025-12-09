-- liquibase formatted sql
-- changeset HALO:1764324918050 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_create_doc_json_case.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_create_doc_json_case.sql:null:8e7121c69b2ae8b08f9e6c96d5e206b7e8024b9c:create

create or replace procedure halo.gom_create_doc_json_case (
    p_wf_task_instance_id in number
) as
------------------------------------------------  
-- Purpose:           This procedure creates case with json from gom_attachment.doc_case_json 
-- Input/Output:       
-- Changes:            1.0 2023-01-13, Created   JIRA-HLP-3399   
--                     2.0, 2023-01-17 psp, updated task completion to use generic setup. Removed error raise request (errors are handled by automation framework) 
--                     3.0, 2023-01-17 psp, updated to populate existing record instead of creating a new record              
              
------------------------------------------------   

    l_master_id               number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_doc_case_json           clob;
    l_id                      gom_attachment.id%type := null;
    l_master_id_dummy         number;
    l_presigned_url_list      clob;
    l_presigned_filename_list clob;
    create_exp exception;
    v_errorstring             varchar2(4000);
    l_wf_task_instance_taskid gom_wf_task_instance.wf_task_instance_taskid%type;
    l_nexttask_id             number;
    l_filename                gom_attachment.filename%type;
    l_title                   gom_attachment.title%type;
    l_description             gom_attachment.description%type;
    l_author                  gom_attachment.author%type;
    l_comments                gom_attachment.comments%type;
    l_related_narrative       gom_attachment.related_narrative%type;
    l_object_store_ref_key    gom_attachment.object_store_ref_key%type;
    l_revision                gom_process_master.revision%type;
    v_id                      number;
begin
    begin
        select
            id,
            doc_case_json,
            object_store_ref_key,
            filename,
            title,
            description,
            author,
            comments,
            related_narrative
        into
            l_id,
            l_doc_case_json,
            l_object_store_ref_key,
            l_filename,
            l_title,
            l_description,
            l_author,
            l_comments,
            l_related_narrative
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
                p_flag         => 1,
                p_notes        => 'ERROR: Data incorrect: Multiple documents.',
                p_pending_jobs => 0
            );

            v_errorstring := 'ERROR: Data incorrect.Multiple document for master_id: '
                             || l_master_id
                             || '. p_wf_task_instance_id:'
                             || p_wf_task_instance_id
                             || '.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('CREATE_DOC_JSON_CASE', 'HALO', 'GOM_CREATE_DOC_JSON_CASE', 'GOM_CREATE_DOC_JSON_CASE', 4,
                                     v_errorstring); ---module, user, package,procedure
            return;
        when no_data_found then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 0,
                p_notes        => 'Skipping: There is no primary pdf file for this case.' || l_master_id,
                p_pending_jobs => 0
            );

            v_errorstring := 'Warning: There is no primary pdf file exist for this case. '
                             || l_master_id
                             || '. p_wf_task_instance_id:'
                             || p_wf_task_instance_id
                             || '.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('CREATE_DOC_JSON_CASE', 'HALO', 'GOM_CREATE_DOC_JSON_CASE', 'GOM_CREATE_DOC_JSON_CASE', 4,
                                     v_errorstring);
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'ERROR: Could not find document' || l_master_id,
                p_pending_jobs => 0
            );

            v_errorstring := 'ERROR: Could not find document for master_id: '
                             || l_master_id
                             || '. p_wf_task_instance_id:'
                             || p_wf_task_instance_id
                             || '.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('CREATE_DOC_JSON_CASE', 'HALO', 'GOM_CREATE_DOC_JSON_CASE', 'GOM_CREATE_DOC_JSON_CASE', 4,
                                     v_errorstring);
            -- RAISE create_exp;
            return;
    end;

    begin

        -- Use this to create a new case rather than updating the existing one
        -- gom_e2br3_icsr_data_insert_call(l_doc_case_json, l_master_parent_id, l_presigned_url_list, l_presigned_filename_list);
        if l_doc_case_json is not null then
            icsr_import_xml.gom_e2br3_icsr_data_insert(
                p_json_text               => l_doc_case_json,
                p_master_id               => l_master_id,
                p_revision                => 1,
                p_dml_type                => 'UPDATE',
                p_new_master_id           => l_master_id_dummy,
                p_presigned_url_list      => l_presigned_url_list,
                p_presigned_filename_list => l_presigned_filename_list,
                p_wf_task_id              => null
            );

        end if;

        -- Add narrative
        --update gom_e2br3_h set h_1 = gom_translate_ws(l_related_narrative) where master_id = l_master_id and revision = 1;
    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'ERROR: Could no populate ICSR fields',
                p_pending_jobs => 0
            );

            v_errorstring := 'ERROR: Could no populate ICSR fields: '
                             || l_master_id
                             || '. p_wf_task_instance_id:'
                             || p_wf_task_instance_id
                             || '.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('CREATE_DOC_JSON_CASE', 'HALO', 'GOM_CREATE_DOC_JSON_CASE', 'GOM_CREATE_DOC_JSON_CASE', 4,
                                     v_errorstring);
            return;
    end;

   /* -- Disabled (PSP) - not sure why we upload the attachment again. It is already there.
   BEGIN
   
            GOM_ADD_ATTACHMENT( P_MASTER_ID => l_master_id ,
                       P_REVISION  => L_REVISION,
                       P_OBJECT_STORE_REF_KEY => l_object_store_ref_key,
                       P_FILENAME => L_FILENAME,
                       P_TITLE =>L_TITLE ,
                       P_DESCRIPTION => l_description,
                       P_AUTHOR => l_author,
                       P_COMMENTS => l_comments,
                       P_RELATED_NARRATIVE => l_RELATED_NARRATIVE,
                       P_BLOB => null,
                       p_id => v_id);

                        
    EXCEPTION
            WHEN OTHERS THEN
                gom_update_task_notes(p_instance_id => p_wf_task_instance_id, p_flag => 0, p_notes => 'Warning: Could not upload files for Case.'
                                                                                                      , p_pending_jobs => 0);

                v_errorstring := 'ERROR: Could not upload files for Case.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('CREATE_DOC_JSON_CASE', 'HALO', 'GOM_CREATE_DOC_JSON_CASE', 'GOM_CREATE_DOC_JSON_CASE', 4,
                                        v_errorstring);
                            
   END;
     
   */

    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 0,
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

    halo_db_logger.write_log('CREATE_DOC_JSON_CASE', 'HALO', 'GOM_CREATE_DOC_JSON_CASE', 'GOM_CREATE_DOC_JSON_CASE', 2,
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

            halo_db_logger.write_log('CREATE_DOC_JSON_CASE', 'HALO', 'GOM_CREATE_DOC_JSON_CASE', 'GOM_CREATE_DOC_JSON_CASE', 4,
                                     v_errorstring);
            return;
    end;

exception
    when create_exp then
        halo_db_logger.write_log('CREATE_DOC_JSON_CASE', 'HALO', 'GOM_CREATE_DOC_JSON_CASE', 'GOM_CREATE_DOC_JSON_CASE', 4,
                                 'Exception block in the end');
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'ERROR:  Unexpected error for Case creation',
            p_pending_jobs => 0
        );

        v_errorstring := 'ERROR: Unexpected error for Case creation.'
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace();

        halo_db_logger.write_log('CREATE_DOC_JSON_CASE', 'HALO', 'GOM_CREATE_DOC_JSON_CASE', 'GOM_CREATE_DOC_JSON_CASE', 4,
                                 v_errorstring);
end;
/

