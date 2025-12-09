-- liquibase formatted sql
-- changeset HALO:1764246557014 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_wf_new_task_instance_intake.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_wf_new_task_instance_intake.sql:null:f40264565f13dd31df38ac9022612ab918c68548:create

create or replace procedure halo.gom_wf_new_task_instance_intake (
    p_task_id         in number,
    p_master_id       in number,
    p_revision        in number,
    p_instance_id_out out number
) is 
  ------------------------------------------------ 
  -- Purpose:          Creates a new workflow task instance for a new integration intake record (the step is completed after creation to trigger any routing logic)
  -- Detailed logic: 
  -- Input/Output:          
  --  task_id: ID of the task to be created 
  --  master_id: Master ID of the task to be created 
  -- Changes:          1.0, 2021-12-20 PSP, Created
  ------------------------------------------------ 
    v_count              number;
    v_instance_id        number;
    v_days_allocated     number;
    v_wf_id              number;
    v_master_coreprocess number;
    v_master_type        number;
begin 
  -- Get workflow specific values to sync. Process, Workflow ID and Types
    select
        wf_id
    into v_wf_id
    from
        gom_wf_tasks
    where
        wf_task_id = p_task_id;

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
                            and master_id = p_master_id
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
        and wf_task_instance_taskid = p_task_id
        and wf_task_processrecordid = p_master_id
        and process_record_revision = p_revision
        and wf_task_instance_completed = 0;

    if
        v_count = 0
        and p_task_id is not null
    then
        v_days_allocated := gom_wf_dynamic_task_duedate(p_task_id, p_master_id, p_revision);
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
                   p_task_id,
                   p_master_id,
                   p_revision,
                   (
                       select
                           wf_task_assignment_1
                       from
                           gom_wf_tasks
                       where
                           wf_task_id = p_task_id
                   ),
                   (
                       select
                           wf_task_escalation
                       from
                           gom_wf_tasks
                       where
                           wf_task_id = p_task_id
                   ),
                   0,
                   current_timestamp + v_days_allocated,
                   current_timestamp + (
                       select
                           wf_task_escalatedays
                       from
                           gom_wf_tasks
                       where
                           wf_task_id = p_task_id
                   ) + v_days_allocated,
                   0,
                   0,
                   0 ) returning wf_task_instance_id into v_instance_id;

        p_instance_id_out := v_instance_id;
        -- Update master workflow (needed in case we switch workflow)
        update gom_process_master
        set
            master_wf_id = v_wf_id,
            master_type = v_master_type,
            master_coreprocess = v_master_coreprocess
        where
                master_id = p_master_id
            and current_revision = 1;
        -- Email notification 
        gom_task_notification(v_instance_id); 
        -- Remove assigned person on the process record if the user do not have access to the new task 
        update gom_process_master
        set
            master_user_id = null
        where
                master_id = p_master_id
            and current_revision = 1
            and gom_user_task_access(
                task_id      => p_task_id,
                user_id      => master_user_id,
                territory_id => null
            ) < 2;

        gom_update_task_notes(
            p_instance_id  => v_instance_id,
            p_flag         => null,
            p_notes        => ' -> Record created from Intake / Integration',
            p_pending_jobs => null
        ); 
        -- Complete / route
        gom_complete_wf_step(
            p_wf_task_instance_id   => v_instance_id,
            p_completed_time        => current_timestamp,
            p_evaluate_current_step => 1
        );
    end if;

exception
    when others then
        gom_write_log('ERROR: Error in GOM_WF_NEW_TASK_INSTANCE_INTAKE: Parameters: Task ID: '
                      || p_task_id
                      || ', Workflow ID: '
                      || v_wf_id
                      || ', Process record id: '
                      || p_master_id
                      || '(Revision '
                      || p_revision
                      || '), Error details: ' || substr(sqlerrm, 1, 2000));

        raise;
end;
/

