-- liquibase formatted sql
-- changeset HALO:1764246102083 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_wf_nextgroupid.sql
-- sqlcl_snapshot src/database/halo/functions/gom_wf_nextgroupid.sql:null:c4e8ac8537bf4898e2bf25f1cd989b059054fa38:create

create or replace function halo.gom_wf_nextgroupid (
    workflow_id in number,
    task_id     in number
) return number is  
------------------------------------------------ 
-- Purpose:            Returns the assignment group for the next task for a given workflow- and (current) task ID 
-- Input/Output:       workflow_id: Id of the workflow 
--                     task_id: Id of the task 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
    nextgroup_id number;
begin
    select
        wf_task_assignment_1
    into nextgroup_id
    from
        gom_wf_tasks
    where
            wf_id = workflow_id
        and wf_task_sortorder = ( (
            select
                wf_task_sortorder
            from
                gom_wf_tasks
            where
                wf_task_id = task_id
        ) + 1 );

    return ( nextgroup_id );
end;
/

