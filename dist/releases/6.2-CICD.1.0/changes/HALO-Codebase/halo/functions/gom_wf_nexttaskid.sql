-- liquibase formatted sql
-- changeset HALO:1764246102179 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_wf_nexttaskid.sql
-- sqlcl_snapshot src/database/halo/functions/gom_wf_nexttaskid.sql:null:b64cb0eb39b1e0d5c04f88e64b4d54bc8a876a1e:create

create or replace function halo.gom_wf_nexttaskid (
    p_workflow_id in number default null,
    p_task_id     in number
) return number is  
------------------------------------------------ 
-- Purpose:            Returns the ID of the next workflow task for a given workflow- and task ID 
-- Input/Output:       workflow_id: Id of the workflow 
--                     task_id: Id of the task 
--                     check_conditions_master_id: If set to a valid master_id, the next task will be checked for conditions - only if the workflow task condition match for the provided record, the step will be considered 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
--                     2.0, 06-APR-2020 PSP, Updated to support disabling of task steps (HALO 2.2) 
--                     3.0, 19-08-2021 PSP, Added p_check_conditions (JIRA HAL-66)
--                     3.1, 08-12-2021 PSP, Removed p_check_conditions step logic (this is now handled in GOM_COMPLETE_WF_STEP)
--                     3.2, 12-12-2021 PSP, Updated to allow blank wf_id (if not provided look it up using task id) 

    l_nexttask_id number;
    l_wf_id       number := p_workflow_id;
begin
    if l_wf_id is null then
        select
            wf_id
        into l_wf_id
        from
            gom_wf_tasks
        where
            wf_task_id = p_task_id;

    end if;

    select
        gt.wf_task_id
    into l_nexttask_id
    from
        gom_wf_tasks gt
    where
            gt.wf_id = l_wf_id
        and gt.wf_task_sortorder in ( (
            select
                min(n.wf_task_sortorder)
            from
                gom_wf_tasks n
            where
                    n.wf_id = l_wf_id
                and nvl(n.wf_task_disabled, 0) = 0
                and n.wf_task_sortorder > (
                    select
                        wf_task_sortorder
                    from
                        gom_wf_tasks
                    where
                        wf_task_id = p_task_id
                )
        ) );

    return ( l_nexttask_id );
exception
    when no_data_found then
        return null;
end;
/

