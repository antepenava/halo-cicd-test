-- liquibase formatted sql
-- changeset HALO:1764324981953 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_wf_instance_complete.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_wf_instance_complete.sql:null:0701c618a855a028e44bbce74c119a3940148b45:create

create or replace procedure halo.gom_wf_instance_complete (
    instance_id   in number,
    dueby         in timestamp,
    processeddate in timestamp,
    routeback     in number default 0
) is 
  ------------------------------------------------ 
  -- Purpose:          Marks a task instance as complete 
  -- Input/Output:     instance_id: ID of the instance to mark as complete 
  --                   dueby: date to be used as due-date of the completed task 
  --                   processeddate: date to be used as completion date 
  --                   routeback: 1 if the task is completed due to routeback. This value is passed on to notification functions and used to determine the notification logic. 
  -- Version:          2.0, 2019-06-22 
  -- Changes:          1.0, 2018-12-13 (PSP) Created 
  --                   2.0, 2019-06-22 (PSP) Updated to use the processeddate parameter to calculate date diff instead of sys date (to take into account manual modifications)  
  --                   3.0, 2019-09-06 (PSP) Updated to truncate timestamps - to only compare on date when assessing lateness 
  --                   4.0, 2020-01-20 (PSP) Added routeback parameter to mark if record is routed back [HALO Patch 2.1.1 / CSSERVICE-21896] 
  --                   5.0, 2020-06-01 (PSP) Added filter to remove disabled task steps in the wf task query (HALO 2.2 / Defect Testdefect-24242) 
  --                   6.0, 2020-06-26 (PSP) Added route-back filter to determine if a record should be marked as approved - HALO Patch 2.2.5 - CSSERVICE-24788 
  ------------------------------------------------ 
    relativestep number;
begin 
-- Check if step is last in the workflow 
    select
        (
            select
                max(wf_task_sortorder)
            from
                gom_wf_tasks
            where
                    nvl(wf_task_disabled, 0) = 0
                and wf_id in (
                    select
                        nvl(wf_id, 0)
                    from
                        gom_wf_task_instance
                    where
                        wf_task_instance_id = instance_id
                )
        ) - (
            select
                wf_task_sortorder
            from
                gom_wf_tasks
            where
                    nvl(wf_task_disabled, 0) = 0
                and wf_task_id in (
                    select
                        wf_task_instance_taskid
                    from
                        gom_wf_task_instance
                    where
                        wf_task_instance_id = instance_id
                )
        )
    into relativestep
    from
        dual;

    if
        relativestep = 0
        and routeback = 0
    then -- Last step and not route-back 
        gom_wf_instance_allcomplete(instance_id, dueby, current_date); -- Close the entire workflow and mark record as approved  
    else 
  -- Just close current step 
        update gom_wf_task_instance
        set
            wf_task_instance_completed = 1,
            wf_task_instance_completedtime = processeddate,
            wf_task_instance_completedif = (
                select
                    extract(day from sub.diff) daydiff
                from
                    (
                        select
                            cast(processeddate as timestamp) - cast(nvl(dueby, processeddate) as timestamp) diff
                        from
                            gom_wf_task_instance
                        where
                                wf_task_instance_id = instance_id
                            and rownum = 1
                    ) sub
            ),
            wf_task_instance_completedlate =
                case
                    when nvl(
                        trunc(dueby),
                        trunc(processeddate)
                    ) < trunc(processeddate) then
                        1 -- TRUNC to compare on full date only 
                    else
                        0
                end
        where
            wf_task_instance_id = instance_id; 
     
  
       -- Notifications 
        gom_task_complete_notification(instance_id, routeback);
    end if;

exception
    when others then
        gom_write_log('An error occured in GOM_WF_INSTANCE_COMPLETE: ' || '');
end;
/

