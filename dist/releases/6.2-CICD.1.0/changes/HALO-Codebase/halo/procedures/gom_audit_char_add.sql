-- liquibase formatted sql
-- changeset HALO:1764246457814 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_audit_char_add.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_audit_char_add.sql:null:5115f0698c18f9048e725333f8640302dc5e351a:create

create or replace procedure halo.gom_audit_char_add (
    p_user_id           varchar2 default null,
    p_audit_timestamp   timestamp,
    p_field_label       varchar2,
    p_field_value       varchar2,
    p_process_record_id number,
    p_record_version    number,
    p_audit_value_old   varchar2 default null
) is 
------------------------------------------------ 
-- Purpose:            This function writes char-data into the audit log including meta-data
-- Input/Output:        
--                     p_user_id: User performing the update 
--                     p_audit_timestamp: Time of update 
--                     p_field_label: label of the audited field         
--                     p_field_value: value of the audited field (new value) 
--                     p_blob_title: title of audit record 
--                     p_process_record_id: Process Record ID 
--                     p_record_version: Process record revision  
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
--                     2.0, 2020-05-27 HALO 2.2 Updated to show SYSTEM as user if no application user is provided (i.e. for system updates) 
--                     3.0, 2021-06-27 PSP, Updated to use the same table for all char fields. Obsolete NVL in insert statement removed (for user_id) JIRA HAL-27  
--                     4.0, 2022-08-01 PSP, Added P_AUDIT_VALUE_OLD value support JIRA HLP-1904
--                     5.0, 2022-09-23 DAL, Moved to AUDITING package. 
--                     6.0, 2022-12-13 PSP, Added default user if blank - https://insife.atlassian.net/browse/HLP-2471   
------------------------------------------------  
begin
    auditing.gom_audit_char_add(
        p_user_id         => nvl(p_user_id, user),
        p_audit_timestamp => p_audit_timestamp,
        p_field_label     => p_field_label,
        p_field_value     => p_field_value,
        p_master_id       => p_process_record_id,
        p_revision        => p_record_version,
        p_audit_value_old => p_audit_value_old
    );
end gom_audit_char_add;
/

