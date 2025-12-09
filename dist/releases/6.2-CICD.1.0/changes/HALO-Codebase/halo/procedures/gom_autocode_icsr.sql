-- liquibase formatted sql
-- changeset HALO:1764246458080 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_autocode_icsr.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_autocode_icsr.sql:null:93a6fa2123c6c7d0744599eaf6c6e64088a48e1d:create

create or replace procedure halo.gom_autocode_icsr (
    p_wf_task_instance_id in number,
    p_master_id           in number default null
) is 
  ------------------------------------------------ 
  -- Purpose:           Calls the required package to recode an updated ICSR. This automation do NOT complete the workflow step. To complete the workflow step, use it in conjunction with the step completion automator.
  -- Input/Output:      p_wf_task_instance_id: Task instance to complete 
  -- Changes:           1.0, 2022-04-01 Created (PSP) 
  --                    1.1, 2022-05-15 Added master_id as optional parameter. Added chinese product names
  --                    1.2, 2022-05-19 PSP: Rolled back to leave coding to the icsr_updated event driven coding logic
  ------------------------------------------------ 
    l_master_id number := nvl(p_master_id,
                              gom_get_instance_master_id(p_wf_task_instance_id));
    l_revision  number := gom_current_prec_revision(l_master_id);
begin
    event_management.icsr_updated(l_master_id,
                                  gom_current_prec_revision(l_master_id));
    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 0,
        p_notes        => 'ICSR recoded (automation)',
        p_pending_jobs => 0
    );

exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'The ICSR could not be auto-coded. Please refer to the application error logs for further details.',
            p_pending_jobs => 0
        );
end;
/

