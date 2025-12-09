-- liquibase formatted sql
-- changeset HALO:1764324952063 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_schedule_start_workflows_automation.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_schedule_start_workflows_automation.sql:null:b5b3e0cc52ac7ceac35c717751222195e8885e93:create

create or replace procedure halo.gom_schedule_start_workflows_automation (
    p_wf_task_instance_id in number
) is 
------------------------------------------------ 
-- Purpose:            This procedure is a wrapper on the GOM_SCHEDULE_START_WORKFLOWS procedure, and should be added at the end of workflows where the 
--                      scheduler is expected to be re-run when the current workflow completes. This can be used to iterate through a list of past-date schedules (i.e. for automatic creation of Signal topic runs)
-- Input/Output:       p_wf_task_instance_id: ID of the task instance configured for translation 
-- Version:            1.0, 2023-01-11
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    l_master_id number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision  number := gom_current_prec_revision(l_master_id);
begin 
    -- Update the workflow history
    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 0,
        p_notes        => 'Complete and check if scheduler has more pending iterations',
        p_pending_jobs => 0
    );  
    
    -- Complete workflow step
    gom_complete_wf_step(p_wf_task_instance_id, current_date);
    gom_schedule_start_workflows(p_master_id => l_master_id);
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Failed to update case series ('
                       || sqlerrm
                       || ')',
            p_pending_jobs => 0
        );
end;
/

