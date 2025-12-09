-- liquibase formatted sql
-- changeset HALO:1764246101628 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_wf_current_task_id.sql
-- sqlcl_snapshot src/database/halo/functions/gom_wf_current_task_id.sql:null:226f719a66b13b0db90d7206bf3be91659af4bc3:create

create or replace function halo.gom_wf_current_task_id (
    p_wf_task_processrecordid in number
) return number is 
------------------------------------------------ 
-- Purpose:            Get the ID of the current task for a process record 
-- Input/Output:       p_wf_task_processrecordid: ID of the process record for which to get the current task ID 
-- Changes/version:    1.0, Created (PSP) 
--                     2.0 2019-08-17 (PSP): Changed return type to NUMBER  
--                     3.0 2020-02-10 (PSP): HALO 2.2 Updated to return null if no data are found (error handling)    
------------------------------------------------ 
    v_wf_task_instance_taskid gom_wf_task_instance.wf_task_instance_taskid%type;
begin
    select
        wf_task_instance_taskid
    into v_wf_task_instance_taskid
    from
        gom_wf_task_instance
    where
            wf_task_processrecordid = p_wf_task_processrecordid
        and nvl(wf_task_instance_completed, 0) = 0;

    return v_wf_task_instance_taskid;
exception
    when no_data_found then
        return null;
end;
/

