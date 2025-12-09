-- liquibase formatted sql
-- changeset HALO:1764324915907 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_complete_wf_step_on_due_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_complete_wf_step_on_due_bot.sql:null:f01c2590652b820aec5d9cc5ebb746283ca5d5e2:create

create or replace procedure halo.gom_complete_wf_step_on_due_bot (
    p_wf_task_instance_id in number
) is 
  ------------------------------------------------ 
  -- Purpose:           This is a wrapper for the function GOM_COMPLETE_WF_STEP. It will run when the due date of the record is reached. 
  -- Input/Output:      p_wf_task_instance_id: Task instance to complete 
  -- Version:           1.0, 2019-09-27 (PSP) 
  --                    2.0, 2020-01-26 (PSP) added master due date as alternative to the task due date (used if task due date is not available)  [HALO Patch 2.1.1 / CSSERVICE-21896] 
  ------------------------------------------------ 
    l_duedate varchar2(20);
begin 
   -- Get workflow task due date 
    begin
        select
            to_char(wf_task_instance_dueby, 'yyyymmdd')
        into l_duedate
        from
            gom_wf_task_instance
        where
            wf_task_instance_id = p_wf_task_instance_id;

    end; 
 
   -- No workflow due date available - instead select the master record due date 
    if l_duedate is null then
        begin
            select
                to_char(master_duedate, 'yyyymmdd')
            into l_duedate
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = gom_get_instance_master_id(p_wf_task_instance_id);

        end;

    end if;

    if l_duedate is not null then
        if to_char(current_date, 'yyyymmdd') >= l_duedate then
            gom_complete_wf_step(p_wf_task_instance_id, current_date);
        end if;
    end if;

end;
/

