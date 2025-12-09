-- liquibase formatted sql
-- changeset HALO:1764324915671 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_complete_wf_step.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_complete_wf_step.sql:null:c043d1c3842a8099caca589ed82e23d501b0bc21:create

create or replace procedure halo.gom_complete_wf_step (
    p_wf_task_instance_id   in number,
    p_completed_time        in timestamp,
    p_evaluate_current_step in number default 0
) is 
  ------------------------------------------------ 
  -- Purpose:           Completes a Workflow task step AND create the next step in the workflow. This procedure is the main procedure for handling automatic routing tasks and conditional workflow steps.
  -- Input/Output:      p_wf_task_instance_id: Task instance to complete 
  --                    p_evaluate_current_step: Yes, 1, then evaluate the current step (used by integrations / intake)
  -- Version:            1.0, 2018-12-13 
  -- Changes:            1.0, Created (PSP) 
  --                     2.0, 2019-11-06 PSP, Updated due to HALO 2.1 (added alignment of origin ID to make sure that the task instance is always aligned with the origin of the record) 
  --                     2.0, 2020-03-29 PSP: Removed origin_id as this field is now obsolete (HALO 2.2)       
  --                     3.0, 2020-12-21 PSP: Minor update to error logging (HALO 2.3.2) 
  --                     4.0, 2021-08-19 PSP: Added support for conditional steps (JIRA HALO-66) (Added condition parameter (3rd parameter) on GOM_WF_NEXTTASKID)
  --                     5.0, 2021-12-03 PSP: Updated to check if last step, and complete workflow if true. 
  --                     5.1, 2021-12-13 PSP: Added p_evaluate_current_step
  --                     5.2, 2021-12-20 PSP: Updated to always stop at first workflow step in a workflow (i.e., when routing to step one in a new workflow, we stop)
  --                     5.3, 2022-01-09 PSP: Added auto-assignment
  --                     5.4, 2022-03-28 PSP: Removed auto-assignment, updated routing icon
  --                     6.0, 2023-04-12 PSP: HLP-4267: Updated routing comments
  --                     6.1, 2025-08-06 DH:  HLP-13702 : Added wf_id calculation
  ------------------------------------------------ 
    v_duedate                 gom_wf_task_instance.wf_task_instance_dueby%type;
    v_wf_id                   number;
    v_task_id                 number;
    v_new_task_id             number;
    v_process_record_id       number;
    v_process_record_revision number;
    v_conditional             number;
    v_last_step_so            number;
    v_first_step_so           number;
    v_current_so              number;
    v_dueby                   timestamp;
    v_step_type               number;
    v_iteration               number := 0;
    v_err                     varchar2(100);
    v_complete_step           number;
    v_route_to_wf_task_id     number;
    v_task_name               varchar2(500);
    v_automation              number;
    v_keyword                 varchar2(500);
    v_route_icon              varchar2(20) := 'Auto-routing to';
