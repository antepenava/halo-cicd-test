-- liquibase formatted sql
-- changeset HALO:1764324940793 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_notify_due_soon_tasks.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_notify_due_soon_tasks.sql:null:38871ee449a56e1b70c62422e90623215b9c9412:create

create or replace procedure halo.gom_notify_due_soon_tasks is 
------------------------------------------------ 
-- Purpose:           This procedure identifies due soon tasks and generates and notifies assign groups including email notification for users who wants email notification. Notification triggers on tasks where due soon is configured 
-- The procedure must be triggerered by a database job with the desired frequency. 
-- Input/Output:      N/A 
-- Changes:           1.0, 2019-08-31 Created (PSP) 
-- Changes:           2.0, 2019-10-22 Updated logic for handling user email notifications (only send to users with record write access) 
 
------------------------------------------------  
    cursor rec is
    select
        gi.wf_task_instance_id  instance_id,
        gp.master_title,
        gp.master_wf_id,
        gp.master_id,
        gp.revision,
        gp.master_product_id,
        gp.master_orgentity_id,
        gp.master_study_id,
        gp.current_revision,
        gt.wf_task_assignment_1 usergroup_id
    from
             gom_wf_task_instance gi
        join gom_process_master gp on gp.master_id = gi.wf_task_processrecordid
                                      and current_revision = 1
        join gom_wf_tasks       gt on gt.wf_task_id = gi.wf_task_instance_taskid
                                and gt.wf_task_notifydays is not null
    where
        ( ( current_timestamp + nvl(gt.wf_task_notifydays, 0) > gi.wf_task_instance_dueby )
          and gt.wf_task_notifydays is not null ) -- current time + configured notification days exceeds due date 
        and nvl(gi.wf_task_instance_completed, 0) = 0
        and nvl(gi.wf_task_instance_due_notif_sent, 0) = 0
        and gi.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
    order by
        gi.wf_task_instance_id asc; -- Order to make sure the loop processes in workflow task instance order 
    v_process_record_id   number;
    v_wf_task_id          number;
    v_wf_task_instance_id number;
begin
    gom_set_session_tz();
    
    
    -- Insert notification record 

    for instancerec in rec loop 
      
       -- Email escalation to individuals 
        if instancerec.usergroup_id is not null then
            for emailrec in (
                select
                    gu.user_email
                from
                    gom_users gu
                where
                    gu.user_email is not null
                    and gu.email_notification = 1
                    and gom_master_access(
                        p_process_record_id => instancerec.master_id,
                        p_user_login_id     => gu.user_login_id
                    ) = 1 -- Only users with access on the actual record (e.g. product, study, territory and org. entity are notified) 
                    and gom_user_task_instance_access(instancerec.instance_id, gu.user_login_id) in ( 2 ) -- Only users with write access on the task are notified         
                    and nvl(gu.user_locked, 0) = 0
            ) loop
                gom_send_due_soon_email(emailrec.user_email, instancerec.instance_id);
            end loop;
        end if; 
        
        -- Notification record 
        gom_create_notification(
            p_notif_id        => gom_notifications_seq.nextval,
            p_master_id       => instancerec.master_id,
            p_master_revision => instancerec.revision,
            p_notification    => 'Due soon task notification',
            p_sender          => 'SYSTEM',
            p_recipient       => null,
            p_group_id        => instancerec.usergroup_id
        ); 
 
        -- Mark instance as escalated 
        update gom_wf_task_instance
        set
            wf_task_instance_due_notif_sent = 1
        where
            wf_task_instance_id = instancerec.instance_id;

    end loop;

    gom_write_log('INFO: GOM_NOTIFY_DUE_SOON_TASKS completed without errors.');
exception
    when others then
        gom_write_log('ERROR: GOM_NOTIFY_DUE_SOON_TASKS: An unexpected error occured during task escalation. Error: ' || substr(sqlerrm
        , 1, 2000));
end;
/

