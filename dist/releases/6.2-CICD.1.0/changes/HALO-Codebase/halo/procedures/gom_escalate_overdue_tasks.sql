-- liquibase formatted sql
-- changeset HALO:1764324929595 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_escalate_overdue_tasks.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_escalate_overdue_tasks.sql:null:7455db3728840fa8772abd0bb54a80334b87fd63:create

create or replace procedure halo.gom_escalate_overdue_tasks is 
------------------------------------------------ 
-- Purpose:           This procedure identifies overdue tasks and generates an escalation email and creates escalation workflow tasks.  
-- The procedure must be triggerered by a database job with the desired frequency. 
-- Input/Output:      N/A 
-- Version:           1.0, 2018-12-13 
-- Changes:           1.0, Created (PSP) 
--                    2.0, 12-05-2020 PSP: HALO 2.2 Updated to escalate to workflows even when no valid user group is configured   
------------------------------------------------  
    cursor rec is
    select
        gi.wf_task_instance_id           instance_id,
        gu.user_email                    email,
        gt.wf_task_escalation_workflow   escalate_workflow,
        gw.wf_coreprocess                escalate_process,
        gp.master_title,
        gp.master_wf_id,
        gp.master_id,
        gp.revision,
        gp.master_product_id,
        gp.master_orgentity_id,
        gp.master_study_id,
        gp.current_revision,
        gug.users_in_groups_usergroup_id usergroup_id
    from
             gom_wf_task_instance gi
        join gom_process_master  gp on gp.master_id = gi.wf_task_processrecordid
                                      and current_revision = 1
        join gom_wf_tasks        gt
        left join gom_wf              gw on gw.wf_id = gt.wf_task_escalation_workflow on gt.wf_task_id = gi.wf_task_instance_taskid
        left join gom_users_in_groups gug
        left join gom_users           gu on gug.users_in_groups_user_id = gu.user_login_id
                                  and gu.user_email is not null
                                  and gu.email_notification = 1 on gug.users_in_groups_usergroup_id = gi.wf_task_instance_escalateid
    where
            gi.wf_task_instance_escalateby < current_timestamp
        and nvl(gi.wf_task_instance_completed, 0) = 0
        and nvl(gi.wf_task_instance_escalated, 0) = 0
        and gi.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
    order by
        gi.wf_task_instance_id asc; -- Order to make sure the loop processes in workflow task instance order 
    previous_instance     number;
    current_instance      number;
    newescaltiontask      number;
    v_process_record_id   number;
    v_wf_task_id          number;
    v_wf_task_instance_id number;
begin
    gom_set_session_tz();
    
    -- Insert notification record 

    for instancerec in rec loop
        current_instance := instancerec.instance_id; 
        
       -- Email escalation 
        if instancerec.email is not null then
            gom_send_escalation_email(instancerec.email, instancerec.instance_id);
        end if; 
        
       -- Tasks that should only performed once per instance (not for each notified user) 
        if previous_instance <> current_instance
        or previous_instance is null then 
        
          -- Notification record 
            gom_create_notification(
                p_notif_id        => gom_notifications_seq.nextval,
                p_master_id       => instancerec.master_id,
                p_master_revision => instancerec.revision,
                p_notification    => 'Overdue task notification',
                p_sender          => 'SYSTEM',
                p_recipient       => null,
                p_group_id        => instancerec.usergroup_id
            ); 
   
          -- Workflow escalation 
            if instancerec.escalate_workflow is not null then
                begin
                    insert into gom_process_master (
                        master_title,
                        master_wf_id,
                        master_coreprocess,
                        master_id,
                        revision,
                        master_product_id,
                        master_orgentity_id,
                        master_study_id,
                        master_description,
                        current_revision,
                        master_parent_id
                    ) values ( 'Escalation of: ' || instancerec.master_title,
                               instancerec.escalate_workflow,
                               instancerec.escalate_process,
                               gom_process_master_seq.nextval,
                               1,
                               instancerec.master_product_id,
                               instancerec.master_orgentity_id,
                               instancerec.master_study_id,
                               'This record is created as an automatic escalation of a pending task. To go to the escalated record please see Attributes > Go to parent record.'
                               ,
                               1,
                               instancerec.master_id ) returning master_id into v_process_record_id; 
                    
                   -- Copy territories from record being escalated 
                    insert into gom_process_master_x_territory (
                        gxt_revision,
                        gxt_master_id,
                        gxt_territory_id
                    )
                        select
                            1,
                            v_process_record_id,
                            gxt_territory_id
                        from
                            gom_process_master_x_territory
                        where
                                gxt_revision = instancerec.revision
                            and gxt_master_id = instancerec.master_id;  
                   
                     -- Initiate workflow 
                    if v_process_record_id is not null then 
                         -- Get first task of the relevant workflow 
                        select
                            wf_task_id
                        into v_wf_task_id
                        from
                            gom_wf_tasks
                        where
                                wf_id = instancerec.escalate_workflow
                            and wf_task_sortorder = 1
                            and rownum = 1;

                        if
                            instancerec.escalate_workflow is not null
                            and v_wf_task_id is not null
                        then
                            sdb_wf_new_task_instance(
                                workflow_id       => instancerec.escalate_workflow,
                                task_id           => v_wf_task_id,
                                processrecord_id  => v_process_record_id,
                                prec_revision     => 1,
                                notes             => 'Automatically scheduled due to escalation of overdue task.',
                                v_instance_id_out => v_wf_task_instance_id
                            );

                        end if;

                    end if;

                exception
                    when others then
                        gom_write_log('ERROR: GOM_ESCALATE_OVERDUE_TASKS: Unable to create a new escalation workflow record for overdue record '
                                      || instancerec.master_product_id
                                      || '. ' || substr(sqlerrm, 1, 2000));
                end;

            end if;

            previous_instance := current_instance; 
           -- Mark instance as escalated 
            update gom_wf_task_instance
            set
                wf_task_instance_escalated = 1
            where
                wf_task_instance_id = previous_instance;

        end if;

    end loop;

    gom_write_log('INFO: GOM_ESCALATE_OVERDUE_TASKS completed without errors.');
exception
    when others then
        gom_write_log('ERROR: GOM_ESCALATE_OVERDUE_TASKS: An unexpected error occured during task escalation. Error: ' || substr(sqlerrm
        , 1, 2000));
end;
/

