-- liquibase formatted sql
-- changeset HALO:1764246490649 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_get_wf_info.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_get_wf_info.sql:null:ea682cd84d5ceedcdce4ea56c9a332729da517d6:create

create or replace procedure halo.gom_get_wf_info (
    v_wf_id      in gom_wf.wf_id%type,
    v_wf_task_id out gom_wf.wf_id%type
) as 
------------------------------------------------ 
-- Purpose:           Retrieves the first workflow task from the workflow configuration 
-- Input/Output:      v_wf_id: Workflow ID 
--                    v_wf_task_id: OUT parameter returning the first workflow task of the workflow  
--                    v_wf_task_id: Id of the first workflow task 
-- Changes:           1.0, 2018-12-13 Created (PSP) 
--                    2.0, 2019-06-09 Error handling added (PSP)   
  --                  3.0, 2020-06-01 (PSP) Added filter to remove disabled task steps in the wf task query (HALO 2.2 / Defect Testdefect-24242) 
------------------------------------------------  
begin
    begin
        v_wf_task_id := gom_get_first_wf_task_id(v_wf_id);
    exception
        when no_data_found then
            gom_write_log('ERROR: GOM_GET_WF_INFO: No task are configured for WF_ID ' || v_wf_id);
            raise_application_error(-20000, 'The workflow cannot be initiated - no tasks are configured for the workflow');
    end;
end;
/

