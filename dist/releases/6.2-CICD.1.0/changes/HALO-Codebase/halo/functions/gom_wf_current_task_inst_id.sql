-- liquibase formatted sql
-- changeset HALO:1764246101709 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_wf_current_task_inst_id.sql
-- sqlcl_snapshot src/database/halo/functions/gom_wf_current_task_inst_id.sql:null:b86b152d7f83a479ba663eeafee549b8a7fbe398:create

create or replace function halo.gom_wf_current_task_inst_id (
    p_wf_task_processrecordid in number
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Get the ID of the current task instance for a process record 
-- Input/Output:       p_wf_task_processrecordid: ID of the process record for which to get the current task instance ID 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
    v_wf_task_instance_id gom_wf_task_instance.wf_task_instance_id%type;
begin
    select
        wf_task_instance_id
    into v_wf_task_instance_id
    from
        gom_wf_task_instance
    where
            wf_task_processrecordid = p_wf_task_processrecordid
        and nvl(wf_task_instance_completed, 0) = 0;

    return v_wf_task_instance_id;
exception
    when no_data_found then
        return null;
end;
/

