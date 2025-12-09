-- liquibase formatted sql
-- changeset HALO:1764246102243 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_wf_previoustaskid.sql
-- sqlcl_snapshot src/database/halo/functions/gom_wf_previoustaskid.sql:null:0184b7c3e546c6ddae624c18db8ba0ccdb544a34:create

create or replace function halo.gom_wf_previoustaskid (
    p_workflow_id                in number,
    p_task_id                    in number,
    p_check_conditions_master_id in number default null
) return number is  
------------------------------------------------ 
-- Purpose:            Returns the ID of the previous workflow task for a given workflow- and task ID 
-- Input/Output:       workflow_id: Id of the workflow 
--                     task_id: Id of the task 
--                     check_conditions_master_id: If set to a valid master_id, the next task will be checked for conditions - only if the workflow task condition match for the provided record, the step will be considered 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
--                     2.0, 06-APR-2020 (PSP): HALO 2.2 Updated to support disabled task steps 
--                     3.0, 19-08-2021 PSP, Added p_check_conditions (JIRA HAL-66)
--                     3.1, 11-04-2022 PSP, Updated to default to "Ignore validations" (if not set)
------------------------------------------------ 
    prevtask_id number;
begin
    select
        wf_task_id
    into prevtask_id
    from
        gom_wf_tasks
    where
            wf_id = p_workflow_id
        and wf_task_sortorder in (
            select
                max(n.wf_task_sortorder)
            from
                gom_wf_tasks n
            where
                    n.wf_id = p_workflow_id
                and nvl(n.wf_task_disabled, 0) = 0 
            -- Workflow task conditions
                and ( nvl(n.wf_task_condition, 1) = 1 /* Ignore validations */
                      or gom_validate_elements_count_total(
                    p_val_wf_task_id => n.wf_task_id,
                    p_val_master_id  => p_check_conditions_master_id
                ) > 0 /* Conditions met */ )
                and n.wf_task_sortorder < (
                    select
                        wf_task_sortorder
                    from
                        gom_wf_tasks
                    where
                        wf_task_id = p_task_id
                )
        );

    return ( prevtask_id );
end;
/

