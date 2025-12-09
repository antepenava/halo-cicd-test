create or replace function halo.gom_wf_task_id_from_instance (
    p_wf_task_instance_id in gom_wf_task_instance.wf_task_instance_id%type
) return gom_wf_tasks.wf_task_id%type is 
------------------------------------------------ 
-- Purpose:            Returns the task id for a given task instance 
-- Input/Output:       p_wf_task_instance_id: Id of the task instance 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
    v_wf_task_id gom_wf_tasks.wf_task_id%type;
begin
    select
        wf_task_instance_taskid
    into v_wf_task_id
    from
        gom_wf_task_instance
    where
        wf_task_instance_id = p_wf_task_instance_id;

    return v_wf_task_id;
end;
/


-- sqlcl_snapshot {"hash":"db1ee098cd43289fdf49303b45c8a6076d69c918","type":"FUNCTION","name":"GOM_WF_TASK_ID_FROM_INSTANCE","schemaName":"HALO","sxml":""}