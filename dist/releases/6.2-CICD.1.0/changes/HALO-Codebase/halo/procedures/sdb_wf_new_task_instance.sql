-- liquibase formatted sql
-- changeset HALO:1764246562502 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\sdb_wf_new_task_instance.sql
-- sqlcl_snapshot src/database/halo/procedures/sdb_wf_new_task_instance.sql:null:ad0e6a4381bdc27e6a251bbf363a7b7802870fe8:create

create or replace procedure halo.sdb_wf_new_task_instance (
    task_id           in number,
    workflow_id       in number, -- Legacy - we now pull the workflow ID from the task id 
    processrecord_id  in number,
    prec_revision     in number,
    origin_id         in number default null, -- Not used (HALO 2.2) 
    notes             in varchar2 default null,
    v_instance_id_out out number,
    p_run_automations in number default 1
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
  --  v_evaluate_current_step: Set to 1 to complete assess routing rules on the current step (used for intake integrations))
  -- Changes:          1.0, 2018-12-13 Created (PSP) 
  --                   2.0, 2019-06-23 (PSP) Updated to remove assigned user on routing when the assigned user no longer has access to the record task 
  --                   3.0, 2020-03-29 PSP: HALO 2.2 Updated to obsolete origin_id (no longer used, since territories are only maintained on the process record)  
  --                   4.0, 2021-04-21 PSP: HALO 3.0, Removed GOM_WF_NEW_INSTANCE_ACTIONLIST 
  --                   5.0, 2021-09-21 PSP, Added call to GOM_HALOBOT_JOB_INSTANCE
  --                   6.0, 2021-12-12 PSP, Updated to allow missing wf_id (i.e. when switching workflows)
  --                   7.0, 2021-12-13 psp, Updated to align with GOM_WF_NEW_TASK_INSTANCE 
  --                   7.1, 2022-01-09 PSP, Updated to auto-assign cases on new instance (JIRA HLP-490) 
  --                   8.0, 2022-03-24 PSP, Updated to calculate workflow due date if not already set (due dates are reset on new case revisions). General HALO 4.0 consolidation.
  --                   9.0, 2022-04-03 PSP, Updated to calculate tags - this ensures that tags and titles are autocalculated in all situations
  --                   10.0, 2022-06-07 PSP, Updated to re-calculate due date when routing to a new workflow task JIRA HLP-1323
  --                   11.0, 2022-06-08 PSP JIRA-HLP-1360 Updated to support automation skip (leaves the automations to backend job rather than running realtime). p_run_automations - default is 1 (run automations) 
  --                   12.0, 2023-01-02 PSP, https://insife.atlassian.net/browse/HLP-3315 Updated to remove workflow completed flag (this might be set, if coming from the last step in a workflow) 
  --                                           (internal note: Parameter naming should be updated, this is not urgent though)   
  --                   13.0, 2023-09-22 JD: fix updating master_due_date on record creation
  --                   14.0  2023-12-08 VK, HLP-7221 Added commits to decrease table locks in long running automation chains
  --                   15.0, 2024-03-11 JD: HLP-7093, New table GOM_PROCESS_MASTER_X_ASSIGNEE for multi-user assignment
  ------------------------------------------------ 
    v_count              number;
    v_instance_id        number;
    v_days_allocated     number;
    v_task_id            number := task_id;
    v_wf_id              number := workflow_id; -- Legacy assignment of workflow ID - this is now overwritten by the WF_ID for the provided task ID
    v_wf_id_current      number;
    v_master_coreprocess number;
    v_master_type        number;
    l_master_duedate     date;
