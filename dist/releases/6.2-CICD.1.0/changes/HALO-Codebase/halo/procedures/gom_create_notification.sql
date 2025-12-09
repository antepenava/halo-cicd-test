-- liquibase formatted sql
-- changeset HALO:1764246467430 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_create_notification.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_create_notification.sql:null:a7103a55f4b78d7c792a01c4519092076f4f119f:create

create or replace procedure halo.gom_create_notification (
    p_notif_id        in number,
    p_master_id       in number,
    p_master_revision in number,
    p_notification    in varchar2,
    p_sender          in varchar2,
    p_recipient       in varchar2,
    p_group_id        number
) is 
------------------------------------------------ 
-- Purpose:            Add notificiation record 
-- Input/Output:      
--                     p_master_id IN NUMBER - ID of the master record 
--                     p_master_revision IN NUMBER - revision of the master record 
--                     p_notification IN VARCHAR2 - Content of the notification 
--                     p_sender IN VARCHAR2 - Sender of the notification 
--                     p_recipient IN VARCHAR2 - Recipient of the notification 
--                     p_notif_id - Notification number (this is shared across multiple notifications - e.g. if the same notification is sent to different recipients)  
-- Changes:            1.0, 2019-08-30 Created (PSP) 
--                     2.0, 2021-10-25 PSP, JIRA HAL-99, updated to remove old notification framework (replaced by correspondance module) 
------------------------------------------------ 
    l_help_text varchar2(4000);
begin
    begin
        null;
    end;
end;
/

