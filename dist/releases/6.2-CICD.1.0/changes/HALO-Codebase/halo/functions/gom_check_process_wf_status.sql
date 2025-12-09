-- liquibase formatted sql
-- changeset HALO:1764243452967 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_check_process_wf_status.sql
-- sqlcl_snapshot src/database/halo/functions/gom_check_process_wf_status.sql:null:cbb111f4fcecdb5e9a8d6f78ac36c6580b84fb5c:create

create or replace function halo.gom_check_process_wf_status (
    p_process_record_id in number
) return number is 
------------------------------------------------ 
-- Purpose:            Check if process record has linked task records. Return 1 true and 0 if false. 
-- Input/Output:       p_process_record_id: Process record ID (from GOM_PROCESS_MASTER) 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
    wf_status_check number;
begin
    select
        count(*)
    into wf_status_check
    from
        gom_wf_task_instance
    where
        wf_task_processrecordid = p_process_record_id;

    if wf_status_check > 0 then
        return 1; -- process record is linked to workflow task record 
    else
        return 0; -- process record is not linked to workflow task record 
    end if;
end;
/

