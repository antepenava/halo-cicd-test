-- liquibase formatted sql
-- changeset HALO:1764324986510 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\sdb_set_current_wf_task.sql
-- sqlcl_snapshot src/database/halo/procedures/sdb_set_current_wf_task.sql:null:0f6f152446e1d0e55d5c3f7567bfe8908e703cf5:create

create or replace procedure halo.sdb_set_current_wf_task (
    p_master_id       in number,
    p_wf_task_id      in number,
    p_run_automations in number default 1
) is 
  ------------------------------------------------ 
  -- Purpose:            This procedure sets the HALO workflow state of an ICSR - based on the Task ID provided. The case will automatically be routed to the task, and possible workflow switch is handled as well.
  --                     If the current record (p_master_id) is in a completed state, the record is upversioned (new revision) before routing.
  -- Input/Output:        
  -- IN:                 p_master_id: ID of the ICSR record in HALO, p_wf_task_id: ID of the new workflow task (i.e. "Data entry") 
  -- Version:            1.0, Created (PSP) 2020-05-12 HALO 2.2 
  --                     2.0, Added p_routeback, PSP, HALO 3.0 
  --                     3.0, 2022-06-08 PSP JIRA-HLP-1360 Updated to support automation skip (leaves the automations to backend job rather than running realtime). p_run_automations - default is 1 (run automations) 
  --                     4.0, 2022-08-29 PSP, JIRA https://insife.atlassian.net/browse/HLP-2181 - Updated to make workflow ID obsolete (kept for backwards compatibility)
  --                                          v_procAllocated removed  
  --                     5.0, 2023-04-10 PSP, Added handling of cases just created where worfklow is not started (v_rev1InstanceEntries)   https://insife.atlassian.net/browse/HLP-4567
  ------------------------------------------------ 

    v_wf_id                  number;
    v_current_task_id        number;
    v_current_task_sortorder number;
    v_new_task_id            number;
    v_new_task_sortorder     number;
    v_new_instance_id        number;
    v_routeback              number;
    v_run_automations        number := p_run_automations;
    v_rev1instanceentries    number := 0;
    v_wf_task_instance_id    number;
    v_revision               number := gom_current_prec_revision(p_master_id);
    v_instance_id            number;
