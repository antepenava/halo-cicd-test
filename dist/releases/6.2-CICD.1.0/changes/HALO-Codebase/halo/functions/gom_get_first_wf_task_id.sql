-- liquibase formatted sql
-- changeset HALO:1764243468263 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_first_wf_task_id.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_first_wf_task_id.sql:null:58de821a6aa5441c5c43c6cdfe2461d92c03f94b:create

create or replace function halo.gom_get_first_wf_task_id (
    p_wf_id in number
) return number is  
------------------------------------------------ 
-- Purpose:            Returns the ID of the first workflow task ID for a specified workflow 
-- Input/Output:       workflow_id: Id of the workflow 
--                     Returns: Id of the task 
-- Version:            1.0 
-- Changes:            1.0, Created (PSP) 2019-08-06 
--                     2.0, Updated to find task with lowest ID (it might not be 1), PSP HALO 2.2  
--                     3.0, PSP, Updated to ignore disabled workflow tasks (HALO 2.2  (Testdefect-24242))  
------------------------------------------------ 
    l_wf_task_id number;
begin
    select
        wf_task_id
    into l_wf_task_id
    from
        gom_wf_tasks
    where
            wf_id = p_wf_id
        and wf_task_sortorder in (
            select
                min(wf_task_sortorder)
            from
                gom_wf_tasks
            where
                    wf_id = p_wf_id
                and nvl(wf_task_disabled, 0) = 0
        );

    return l_wf_task_id;
exception
    when no_data_found then
        return null;
end;
/

