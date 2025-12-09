-- liquibase formatted sql
-- changeset HALO:1764246561005 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\sdb_complete_wf_step.sql
-- sqlcl_snapshot src/database/halo/procedures/sdb_complete_wf_step.sql:null:453f4991bc0485d91e30b1d34fc9fde82cf1fd2c:create

create or replace procedure halo.sdb_complete_wf_step (
    p_wf_task_instance_id in number,
    p_routeback           in number default 0
) is 
  ------------------------------------------------ 
  -- Purpose:            Completes a workflow step. This procedure is used only for the SDB integration and wraps around the GOM_WF_INSTANCE_COMPLETE Procdure. 
  --                     The wrapper retrieves many of the input parameters for GOM_WF_INSTANCE_COMPLETE 
  -- Input/Output:        
  -- Version:            1.0, 2018-02-03 
  -- Changes:            1.0, Created (PSP) 
  --                     2.0, added p_routeback, PSP, HALO 3.0
  ------------------------------------------------ 
    v_duedate                 gom_wf_task_instance.wf_task_instance_dueby%type;
    v_wf_id                   number;
    v_task_id                 number;
    v_process_record_id       number;
    v_process_record_revision number;
    v_origin_id               number;
begin 
    -- Get current step details 
    select
        wf_task_instance_dueby,
        wf_id,
        wf_task_instance_taskid,
        wf_task_processrecordid,
        process_record_revision
    into
        v_duedate,
        v_wf_id,
        v_task_id,
        v_process_record_id,
        v_process_record_revision
    from
        gom_wf_task_instance
    where
        wf_task_instance_id = p_wf_task_instance_id; 
    -- Complete current task 
    gom_wf_instance_complete(p_wf_task_instance_id, v_duedate, current_date, p_routeback);
exception
    when others then
        gom_write_log('ERROR: SDB_COMPLETE_WF_STEP: An error occurred when processing '
                      || p_wf_task_instance_id
                      || '. ' || substr(sqlerrm, 1, 2000));
end;
/