begin 
  -- Get workflow specific values to sync. Process, Workflow ID and Types
    select
        master_wf_id
    into v_wf_id_current
    from
        gom_process_master
    where
            master_id = processrecord_id
        and current_revision = 1;

    select
        wf_id
    into v_wf_id
    from
        gom_wf_tasks
    where
        wf_task_id = v_task_id;

    select
        wf_coreprocess
    into v_master_coreprocess
    from
        gom_wf
    where
        wf_id = v_wf_id;

    begin
        select
            lv_numval1
        into v_master_type
        from
            gom_lv
        where
                lv_refid = 10 -- master types
            and lv_numval2 = v_wf_id
            and lv_charval1 = (
                select
                    lv_charval1
                from
                    gom_lv
                where
                        lv_refid = 10
                    and lv_numval1 in (
                        select
                            master_type
                        from
                            gom_process_master
                        where
                                current_revision = 1
                            and master_id = processrecord_id
                    )
            );

    exception
        when others then
            v_master_type := null;
    end;

    select
        count(*)
    into v_count
    from
        gom_wf_task_instance
    where
            wf_id = v_wf_id
        and wf_task_instance_taskid = task_id
        and wf_task_processrecordid = processrecord_id
        and process_record_revision = prec_revision
        and wf_task_instance_completed = 0;

    if
        v_count = 0
        and task_id is not null
    then
        if v_wf_id_current != v_wf_id then
            update gom_process_master
            set
                master_wf_id = v_wf_id,
                master_type = v_master_type,
                master_coreprocess = v_master_coreprocess
            where
                    master_id = processrecord_id
                and current_revision = 1;
        -- Update master workflow (needed in case we switch workflow)
            l_master_duedate := calculate_workflow_due_date(processrecord_id);
            update gom_process_master
            set
                master_duedate = l_master_duedate
            where
                    master_id = processrecord_id
                and current_revision = 1;

        end if;

        v_days_allocated := gom_wf_dynamic_task_duedate(task_id, processrecord_id, prec_revision);
        insert into gom_wf_task_instance (
            wf_id,
            wf_task_instance_taskid,
            wf_task_processrecordid,
            process_record_revision,
            wf_task_instance_groupid,
            wf_task_instance_escalateid,
            wf_task_instance_completed,
            wf_task_instance_dueby,
            wf_task_instance_escalateby,
            wf_task_instance_completedlate,
            wf_task_instance_routedback,
            wf_task_instance_nullified
        ) values ( v_wf_id,
                   task_id,
                   processrecord_id,
                   prec_revision,
                   (
                       select
                           wf_task_assignment_1
                       from
                           gom_wf_tasks
                       where
                           wf_task_id = task_id
                   ),
                   (
                       select
                           wf_task_escalation
                       from
                           gom_wf_tasks
                       where
                           wf_task_id = task_id
                   ),
                   0,
                   current_timestamp + v_days_allocated,
                   current_timestamp + (
                       select
                           wf_task_escalatedays
                       from
                           gom_wf_tasks
                       where
                           wf_task_id = task_id
                   ) + v_days_allocated,
                   0,
                   0,
                   0 ) returning wf_task_instance_id into v_instance_id;

        v_instance_id_out := v_instance_id;
        -- Set workflow attributes (This might be set to complete if routing from the last step in a workflow)
        update gom_process_master
        set
            master_workflow_complete = 0
        where
                master_id = processrecord_id
            and current_revision = 1;
        -- Email notification 
        gom_task_notification(v_instance_id); 

        -- Remove assigned person on the process record if the user do not have access to the new task 
        /*        
        change due to ORA-01732: data manipulation operation not legal on this view 

        update gom_process_master set MASTER_USER_ID = null
        where master_id = processrecord_id  
        and current_revision = 1
        and GOM_USER_TASK_ACCESS(task_id => v_task_id, user_id => master_user_id, territory_id => null) < 2; 
        */
        select
            count(*)
        into v_count
        from
            gom_process_master
        where
                master_id = processrecord_id
            and current_revision = 1
            and gom_user_task_access(
                task_id      => v_task_id,
                user_id      => master_user_id,
                territory_id => null
            ) < 2;

        if v_count > 0 then
            update gom_process_master
            set
                master_user_id = null
            where
                    master_id = processrecord_id
                and current_revision = 1;

        end if;

		 /*HLP-7093: remove from multi-assignment table*/
        for z in (
            select
                gxa_master_user_id
            from
                gom_process_master_x_assignee
            where
                    gxa_master_id = processrecord_id
                and gxa_revision = prec_revision
        ) loop
            if gom_user_task_access(
                task_id      => v_task_id,
                user_id      => z.gxa_master_user_id,
                territory_id => null
            ) < 2 then
                delete from gom_process_master_x_assignee
                where
                        gxa_master_id = processrecord_id
                    and gxa_revision = prec_revision
                    and gxa_master_user_id = z.gxa_master_user_id;

            end if;
        end loop;

        --------------------------------------------------
        -- check for automators - run if available
        -- OBS: This may iteratively call COM_COMPLETE_WF_STEP via automations. This means that a workflow can run through several steps before completing!
        --------------------------------------------------
        if p_run_automations = 1 then
            gom_halobot_job_instance(p_wf_task_instance_id => gom_wf_current_task_inst_id(processrecord_id));
            --COMMIT; --HLP-7221 Test to see if commiting between tasks increases performance
        end if;

        l_master_duedate := calculate_workflow_due_date(processrecord_id);
        update gom_process_master
        set
            master_duedate = l_master_duedate
        where
                master_id = processrecord_id
            and current_revision = 1
            and master_duedate is null;

        gom_execute_tags(
            p_master_id  => processrecord_id,
            p_wf_task_id => task_id
        );
    end if;

exception
    when others then
        gom_write_log('ERROR: Error in GOM_WF_NEW_TASK_INSTANCE: Parameters: Task ID: '
                      || task_id
                      || ', Workflow ID: '
                      || v_wf_id
                      || ', Process record id: '
                      || processrecord_id
                      || '(Revision '
                      || prec_revision
                      || '), Origin ID: '
                      || origin_id
                      || '. Error details: ' || substr(sqlerrm, 1, 2000));

        raise;
end;
/

