-- liquibase formatted sql
-- changeset HALO:1764246466341 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_create_doc_json_case_new_parent.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_create_doc_json_case_new_parent.sql:null:0da2f416695f15bfb50d5e85aa70b6cb120ddf40:create

create or replace procedure halo.gom_create_doc_json_case_new_parent (
    p_wf_task_instance_id in number
) as
------------------------------------------------  
-- Purpose:           This procedure creates case with json from gom_attachment.doc_case_json 
-- Input/Output:       
-- Changes:            1.0 2023-01-13, Created   JIRA-HLP-3399   
--                     2.0, 2023-01-17 psp, updated task completion to use generic setup. Removed error raise request (errors are handled by automation framework)              
              
------------------------------------------------   

    l_master_id               number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_doc_case_json           clob;
    l_id                      gom_attachment.id%type := null;
    l_master_parent_id        number;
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
                p_notes        => 'ERROR: Data incorrect.Multiple document for master_id: ' || l_master_id,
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
            -- RAISE create_exp;
            return;
        when no_data_found then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'ERROR: There is no primary pdf file exist for this case. ' || l_master_id,
                p_pending_jobs => 0
            );

            v_errorstring := 'ERROR: There is no primary pdf file exist for this case. '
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
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'ERROR: Could not find document for master_id: ' || l_master_id,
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
        gom_e2br3_icsr_data_insert_call(l_doc_case_json, l_master_parent_id, l_presigned_url_list, l_presigned_filename_list);
    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'ERROR: Could not get master_parent_id for master_id: ' || l_master_id,
                p_pending_jobs => 0
            );

            v_errorstring := 'ERROR: Could not get master_parent_id for master_id: '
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
        update gom_process_master
        set
            master_parent_id = l_master_parent_id
        where
            master_id = l_master_id;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'ERROR: Could not update master_parent_id for master_id: ' || l_master_id,
                p_pending_jobs => 0
            );

            v_errorstring := 'ERROR: Could not update master_parent_id for master_id: '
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
        begin
            select
                revision
            into l_revision
            from
                gom_process_master
            where
                master_id = l_master_parent_id;

        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 1,
                    p_notes        => 'ERROR: Could not get revision for masterid.',
                    p_pending_jobs => 0
                );

                v_errorstring := 'ERROR: Could not get revision for masterid.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('CREATE_DOC_JSON_CASE', 'HALO', 'GOM_CREATE_DOC_JSON_CASE', 'GOM_CREATE_DOC_JSON_CASE', 4,
                                         v_errorstring);
              --  RAISE create_exp;
                return;
        end;

        gom_add_attachment(
            p_master_id            => l_master_parent_id,
            p_revision             => l_revision,
            p_object_store_ref_key => l_object_store_ref_key,
            p_filename             => l_filename,
            p_title                => l_title,
            p_description          => l_description,
            p_author               => l_author,
            p_comments             => l_comments,
            p_related_narrative    => l_related_narrative,
            p_blob                 => null,
            p_id                   => v_id
        );

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'ERROR: Could not upload files for Case .',
                p_pending_jobs => 0
            );

            v_errorstring := 'ERROR: Could not upload files for Case.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('CREATE_DOC_JSON_CASE', 'HALO', 'GOM_CREATE_DOC_JSON_CASE', 'GOM_CREATE_DOC_JSON_CASE', 4,
                                     v_errorstring);
                -- RAISE create_exp;
            return;
    end;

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
            -- RAISE create_exp;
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

