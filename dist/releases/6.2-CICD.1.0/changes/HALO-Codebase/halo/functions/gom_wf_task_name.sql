-- liquibase formatted sql
-- changeset HALO:1764246102419 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_wf_task_name.sql
-- sqlcl_snapshot src/database/halo/functions/gom_wf_task_name.sql:null:d0cd8a144c65472741166df72434e7990fc22d42:create

create or replace function halo.gom_wf_task_name (
    p_wf_task_instance_id in gom_wf_task_instance.wf_task_instance_id%type
) return gom_wf_tasks.wf_task_name%type is 
------------------------------------------------ 
-- Purpose:            Returns the task name for a given task instance 
-- Input/Output:       p_wf_task_instance_id: Id of the task instance 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
    v_wf_task_name gom_wf_tasks.wf_task_name%type;
begin
    select
        wf_task_name
    into v_wf_task_name
    from
        gom_wf_tasks
    where
        wf_task_id = (
            select
                wf_task_instance_taskid
            from
                gom_wf_task_instance
            where
                wf_task_instance_id = p_wf_task_instance_id
        );

    return v_wf_task_name;
end;
/

