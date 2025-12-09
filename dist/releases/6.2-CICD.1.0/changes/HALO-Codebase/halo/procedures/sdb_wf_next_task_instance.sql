-- liquibase formatted sql
-- changeset HALO:1764246562595 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\sdb_wf_next_task_instance.sql
-- sqlcl_snapshot src/database/halo/procedures/sdb_wf_next_task_instance.sql:null:1634c69e1fb20ad4fa4b2b9060a7520a1142e143:create

create or replace procedure halo.sdb_wf_next_task_instance (
    task_id                in number,
    workflow_id            in number,
    processrecord_id       in number,
    processrecord_revision in number,
    origin_id              in number default null,
    notes                  in varchar2 default null,
    v_instance_id          out number
) is 
  ------------------------------------------------ 
  -- Purpose:            This procedure creates the next task instance for the provided process record specifically for the SDB integration. 
  --                     The procedure is different from the normal GOM_WF_NEW_TASK_INSTANCE procedure as it returns the id of the created instance and adds notes to the created task instance. 
  -- Input/Output:        
  --  IN: task_id: ID of the current task 
  --  IN: workflow_id: workflow ID of the task to be created 
  --  IN: processrecord_id: processrecord ID of the task to be created 
  --  IN: prec_revision: Revision of the processrecord 
  --  IN: origin_id: Origin ID of the task to be created 
  --  IN: notes: notes to apply to the task 
  --  OUT: v_instance_id_out: ID of the instance created     
  -- Version:            1.0, 2018-02-03 
  -- Changes:            1.0, Created (PSP) 
  --                     2.0 2020-03-29 PSP: origin_id obsoleted (obsolete in HALO 2.2) 
  ------------------------------------------------ 
    v_next_task_id gom_wf_tasks.wf_task_id%type;
begin
    v_next_task_id := gom_wf_nexttaskid(workflow_id, task_id);
    if nvl(v_next_task_id, 0) > 0 then
        sdb_wf_new_task_instance(
            workflow_id       => workflow_id,
            task_id           => v_next_task_id,
            processrecord_id  => processrecord_id,
            prec_revision     => processrecord_revision,
            origin_id         => origin_id,
            notes             => notes,
            v_instance_id_out => v_instance_id
        );

    end if;

exception
    when others then
        gom_write_log('ERROR: SDB_WF_NEXT_TASK_INSTANCE: Unexpected error ' || substr(sqlerrm, 1, 2000));
end;
/