begin 
 
    -- Set security context 
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
    begin
        select
            wf_id
        into v_wf_id
        from
            gom_wf_tasks
        where
            wf_task_id = p_wf_task_id;

    exception
        when others then 
            -- Legacy - kept for backwards compatibility (if value is available it will be used as default, if no task is provided)
            v_wf_id := to_number ( gom_get_common_profile_value('HALO-Argus Integration Config - ICSR', 'Workflow ID') );
    end;
 
    -- Write to log file 
    gom_write_log('INFO: SDB_SET_CURRENT_WF_TASK Processing ICSR data for record: '
                  || p_master_id
                  || '. WF ID: '
                  || v_wf_id
                  || '. HALO Task ID: ' || p_wf_task_id); 
    -- Start update 
    if
        p_master_id is not null
        and p_wf_task_id is not null
        and v_wf_id is not null
    then 
 
       -- Get current workflow task 
        begin
            v_current_task_id := gom_wf_current_task_id(p_master_id);
            select
                wf_task_sortorder
            into v_current_task_sortorder
            from
                gom_wf_tasks
            where
                wf_task_id = v_current_task_id;

        exception
            when no_data_found then
                v_current_task_id := null; -- Not in workflow 
                gom_write_log('INFO: SDB_SET_CURRENT_WF_TASK HALO Record'
                              || p_master_id || ' is not in active workflow.');
        end; 
 
       -- Get new workflow Task  
        begin
            select
                wf_task_id,
                wf_task_sortorder
            into
                v_new_task_id,
                v_new_task_sortorder
            from
                gom_wf_tasks
            where
                    wf_task_id = p_wf_task_id
                and nvl(wf_task_disabled, 0) = 0;

        exception
            when no_data_found then
                v_new_task_id := null; -- No matching workflow state in HALO 
                gom_write_log('INFO: SDB_SET_CURRENT_WF_TASK HALO task not found for Argus workflow state. Stay on existing step. HALO Task ID: ' || p_wf_task_id
                );
        end; 
 
        -- Get current task instance id 
        begin
            v_wf_task_instance_id := gom_wf_current_task_inst_id(p_master_id);
        exception
            when no_data_found then
                v_wf_task_instance_id := null;
        end;

        if nvl(v_current_task_sortorder, 0) > nvl(v_new_task_sortorder, 0) then
            v_routeback := 1;
        else
            v_routeback := 0;
        end if;
        
        -- Make sure that we are in active workflow 
        if v_wf_task_instance_id is not null then 
 
        -- record is not in active workflow -> create new task 
            if v_current_task_id is null then
                sdb_wf_new_task_instance(
                    task_id           => v_new_task_id,
                    workflow_id       => null,
                    processrecord_id  => p_master_id,
                    prec_revision     => v_revision,
                    v_instance_id_out => v_new_instance_id,
                    p_run_automations => v_run_automations
                );

                gom_write_log('INFO: SDB_SET_CURRENT_WF_TASK: record is not in active workflow -> created new task instance:  '
                              || v_new_instance_id
                              || ' for record ID ' || p_master_id);
            end if; 
 
        -- New task ID is equal to the existing task -> Do nothing 
            if
                v_current_task_id is not null
                and v_new_task_id = v_current_task_id
            then
                gom_write_log('INFO: SDB_SET_CURRENT_WF_TASK: New task ID is equal to the existing task -> Do nothing!. Instance: '
                              || v_new_instance_id
                              || ' for record ID ' || p_master_id);
            end if; 
 
        -- New task ID is different from the existing task -> Complete and move to the next workflow task (bypass intermediate steps)  
            if
                v_current_task_id is not null
                and v_new_task_id <> v_current_task_id
            then
                sdb_complete_wf_step(v_wf_task_instance_id, v_routeback);
                gom_write_log('INFO: SDB_SET_CURRENT_WF_TASK: New task ID is different from the existing task -> Complete and move to the next workflow task. Instance:  '
                              || v_wf_task_instance_id
                              || ' for record ID ' || p_master_id); 
                 
                -- Create the new task received from Argus 
                sdb_wf_new_task_instance(
                    task_id           => v_new_task_id,
                    workflow_id       => null,
                    processrecord_id  => p_master_id,
                    prec_revision     => v_revision,
                    v_instance_id_out => v_new_instance_id,
                    p_run_automations => v_run_automations
                );

                gom_write_log('INFO: SDB_SET_CURRENT_WF_TASK: Record processing - created new task record (Task ID: '
                              || p_wf_task_id
                              || ')'
                              || v_new_instance_id
                              || ' for record ID ' || p_master_id);

            end if; 
 
        
        -- Not in active workflow
        else -- Trigger default workflow initial task

            -- Check if this is a new record where the workflow was never started
            select
                count(1)
            into v_rev1instanceentries
            from
                gom_wf_task_instance
            where
                    wf_task_processrecordid = p_master_id
                and v_revision = 1
                and process_record_revision = v_revision;

            if v_rev1instanceentries = 0 then
                sdb_wf_new_task_instance(
                    task_id           => v_new_task_id,
                    workflow_id       => v_wf_id,
                    processrecord_id  => p_master_id,
                    prec_revision     => v_revision,
                    v_instance_id_out => v_new_instance_id,
                    p_run_automations => v_run_automations
                );

                gom_write_log('INFO: SDB_SET_CURRENT_WF_TASK: Workflow started on new case ' || p_master_id);
            else
                gom_restart_workflow(
                    p_master_wf_id => v_wf_id,
                    p_master_id    => p_master_id,
                    p_new_revision => v_revision
                );
                gom_write_log('INFO: SDB_SET_CURRENT_WF_TASK: Restarted workflow for '
                              || p_master_id
                              || '. New revision: ' || v_revision);
            end if;

        end if;

        gom_write_log('INFO: SDB_SET_CURRENT_WF_TASK record processing finalized for record '
                      || p_master_id
                      || '. New workflow instance ID: ' || v_new_instance_id);
    end if;

end;
/

