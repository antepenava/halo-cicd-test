-- liquibase formatted sql
-- changeset HALO:1764324930501 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_generate_case_summary_attach.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_generate_case_summary_attach.sql:null:9812948def99d6f0d801e725bc2026018fc082ac:create

create or replace procedure halo.gom_generate_case_summary_attach (
    p_instance_id number
) is 
------------------------------------------------ 
-- Purpose:            This automation generates a case summary and attaches it to the case.
--                     It requires that a HTML based letter template is configured under the Workflow configuration (Advanced)
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update. 
-- Changes:            1.0, 16-03-2023 PSP
------------------------------------------------  

    l_master_id     number := gom_get_instance_master_id(p_instance_id);
    l_revision      number := gom_current_prec_revision(l_master_id);
    l_template_id   number := null;
    l_template_name gom_templates.template_name%type;
    l_filename      gom_templates.filename%type;
begin 
    
    -- Check if a template is available
    begin
        select
            to_number(lv_charval2),
            (
                select
                    template_name
                from
                    gom_templates
                where
                    id = to_number(lv_charval2)
            ),
            (
                select
                    filename
                from
                    gom_templates
                where
                    id = to_number(lv_charval2)
            )
        into
            l_template_id,
            l_template_name,
            l_filename
        from
            gom_lv
        where
                lv_refid = 45
            and lv_charval1 = 'GOM_GENERATE_CASE_SUMMARY_ATTACH'
            and to_number(lv_charval3) = (
                select
                    master_wf_id
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = l_master_id
            )
            and rownum = 1;

    exception
        when others then
            l_template_id := null;
    end;

    if l_template_id is null then
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'The automatic case summary requires that a template is configured in the system configuration (Default case summary template)'
            ,
            p_pending_jobs => null
        );

        return;
    else
        null;
    -- Normal document templates    
        gom_print_template(
            p_process_record_id        => l_master_id,
            p_process_record_revision  => l_revision,
            p_template_id              => l_template_id,
            p_format                   => 'application/pdf',
            p_download_locally         => 0,
            p_run_backend              => 1,
            p_template_blob            => null,
            p_placeholder_saved_ir     => null,
            p_filename                 => l_filename,
            p_workingfolder            => null,
            p_is_letter                => 0,
            p_is_html                  => 1,
            p_included_parameters_list => null,
            p_is_summary               => 0
        );

    end if;

    gom_update_task_notes(
        p_instance_id  => p_instance_id,
        p_flag         => null,
        p_notes        => 'Case summary attached (template: '
                   || l_template_name
                   || ')',
        p_pending_jobs => null
    );

    gom_complete_wf_step(p_instance_id, current_date);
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

