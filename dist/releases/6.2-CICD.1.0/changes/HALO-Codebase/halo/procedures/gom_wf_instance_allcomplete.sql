-- liquibase formatted sql
-- changeset HALO:1764324981890 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_wf_instance_allcomplete.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_wf_instance_allcomplete.sql:null:1c1debd05c4c5efdc8fb8a8039bf320a69d0f90a:create

create or replace procedure halo.gom_wf_instance_allcomplete (
    instance_id   in number,
    dueby         in timestamp default null,
    processeddate in timestamp default current_timestamp
) is 
  ------------------------------------------------ 
  -- Purpose:          Marks a task instance and the overall workflow as complete 
  -- Input/Output:     instance_id: ID of the instance to mark as complete 
  --                   dueby: date to be used as due-date of the completed task 
  --                   processeddate: date to be used as completion date 
  -- Changes:          1.0, 2018-12-13 Created (PSP) 
  --                   2.0, 2019-09-18 (PSP) Added support of MASTER_APPROVED_REVISION 
  --                   3.0, 2024-02-02 (AJ) HLP-7629, remove assignee when completing a record with config.
  --                   4.0, 2025-10-08 (AJ) HLP-15003, removed other assignee when we remove assignee with config.
  ------------------------------------------------ 

    l_master_id             number;
    l_revision              number;
    l_current_prec_revision number;
begin
    gom_write_log('GOM_WF_INSTANCE_ALLCOMPLETE Debug to check if instance parameter passed, instance_id: ' || to_char(instance_id));
    update gom_wf_task_instance
    set
        wf_task_instance_completed = 1,
        wf_task_instance_wfcomplete = 1,
        wf_task_instance_completedtime = processeddate,
        wf_task_instance_completedif = (
            select
                extract(day from sub.diff) daydiff
            from
                (
                    select
                        cast(current_date as timestamp) - cast(nvl(dueby, processeddate) as timestamp) diff
                    from
                        gom_wf_task_instance
                    where
                            wf_task_instance_id = instance_id
                        and rownum = 1
                ) sub
        ),
        wf_task_instance_completedlate =
            case
                when nvl(dueby, processeddate) < processeddate then
                    1
                else
                    0
            end
    where
        wf_task_instance_id = instance_id; 
  
 
 
  -- Set existing approved record as 0 
    update gom_process_master
    set
        master_approved_revision = 0
    where
        master_id in (
            select
                wf_task_processrecordid
            from
                gom_wf_task_instance
            where
                wf_task_instance_id = instance_id
        )
        and master_approved_revision = 1; 
 
  -- Add workflow complete mark to process record and set approved revision mark 
    if gom_get_common_profile_value('DELETE ASSIGNEE', 'DELETE') = 0
    or gom_get_common_profile_value('DELETE ASSIGNEE', 'DELETE') is null then
        update gom_process_master
        set
            master_workflow_complete = 1,
            master_approved_revision = 1
        where
            master_id in (
                select
                    wf_task_processrecordid
                from
                    gom_wf_task_instance
                where
                    wf_task_instance_id = instance_id
            )
            and current_revision = 1;

    else
        update gom_process_master
        set
            master_workflow_complete = 1,
            master_approved_revision = 1,
            master_user_id = null /* HLP-7629 */
        where
            master_id in (
                select
                    wf_task_processrecordid
                from
                    gom_wf_task_instance
                where
                    wf_task_instance_id = instance_id
            )
            and current_revision = 1;

        select
            gom_current_prec_revision(wf_task_processrecordid)
        into l_current_prec_revision
        from
            gom_wf_task_instance
        where
            wf_task_instance_id = instance_id;

        delete from gom_process_master_x_assignee gpa
        where
            gpa.gxa_master_id in (
                select
                    wf_task_processrecordid
                from
                    gom_wf_task_instance
                where
                    wf_task_instance_id = instance_id
            )
            and gpa.gxa_revision = l_current_prec_revision;

    end if;
  -- Notifications 
    gom_task_complete_notification(instance_id);
end;
/

