-- liquibase formatted sql
-- changeset HALO:1764246458127 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_autocode_mir.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_autocode_mir.sql:null:ca59926cf7bff2e3c9ed463a58a1691f83d1dec2:create

create or replace procedure halo.gom_autocode_mir (
    p_wf_task_instance_id in number,
    p_master_id           in number default null
) is 
  ------------------------------------------------ 
  -- Purpose:           Calls the required package to recode an updated Device incident (MIR). This automation do NOT complete the workflow step. To complete the workflow step, use it in conjunction with the step completion automator.
  -- Input/Output:      p_wf_task_instance_id: Task instance to complete 
  -- Changes:           1.0, 2022-06-13 Created (PSP) JIRA-HLP-1397
  ------------------------------------------------ 
    l_master_id number := nvl(p_master_id,
                              gom_get_instance_master_id(p_wf_task_instance_id));
    l_revision  number := gom_current_prec_revision(l_master_id);
begin
    event_management.mir_updated(l_master_id,
                                 gom_current_prec_revision(l_master_id));
    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 0,
        p_notes        => 'Device incident recoded (automation)',
        p_pending_jobs => 0
    );

exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'The Device incident could not be auto-coded. Please refer to the application error logs for further details.'
            ,
            p_pending_jobs => 0
        );
end;
/

