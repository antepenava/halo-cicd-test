-- liquibase formatted sql
-- changeset HALO:1764324611235 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_wf_final_deadline.sql
-- sqlcl_snapshot src/database/halo/functions/gom_wf_final_deadline.sql:null:3b1955499cb2cff0878350d48efa0645249656da:create

create or replace function halo.gom_wf_final_deadline (
    p_wf_task_id              in number,
    p_wf_process_record_id    in number,
    p_process_record_revision in number
) return timestamp is 
------------------------------------------------ 
-- Purpose:            Calculate the overall workflow deadline of process record. The deadline is calculated by the following steps: 
--                     1. Get the creation time of the workflow (from the first task in the workflow) 
--                     2a. Check if a deadline is specified on the process record - if available, use as overall deadline 
--                     2b. If process record deadline is not available, then calculate the deadline as the sum of allocated days for each step in the workflow 
-- 
-- Input/Output:       p_wf_task_id: Used to get the workflow ID 
--                     p_wf_process_record_id: Id of the process record to calculate the deadline for 
--                     p_process_record_revision: Revision of the process record 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
--                     2.0, HLP-7331: VK - If the WF has no task with a number of days required set, returns NULL
------------------------------------------------ 
    v_first_task_instance_created timestamp;
    v_total_no_of_days            number;
    v_deadline                    timestamp;
begin 
-- Get createtime of first task in the current workflow (including routed back tasks) 
    begin
        select
            wf_task_instance_createtime
        into v_first_task_instance_created
        from
            (
                select
                    gi.wf_task_instance_createtime
                from
                         gom_wf_task_instance gi
                    join gom_wf_tasks gta on gta.wf_task_id = gi.wf_task_instance_taskid
                where
                        gta.wf_task_sortorder = 1
                    and nvl(gi.wf_task_instance_routedback, 0) = 0
                    and gi.wf_task_processrecordid = p_wf_process_record_id
                    and gi.process_record_revision = p_process_record_revision
                order by
                    1 asc
            )
        where
            rownum = 1; -- get latest instance of the first task (excluding routed back tasks). This is the baseline task of the current workflow. 
    exception
        when no_data_found then
            v_first_task_instance_created := current_timestamp; -- workflow not yet started 
    end; 
-- Check if process record due date is available 
    begin
        select
            master_duedate
        into v_deadline
        from
            gom_process_master
        where
                master_id = p_wf_process_record_id
            and revision = p_process_record_revision;

    exception
        when no_data_found then 
        -- Process record deadline not available / applicable 
            v_deadline := null;
    end; 
   -- Get deadline from workflow configuration 
    if v_deadline is null then  
    
   -- Get total allowed no. of days for workflow 
        select
            decode(sum(nvl(wf_task_daysallocated, 1)) / count(nvl(wf_task_daysallocated, 1)),
                   1,
                   null,
                   sum(nvl(wf_task_daysallocated, 1)))
        into v_total_no_of_days
        from
                 gom_wf gw
            join gom_wf_tasks gwt on gwt.wf_id = gw.wf_id
        where
            gw.wf_id in (
                select
                    wf_id
                from
                    gom_wf_tasks
                where
                    wf_task_id = p_wf_task_id
            );

        v_deadline := v_first_task_instance_created + v_total_no_of_days;
    end if;

    return v_deadline;
end;
/

