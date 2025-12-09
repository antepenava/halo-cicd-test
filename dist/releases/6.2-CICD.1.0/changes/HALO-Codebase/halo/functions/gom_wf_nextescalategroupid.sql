-- liquibase formatted sql
-- changeset HALO:1764246102033 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_wf_nextescalategroupid.sql
-- sqlcl_snapshot src/database/halo/functions/gom_wf_nextescalategroupid.sql:null:c54dacd1a4ad4d170787562f9f375149c71fab50:create

create or replace function halo.gom_wf_nextescalategroupid (
    workflow_id in number,
    task_id     in number
) return number is  
------------------------------------------------ 
-- Purpose:            Returns the escalation group for the next task for a given workflow- and (current) task ID 
-- Input/Output:       workflow_id: Id of the workflow 
--                     task_id: Id of the task 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
    nextescalategroup_id number;
begin
    select
        wf_task_escalation
    into nextescalategroup_id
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

    return ( nextescalategroup_id );
end;
/

