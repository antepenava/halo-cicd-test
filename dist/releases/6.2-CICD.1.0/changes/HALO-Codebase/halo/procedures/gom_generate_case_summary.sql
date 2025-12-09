-- liquibase formatted sql
-- changeset HALO:1764324930439 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_generate_case_summary.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_generate_case_summary.sql:null:f6637641f322846a19afd3c43a79572c701da2ba:create

create or replace procedure halo.gom_generate_case_summary (
    p_instance_id number
) is 
------------------------------------------------ 
-- Purpose:            This automation generates a case summary. It requires that a HTML based letter template is configured under the Workflow configuration (Advanced)
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update. 
-- Changes:            1.0, 13-03-2022 PSP
------------------------------------------------  

    l_master_id number := gom_get_instance_master_id(p_instance_id);
    l_revision  number := gom_current_prec_revision(l_master_id);
    l_template  number;
begin
    begin
        select
            wf_summary_id
        into l_template
        from
            gom_wf
        where
            wf_id = (
                select
                    master_wf_id
                from
                    gom_process_master
                where
                        master_id = l_master_id
                    and current_revision = 1
            );

    exception
        when no_data_found then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'The automatic case summary requires that a template is configured in the Workflow. Please select a template or remove the automatic case summary from the task step configuration.'
                ,
                p_pending_jobs => null
            );

            return;
    end;

    if l_template is not null then
    
    -- Normal document templates    
        gom_print_template(
            p_process_record_id        => l_master_id,
            p_process_record_revision  => l_revision,
            p_template_id              => l_template,
            p_format                   => null,
            p_download_locally         => 0,
            p_run_backend              => 0,
            p_template_blob            => null,
            p_placeholder_saved_ir     => null,
            p_filename                 => null,
            p_workingfolder            => null,
            p_is_letter                => 0,
            p_included_parameters_list => null,
            p_is_summary               => 1
        );

    end if;

    gom_update_task_notes(
        p_instance_id  => p_instance_id,
        p_flag         => null,
        p_notes        => 'Case summary updated',
        p_pending_jobs => null
    );

exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'The automatic case summary requires could not be generated due to an unexpected. ',
            p_pending_jobs => null
        );
end;
/

