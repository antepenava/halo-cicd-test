-- liquibase formatted sql
-- changeset HALO:1764324915853 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_complete_wf_step_new_task.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_complete_wf_step_new_task.sql:null:52bbb8649a4e683edc8671e270d9d0092a91d2fb:create

create or replace procedure halo.gom_complete_wf_step_new_task (
    p_wf_task_instance_id in number,
    p_wf_next_task_id     in number default null,
    p_completed_time      in timestamp,
    p_new_revision        in number default 1,
    p_run_automations     in number default 1
) is 
  ------------------------------------------------ 
  -- Purpose:           Completes a Workflow task step AND create the next step in the workflow based on the provided task ID. Creates a new process record revision if p_new_revision = 1 
  -- Input/Output:      p_wf_task_instance_id: Task instance to complete 
  -- Changes:           1.0 2018-12-13 Created (PSP) 
  --                    2.0 2019-08-20 PSP Updated logic (bug fix) to ensure that the workflow id of the new workflow is inserted into the record. Halo 2.1: Check of Origin ID added.  
  --                    3.0, 2020-03-29 PSP: Removed origin_id (obsolete in HALO 2.2)  
  --                    4.0, 2021-02-08 PSP: Updated function to allow switch in process, HALO 3.0
  --                    5.0, 2021-10-05, PSP: Updated to sync. types when switching workflow, updated to clear workflow completed flag JIRA HAL-104
  --                    5.1, 2022-01-29, PSP, General 4.0 update: default next task ID if not provided
  --                    5.2, 2022-03-30, PSP, Updated to handle a call on a record where the workflow is not in progress
  --                    5.3, 2023-06-02, PSP, Added p_run_automations, HLP-5045
  --                    5.4, 2023-09-22, JD: Fix issue HLP-6377 - workflow due date is not updating when changing the wf
  ------------------------------------------------ 
    v_duedate                 gom_wf_task_instance.wf_task_instance_dueby%type;
    v_wf_id                   number;
    v_new_wf_id               number;
    v_task_id                 number;
    v_process_record_id       number;
    v_process_record_revision number;
    v_wf_core_process         number;
    v_type_id                 number;
    v_next_wf_task_id         number := p_wf_next_task_id;
    v_run_automations         number := p_run_automations;
    v_master_duedate          date;
begin 
  -- Get current step details 
    if p_wf_task_instance_id is not null then
        begin
            select
                wf_task_instance_dueby,
                wf_task_instance_taskid,
                wf_task_processrecordid,
                process_record_revision,
                wf_id
            into
                v_duedate,
                v_task_id,
                v_process_record_id,
                v_process_record_revision,
                v_wf_id
            from
                gom_wf_task_instance
            where
                wf_task_instance_id = p_wf_task_instance_id;

        exception
            when others then
                null;
        end;
    end if; 
   -- Default to next task if not provided
    if v_next_wf_task_id is null then
        v_next_wf_task_id := nvl(
            gom_wf_nexttaskid(v_wf_id, v_task_id),
            v_task_id
        );
    end if;
    
  -- Get the workflow ID for the new workflow task 
    begin
        select
            wf_id
        into v_new_wf_id
        from
            gom_wf_tasks
        where
            wf_task_id = v_next_wf_task_id;

    exception
        when others then
            raise_application_error(-20000, 'Worfklow for the provided task ID not found for ID ' || p_wf_task_instance_id);
    end;

    if v_new_wf_id <> v_wf_id then -- Check if switching to a new workflow 

        begin
            select
                wf_coreprocess
            into v_wf_core_process
            from
                gom_wf
            where
                wf_id = v_new_wf_id;

        exception
            when others then
                halo_db_logger.write_log('Core', 'HALO', null, 'GOM_COMPLETE_WF_STEP_NEW_TASK', 4,
                                         'ERROR: GOM_COMPLETE_WF_STEP_NEW_TASK - Unable to get process ID for workflow ID ' || v_new_wf_id
                                         );
        end;

        begin
            select
                lv_numval1
            into v_type_id
            from
                gom_lv
            where
                    lv_refid = 10 -- master types
                and lv_numval2 = v_new_wf_id
                and lv_charval1 = (
                    select
                        lv_charval1
                    from
                        gom_lv
                    where
                            lv_refid = 10
                        and lv_numval2 = v_wf_id
                        and lv_numval1 in (
                            select
                                master_type
                            from
                                gom_process_master
                            where
                                    current_revision = 1
                                and master_id = v_process_record_id
                        )
                );

        exception
            when others then
                halo_db_logger.write_log('Core', 'HALO', null, 'GOM_COMPLETE_WF_STEP_NEW_TASK', 4,
                                         'ERROR: GOM_COMPLETE_WF_STEP_NEW_TASK - Unable to get type for workflow ID ' || v_new_wf_id)
                                         ;
        end;

        if
            p_new_revision = 1
            and p_wf_task_instance_id is not null
        then 
          -- Complete entire workflow 
            gom_wf_instance_allcomplete(p_wf_task_instance_id, v_duedate, p_completed_time); 
          -- Create new revision 
            v_process_record_revision := gom_new_proc_rec_revision(v_process_record_id);
        elsif p_wf_task_instance_id is not null then 
        -- Complete current task 
            gom_wf_instance_complete(p_wf_task_instance_id, v_duedate, p_completed_time);
        end if; 
       
      -- Set new workflow ID on process record 
        update gom_process_master
        set
            master_workflow_complete = 0,
            master_wf_id = v_new_wf_id,
            master_coreprocess = v_wf_core_process,
            master_type = v_type_id
        where
                master_id = v_process_record_id
            and revision = v_process_record_revision;
      -- update master due date
        v_master_duedate := calculate_workflow_due_date(v_process_record_id);
        update gom_process_master
        set
            master_duedate = v_master_duedate
        where
                master_id = v_process_record_id
            and current_revision = 1;

    elsif p_wf_task_instance_id is not null then 
        -- Complete current task 
        gom_wf_instance_complete(p_wf_task_instance_id, v_duedate, p_completed_time);
    end if; 
   
  -- Create new task 
    gom_wf_new_task_instance(
        workflow_id            => v_new_wf_id,
        task_id                => v_next_wf_task_id,
        processrecord_id       => v_process_record_id,
        processrecord_revision => v_process_record_revision,
        p_run_automations      => v_run_automations
    );

end;
/

