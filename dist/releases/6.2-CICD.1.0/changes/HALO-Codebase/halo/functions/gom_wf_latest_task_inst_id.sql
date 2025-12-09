-- liquibase formatted sql
-- changeset HALO:1764246101992 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_wf_latest_task_inst_id.sql
-- sqlcl_snapshot src/database/halo/functions/gom_wf_latest_task_inst_id.sql:null:add0e840bea40ac8ee01c28684ffb0972bc807e0:create

create or replace function halo.gom_wf_latest_task_inst_id (
    p_master_id in number
) return varchar2 is
------------------------------------------------
-- Purpose:            Get the ID of the current task instance for a process record
-- Input/Output:       p_master_id: ID of the process record for which to get the current task instance ID
-- Version:            1.0, 18-08-2021
-- Changes:            1.0, Created (PSP) JIRA HAL-64
------------------------------------------------
    v_wf_task_instance_id gom_wf_task_instance.wf_task_instance_id%type;
begin
    select
        max(wf_task_instance_id)
    into v_wf_task_instance_id
    from
        gom_wf_task_instance
    where
        wf_task_processrecordid = p_master_id;

    return v_wf_task_instance_id;
exception
    when no_data_found then
        return null;
end;
/

