-- liquibase formatted sql
-- changeset HALO:1764324960280 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_task_complete_notification.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_task_complete_notification.sql:null:b8ea7b35bc320dc6cbdb6eccfe08c97024d0da01:create

create or replace procedure halo.gom_task_complete_notification (
    p_task_instance_id in number,
    routeback          number default 0
) is
    l_master_id number := gom_get_instance_master_id(p_task_instance_id);
    l_notif_id  number;
    l_message   gom_wf_task_instance.wf_task_instance_notes%type; 
 
------------------------------------------------ 
-- Purpose:           This procedure sends notifications on task completion. Receipients are configured in the workflow task via roles. In addition to emails, a notification record is created for the notification group. 
--                    Notifications are send via email to users if: 
--                            1. User is configured to receive emails 
--                            2. User is subscribing to the configured notification roles 
--                            3. User has access to the record OR user type is Distribution group 
-- Input/Output:      p_task_instance_id: ID of the task instance for which the notification is triggered 
--                    routeback: 1 if the task triggering the notification was completed due to routeback. OBS: Parameter is not prefixed with p_ to avoid conflict with functions called within the code. 
-- Changes:           1.0, 2019-08-27 Created (PSP) 
--                    2.0, 2020-01-15 Updated to support new configuration options for notifications (separate notification tab on Workflow task configuration). Routeback added.   [HALO Patch 2.1.1 / CSSERVICE-21896]  
--                    2.1, 2022-04-10 PSP: Removed obsolete call to get current revision  
------------------------------------------------  
begin 
 
    -- Call new custom notification setup 
    begin
        gom_task_custom_notifications(
            p_task_instance_id => p_task_instance_id,
            p_type             => 2,
            p_routeback        => routeback
        ); -- 2 = Completion notification 
    end;
exception
    when others then
        gom_write_log('ERROR: GOM_TASK_COMPLETE_NOTIFICATION: An unexpected error occured during task notification. Error: ' || substr
        (sqlerrm, 1, 2000));
end;
/