begin
    v_err := 'Retrieving current task';
  -- Get current step details 
    select
        wf_task_instance_dueby,
        wf_task_instance_taskid,
        wf_task_processrecordid,
        process_record_revision,
        (
            select
                wf_task_sortorder
            from
                gom_wf_tasks
            where
                wf_task_id = wf_task_instance_taskid
        ) wf_task_sortorder,
        (
            select
                min(wf_task_sortorder)
            from
                gom_wf_tasks
            where
                    wf_id = wf_id
                and nvl(wf_task_disabled, 0) = 0
        ) first_wf_task_sortorder,
        wf_task_instance_dueby
    into
        v_duedate,
        v_task_id,
        v_process_record_id,
        v_process_record_revision,
        v_current_so,
        v_first_step_so,
        v_dueby
    from
        gom_wf_task_instance
    where
            wf_task_instance_id = p_wf_task_instance_id
        and nvl(wf_task_instance_completed, 0) = 0;

    v_err := 'Get next ID';
    ---------------------------
    -- Evaluate next step - If routing is applicable then use the task id provided by the routing rules - otherwise to to next in workflow sequence.
    -- If we are in the first step of the workflow, then evaluate the current step first
    ---------------------------  
        ----------------------------------
        -- Get next workflow task
        ----------------------------------
    if p_evaluate_current_step = 1                  /* This handles completion from external integrations where we want to treat the current task as next */
    or v_current_so = v_first_step_so then      /* This condition handles manual completion of initial steps in the workflow */

        gom_validate_elements(
            p_page_id      => null,
            p_master_id    => v_process_record_id,
            p_element_name => null,
            p_task_id      => v_task_id
        );

        gom_execute_tags(
            p_master_id  => v_process_record_id,
            p_wf_task_id => v_task_id
        );
        gom_automatic_keyword_routing(
            p_wf_task_id      => v_task_id,
            p_master_id       => v_process_record_id,
            p_new_wf_task_id  => v_new_task_id,
            p_trigger_keyword => v_keyword
        );

        if v_new_task_id is null then
            v_new_task_id := gom_wf_nexttaskid(null, v_task_id);
        end if;
    else
        v_new_task_id := gom_wf_nexttaskid(null, v_task_id);
    end if;

    if v_new_task_id is not null then --HLP-13702
        select
            wf_id
        into v_wf_id
        from
            gom_wf_tasks
        where
            wf_task_id = v_new_task_id;

    end if;

    while
        v_new_task_id is not null
        and v_iteration < 30
    loop
        v_iteration := v_iteration + 1; -- Emergency brake to make sure we stop after 30 loops if the workflows are not properly configured
        v_err := 'Run validations, tags and routing rules';
        gom_validate_elements(
            p_page_id      => null,
            p_master_id    => v_process_record_id,
            p_element_name => null,
            p_task_id      => v_new_task_id
        );

        gom_execute_tags(
            p_master_id  => v_process_record_id,
            p_wf_task_id => v_new_task_id
        );
        v_err := 'Check if step is conditional';
            -- Get step attributes
        select
            nvl(wf_task_condition, 1),
            wf_task_bot_function,
            wf_task_name
        into
            v_step_type,
            v_automation,
            v_task_name
        from
            gom_wf_tasks
        where
                wf_task_id = v_new_task_id
            and wf_id = v_wf_id;
            ----------------------------
            -- Conditional step
            ----------------------------
        if
            v_step_type = 2
            and gom_validate_elements_count_total(
                p_val_wf_task_id => v_new_task_id,
                p_val_master_id  => v_process_record_id
            ) = 0
        then 
                    -- Add routing path to the history of the action
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => null,
                p_notes        => ' -> Skipping '
                           || v_task_name
                           || ' (Condition not fulfilled)',
                p_pending_jobs => null
            ); 
                    -- Conditional step - not fulfilled so we skip to next
            v_new_task_id := gom_wf_nexttaskid(null, v_new_task_id);
            continue;
            
            ----------------------------
            -- Automation step (not auto-complete only steps - these are processed last)
            ----------------------------
        elsif
            v_automation is not null
            and v_automation != 2
        then
                -- If the step has an automation (and is not conditional) then exit loop to run the step (the automator handles any further routing)
            exit;
            ----------------------------
            -- Routing rules (we avaluate these before the Completion automator)
            ----------------------------    
        else  
                -- check if we have any routing rules on the step
            v_route_to_wf_task_id := null;
            gom_automatic_keyword_routing(
                p_wf_task_id      => v_new_task_id,
                p_master_id       => v_process_record_id,
                p_new_wf_task_id  => v_route_to_wf_task_id,
                p_trigger_keyword => v_keyword
            );

            if v_route_to_wf_task_id is not null then
                select
                    wf_task_name
                into v_task_name
                from
                    gom_wf_tasks
                where
                    wf_task_id = v_route_to_wf_task_id;
                    -- Add routing path to the history of the action
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => null,
                    p_notes        => v_route_icon
                               || ' "'
                               ||(v_task_name)
                               || '" due to keyword "'
                               || upper(v_keyword)
                               || '"',
                    p_pending_jobs => null
                );

                v_new_task_id := v_route_to_wf_task_id;
                    -- Check if the next step is an initial step of the workflow - if so, stop! Otherwise continue to evaluate next routing rules
                select
                    wf_id
                into v_wf_id
                from
                    gom_wf_tasks
                where
                    wf_task_id = v_route_to_wf_task_id;

                if gom_get_first_wf_task_id(v_wf_id) = v_route_to_wf_task_id then
                    gom_update_task_notes(
                        p_instance_id  => p_wf_task_instance_id,
                        p_flag         => null,
                        p_notes        => ' -> Stop on initial workflow step',
                        p_pending_jobs => null
                    );

                    exit;
                else
                    continue;
                end if;

            else
                exit; -- No routing rules - and the step conditions are fulfiled > Exit to route the case to the step
            end if;

        end if;

    end loop;
        --------------------------------------
        -- Complete current task 
        --------------------------------------
        
        -- We auto-commit since the next action is iterative and we want to store the current workflow progression until this point        
    commit;
    gom_wf_instance_complete(p_wf_task_instance_id, v_duedate, p_completed_time); 

        --------------------------------------
        -- Create next - if present
        --------------------------------------
    if v_new_task_id is not null then
        v_err := 'Create next task';
        gom_wf_new_task_instance(
            workflow_id            => null,
            task_id                => v_new_task_id,
            processrecord_id       => v_process_record_id,
            processrecord_revision => v_process_record_revision
        );

    end if;

exception
    when others then
        v_iteration := v_iteration + 1;
        halo_db_logger.write_log('Core',
                                 'HALO',
                                 null,
                                 'GOM_COMPLETE_WF_STEP',
                                 4,
                                 'ERROR: GOM_COMPLETE_WF_STEP: An error occurred when processing '
                                 || p_wf_task_instance_id
                                 || ', task ID ('
                                 || v_task_id
                                 || '), new task ID ('
                                 || v_new_task_id
                                 || '), while running: '
                                 || v_err
                                 || ' . Details: '
                                 || substr(
                      dbms_utility.format_error_backtrace(),
                      1,
                      2000
                  ));

end;
/

