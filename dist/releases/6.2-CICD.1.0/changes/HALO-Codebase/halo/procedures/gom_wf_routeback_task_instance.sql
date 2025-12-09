-- liquibase formatted sql
-- changeset HALO:1764324982159 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_wf_routeback_task_instance.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_wf_routeback_task_instance.sql:null:8a1fb559530e1b8d520a061dde3a3501bb17bd61:create

create or replace procedure halo.gom_wf_routeback_task_instance (
    task_id                in number,
    workflow_id            in number,
    processrecord_id       in number,
    processrecord_revision in number,
    origin_id              in number default null
) is 
  ------------------------------------------------ 
  -- Purpose:  Creates a new task instance in route-back situations. Includes call to send email notifications and creation of task action lists 
  -- Input/Output:          
  --  task_id: ID of the new task 
  --  workflow_id: workflow ID of the task to be created 
  --  processrecord_id: processrecord ID of the task to be created 
  --  processrecord_revision: Revision of the process record 
  --  origin_id: Origin ID of the task to be created 
  -- Version:          1.0, 2018-12-13 
  -- Changes:          1.0, Created (PSP) 
  --                   2.0 2020-03-29 PSP: Removed use of origin ID (obsolete due to HALO 2.2) 
  --                   3.0, 2021-04-21 PSP: Removed  GOM_WF_NEW_INSTANCE_ACTIONLIST (HALO 3.0)
  --                   4.0, 2021-08-19 PSP: Added support for conditional steps (JIRA HALO-66) (Added condition parameter (3rd parameter) on GOM_WF_NEXTTASKID)
  --                   5.0, 2021-09-21 PSP: Added call to GOM_HALOBOT_JOB_INSTANCE, JIRA HAL-95
  --                   6.0, 2021-12-12 PSP: Disabled automatic run of automators, JIRA HAL-95
  ------------------------------------------------ 
    v_count       number;
    v_instance_id number;
begin
    select
        count(*)
    into v_count
    from
        gom_wf_task_instance
    where
            wf_id = workflow_id
        and wf_task_instance_taskid = task_id
        and wf_task_processrecordid = processrecord_id
        and process_record_revision = processrecord_revision
        and wf_task_instance_completed = 0;

    if v_count = 0 then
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
        ) values ( workflow_id,
                   task_id,
                   processrecord_id,
                   processrecord_revision,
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
                   (
                       select
                           max(wf_task_instance_dueby)
                       from
                           gom_wf_task_instance
                       where
                               wf_task_processrecordid = processrecord_id
                           and wf_task_instance_taskid = task_id
                           and wf_task_instance_dueby is not null
                   ),
                   current_date + (
                       select
                           wf_task_escalatedays
                       from
                           gom_wf_tasks
                       where
                           wf_task_id = task_id
                   ) + (
                       select
                           wf_task_daysallocated
                       from
                           gom_wf_tasks
                       where
                           wf_task_id = task_id
                   ),
                   0,
                   1,
                   0 ) returning wf_task_instance_id into v_instance_id; 
         
        -- Email notification 
        gom_task_notification(v_instance_id); 
        --------------------------------------------------
        -- Currently automators are not automatically run on route-back
        --------------------------------------------------
        -- GOM_HALOBOT_JOB_INSTANCE(p_wf_task_instance_id => v_instance_id);
    end if;

exception
    when others then
        gom_write_log('ERROR: Error in GOM_WF_ROUTEBACK_TASK_INSTANCE: Parameters: Task ID: '
                      || task_id
                      || ', Workflow ID: '
                      || workflow_id
                      || ', Process record id: '
                      || processrecord_id
                      || ' (Revision '
                      || processrecord_revision
                      || '), Origin ID: '
                      || origin_id
                      || '. Error details: ' || substr(sqlerrm, 1, 2000));

        raise;
end;
/

