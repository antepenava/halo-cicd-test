-- liquibase formatted sql
-- changeset HALO:1764324960606 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_task_notification.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_task_notification.sql:null:90a4e05d19583eed4a222326881a767e8b58f136:create

create or replace procedure halo.gom_task_notification (
    instance_id in number
) is 
------------------------------------------------ 
-- Purpose:           This procedure identifies users that should receive a task notification for a specific task instance and sends the task notification. The notification is only sent for tasks where the task creation notification switch is enabled on task configuration level (or when a task is routed back) 
-- Input/Output:      instance_id: task instance ID to include in the notification 
-- Changes:            1.0, 2018-12-13 Created (PSP) 
--                     2.0, 2019-10-06 Added inclusion of master notes in the notification (message). Added support of switch on task level  
--                     3.0, 2020-01-15, Added call to custom notification function. Removed notification on route back independent of configuration (route back notifications are now configured separately)  [HALO Patch 2.1.1 / CSSERVICE-21896] 
--                     3.1, 2021-12-17, Resolved error in definition of procedure PSP. 
------------------------------------------------  
    receiver          varchar2(255);
    l_master_id       number;
    l_master_revision number;
    l_message         gom_process_master.master_notes%type;
    l_notify_enabled  number;
begin     
     
    -- Call new custom notification setup 
    begin
        gom_task_custom_notifications(
            p_task_instance_id => instance_id,
            p_type             => 1
        ); -- 1 = Create notification 

        gom_write_log('INFO: GOM_TASK_NOTIFICATION - Custom notification procedure called for instance ' || instance_id);
    end;
exception
    when others then
        gom_write_log('ERROR: GOM_TASK_NOTIFICATION: An unexpected error occured during task notification. Instance ID: '
                      || instance_id
                      || '. Error: ' || substr(sqlerrm, 1, 2000));
end;
/

