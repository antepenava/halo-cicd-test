-- liquibase formatted sql
-- changeset HALO:1764246556925 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_wf_new_task_instance.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_wf_new_task_instance.sql:null:76447c783f210c0e408b84b7be6a5d728caf33f3:create

create or replace procedure halo.gom_wf_new_task_instance (
    task_id                in number,
    workflow_id            in number default null,
    processrecord_id       in number,
    processrecord_revision in number,
    origin_id              in number default null,
    p_run_automations      in number default 1
) is 
  ------------------------------------------------ 
  -- Purpose:          Creates a new workflow task instance 
  -- Detailed logic: 
  -- 1. Create the new task instance 
  -- 2. Trigger email notification (call email functionality) 
  -- 3. Trigger action list generation (call action list functionality) 
   
  -- Input/Output:          
  --  task_id: ID of the task to be created 
  --  workflow_id: workflow ID of the task to be created 
  --  processrecord_id: processrecord ID of the task to be created 
  --  processrecord_revision: Revision of the processrecord 
  --  origin_id: Origin ID of the task to be created 
  --  route: 1 to run routing rules on target step (default). 0 to route without evaluating any rules.
  -- Changes:          1.0, 2018-12-13 Created (PSP) 
  --                   2.0, 2019-06-23 (PSP) Updated to remove assigned user on routing when the assigned user no longer has access to the record task 
  --                   3.0, 2020-03-29 PSP: HALO 2.2 Updated to obsolete origin_id (no longer used, since territories are only maintained on the process record)  
  --                   4.0, 2021-04-21 PSP: HALO 3.0, Removed GOM_WF_NEW_INSTANCE_ACTIONLIST 
  --                   5.0, 2021-09-21 PSP, Added call to GOM_HALOBOT_JOB_INSTANCE
  --                   6.0, 2021-12-12 PSP, Updated to allow missing wf_id (i.e. when switching workflows)
  --                   7.0, 2021-12-13 PSP, Updated to wrap around SDB_WF_NEW_TASK_INSTANCE 
  --                   8.0, 2023-06-02 PSP, added p_run_automations, HLP-5045
  
  ------------------------------------------------ 
    v_wf_task_instance_id number;
begin
    sdb_wf_new_task_instance(task_id, workflow_id, processrecord_id, processrecord_revision, origin_id,
                             null, v_wf_task_instance_id, p_run_automations);
end;
/

