-- liquibase formatted sql
-- changeset HALO:1764243468340 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_instance_master_id.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_instance_master_id.sql:null:64178e502b89a78a38eeeda75e9a886963e849a3:create

create or replace function halo.gom_get_instance_master_id (
    p_instance_id in number
) return number is 
------------------------------------------------ 
-- Purpose:            Returns the master_id from the task instance id 
-- Input/Output:       p_instance_id: ID of the task instance 
-- Changes:            1.0, 2019-08-30 Created (PSP) 
------------------------------------------------ 
    l_master_id number;
begin
    select
        wf_task_processrecordid
    into l_master_id
    from
        gom_wf_task_instance
    where
        wf_task_instance_id = p_instance_id;

    return l_master_id;
exception
    when no_data_found then
        return null;
end;
/

