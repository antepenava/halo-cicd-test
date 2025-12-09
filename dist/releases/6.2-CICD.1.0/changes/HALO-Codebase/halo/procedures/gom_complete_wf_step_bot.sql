-- liquibase formatted sql
-- changeset HALO:1764246462805 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_complete_wf_step_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_complete_wf_step_bot.sql:null:1ecdef030d9529c6ee675f080275c5af81c91ea5:create

create or replace procedure halo.gom_complete_wf_step_bot (
    p_wf_task_instance_id in number
) is 
  ------------------------------------------------ 
  -- Purpose:           This is a wrapper for the function GOM_COMPLETE_WF_STEP. It has current date as completion date 
  -- Input/Output:      p_wf_task_instance_id: Task instance to complete 
  -- Version:            1.0, 2018-12-13 
  -- Changes:            1.0, Created (PSP) 
  --                     1.1, 13-12-2021 (PSP) Minor update to add routing comment  
  --                     1.2, 12-04-2023 (PSP) HLP-4267: Updated routing comments
  ------------------------------------------------ 

    l_wf_task_name varchar2(500);
begin
    gom_complete_wf_step(p_wf_task_instance_id, current_date);
    begin
        select
            wf_task_name
        into l_wf_task_name
        from
            gom_wf_tasks
        where
            wf_task_id in (
                select
                    wf_task_instance_taskid
                from
                    gom_wf_task_instance
                where
                    wf_task_instance_id = p_wf_task_instance_id
            );

    exception
        when others then
            null;
    end;

    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => null,
        p_notes        => 'Automation for "'
                   ||(l_wf_task_name)
                   || '" done',
        p_pending_jobs => null
    );

end;
/

