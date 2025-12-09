-- liquibase formatted sql
-- changeset HALO:1764324982751 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_wf_tasks_aud_proc.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_wf_tasks_aud_proc.sql:null:e975be3a28de4b7dd3c289f4ac2e9a628ca8c87f:create

create or replace procedure halo.gom_wf_tasks_aud_proc is  
------------------------------------------------ 
-- Purpose:            Writes pending audit records to the shared audit log for GOM_WF_TASKS 
-- Input/Output:       N/A 
-- Version:            1.0, 2019-06-10 
-- Changes:            1.0, Created (PSP) 
--                     2.0 2019-08-13 (PSP) added WF_TASK_HIDE_ON_INDIVID_ASSIGN 
--                     3.0 06-APR-2020 PSP, Added WF_TASK_DISABLED 
--                     4.0, 20-JUL-2020 PSP, Added WF_TASK_SHOW_NOTES 
--                     5.0, 12-NOV-2020 PSP, Added decoding of yes-no fields (HALO 2.3.1)
--                     6.0, 21-04-2021 PSP, HALO 3.0, removed action columns (obsolete) 
--                     7.0, 19-08-2021 PSP, JIRA HAL-66 Added WF_TASK_CONDITION
--                     8.0, 08-08-2022 PSP, Added support of "old" values (JIRA HLP-1904)
--                     9.0, 19-10-2023 JD, Added context filter for multi-tenancy
--                    10.0, 2024-11-28 HLP-10294 reset the deleting flag
--                    11.0, 2025-02-21 Akash HLP-10930  column 'WF_TASK_ASSIGNMENT_2' removed
--                    12.0, 2025-03-11 AJ - HLP-12770 fixed WF_TASK_ASSIGN_OVERRIDE lov call
--                    13.0, 2025-06-19 AJ, Call for APEX_ITEM.TEXT_FROM_LOV replaced with selecting the values in proc itself
------------------------------------------------  
    old_row        gom_wf_tasks_temp_audit%rowtype;
    new_row        gom_wf_tasks_temp_audit%rowtype;
    l_temp         varchar2(4000 char);
    l_temp_old     varchar2(4000 char);
    deleting       number := 0;
    record_version number;
    cursor audit_recs is  
     -- Fetch unprocessed audit records (ordered to ensure the audit entries are processed in the correct order if multiple exist for the same record) 
    select distinct
        audit_seq
    from
        gom_wf_tasks_temp_audit
    where
        entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
    order by
        audit_seq asc;

begin 
    -- Loop through each unprocessed dataset (old and new values) 
    for recs in audit_recs loop
        select
            *
        into old_row
        from
            gom_wf_tasks_temp_audit
        where
                audit_seq = recs.audit_seq
            and old_new = 'OLD';

        begin
            select
                *
            into new_row
            from
                gom_wf_tasks_temp_audit
            where
                    audit_seq = recs.audit_seq
                and old_new = 'NEW'; 
         -- New record found so NOT deleting
            deleting := 0;
        exception
            when no_data_found then
                deleting := 1;
        end;

        if deleting = 0 then -- Updating or inserting   
            record_version := gom_current_record_version(-44444) + 1;
            if nvl(old_row.wf_task_kpi_high, -1) <> nvl(new_row.wf_task_kpi_high, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_KPI_HIGH ['
                                                                                || new_row.wf_task_id
                                                                                || ']', new_row.wf_task_kpi_high, -44444,
                                   record_version, old_row.wf_task_kpi_high);

            end if;

            if nvl(old_row.wf_task_kpi_low, -1) <> nvl(new_row.wf_task_kpi_low, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_KPI_LOW ['
                                                                                || new_row.wf_task_id
                                                                                || ']', new_row.wf_task_kpi_low, -44444,
                                   record_version, old_row.wf_task_kpi_low);
            end if;

            if nvl(old_row.wf_task_id, -1) <> nvl(new_row.wf_task_id, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_ID ['
                                                                                || new_row.wf_task_id
                                                                                || ']', new_row.wf_task_id, -44444,
                                   record_version, old_row.wf_task_id);
            end if;

            if nvl(old_row.wf_id, -1) <> nvl(new_row.wf_id, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_ID ['
                                                                                || new_row.wf_task_id
                                                                                || ']', new_row.wf_id, -44444,
                                   record_version, old_row.wf_id);
            end if;

            if nvl(old_row.wf_task_name, -1) <> nvl(new_row.wf_task_name, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_NAME ['
                                                                                || new_row.wf_task_id
                                                                                || ']', new_row.wf_task_name, -44444,
                                   record_version, old_row.wf_task_name);
            end if;

            if nvl(old_row.wf_task_description, -1) <> nvl(new_row.wf_task_description, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_DESCRIPTION ['
                                                                                || new_row.wf_task_id
                                                                                || ']', new_row.wf_task_description, -44444,
                                   record_version, old_row.wf_task_description);
            end if;

            begin
                select
                    usergroup_name
                into l_temp
                from
                    gom_usergroups
                where
                    usergroup_id = new_row.wf_task_assignment_1;

            exception
                when others then
                    null;
            end;

            begin
                select
                    usergroup_name
                into l_temp_old
                from
                    gom_usergroups
                where
                    usergroup_id = old_row.wf_task_assignment_1;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.wf_task_assignment_1, -1) <> nvl(new_row.wf_task_assignment_1, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_ASSIGNMENT_1 ['
                                                                                || new_row.wf_task_id
                                                                                || ']', l_temp, -44444,
                                   record_version, l_temp_old);
            end if; 
--            if nvl(old_row.WF_TASK_ASSIGNMENT_1, -1) <> nvl(new_row.WF_TASK_ASSIGNMENT_1, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_ASSIGNMENT_1 ['|| new_row.wf_task_id ||']', APEX_ITEM.TEXT_FROM_LOV(new_row.WF_TASK_ASSIGNMENT_1, 'USERGROUPS', null), -44444, record_version, APEX_ITEM.TEXT_FROM_LOV(old_row.WF_TASK_ASSIGNMENT_1, 'USERGROUPS', null)); end if; 
            begin
                select
                    usergroup_name
                into l_temp
                from
                    gom_usergroups
                where
                    usergroup_id = new_row.wf_task_escalation;

            exception
                when others then
                    null;
            end;

            begin
                select
                    usergroup_name
                into l_temp_old
                from
                    gom_usergroups
                where
                    usergroup_id = old_row.wf_task_escalation;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.wf_task_escalation, -1) <> nvl(new_row.wf_task_escalation, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_ESCALATION ['
                                                                                || new_row.wf_task_id
                                                                                || ']', l_temp, -44444,
                                   record_version, l_temp_old);
            end if; 
--            if nvl(old_row.WF_TASK_ESCALATION, -1) <> nvl(new_row.WF_TASK_ESCALATION, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_ESCALATION ['|| new_row.wf_task_id ||']', APEX_ITEM.TEXT_FROM_LOV(new_row.WF_TASK_ESCALATION, 'USERGROUPS', null), -44444, record_version, APEX_ITEM.TEXT_FROM_LOV(old_row.WF_TASK_ESCALATION, 'USERGROUPS', null)); end if; 
            begin
                select
                    wf_name
                into l_temp
                from
                    gom_wf
                where
                        wf_enabled = 1
                    and wf_id = new_row.wf_task_escalation_workflow;

            exception
                when others then
                    null;
            end;

            begin
                select
                    wf_name
                into l_temp_old
                from
                    gom_wf
                where
                        wf_enabled = 1
                    and wf_id = old_row.wf_task_escalation_workflow;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.wf_task_escalation_workflow, -1) <> nvl(new_row.wf_task_escalation_workflow, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_ESCALATION_WORKFLOW ['
                                                                                || new_row.wf_task_id
                                                                                || ']', l_temp, -44444,
                                   record_version, l_temp_old);
            end if; 
--            if nvl(old_row.WF_TASK_ESCALATION_WORKFLOW, -1) <> nvl(new_row.WF_TASK_ESCALATION_WORKFLOW, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_ESCALATION_WORKFLOW ['|| new_row.wf_task_id ||']', APEX_ITEM.TEXT_FROM_LOV(new_row.WF_TASK_ESCALATION_WORKFLOW, 'WORKFLOWS', null), -44444, record_version, APEX_ITEM.TEXT_FROM_LOV(old_row.WF_TASK_ESCALATION_WORKFLOW, 'WORKFLOWS', null)); end if; 
            if nvl(old_row.wf_task_allow_attachments, -1) <> nvl(new_row.wf_task_allow_attachments, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_ALLOW_ATTACHMENTS ['
                                                                                || new_row.wf_task_id
                                                                                || ']', new_row.wf_task_allow_attachments, -44444,
                                   record_version, old_row.wf_task_allow_attachments);
            end if;

            if nvl(old_row.wf_task_allow_sendback, -1) <> nvl(new_row.wf_task_allow_sendback, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_ALLOW_SENDBACK ['
                                                                                || new_row.wf_task_id
                                                                                || ']', new_row.wf_task_allow_sendback, -44444,
                                   record_version, old_row.wf_task_allow_sendback);
            end if;

            if nvl(old_row.wf_task_allow_routetocomplete, -1) <> nvl(new_row.wf_task_allow_routetocomplete, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_ALLOW_ROUTETOCOMPLETE ['
                                                                                || new_row.wf_task_id
                                                                                || ']', new_row.wf_task_allow_routetocomplete, -44444
                                                                                ,
                                   record_version, old_row.wf_task_allow_routetocomplete);
            end if;

            if nvl(old_row.wf_task_daysallocated, -1) <> nvl(new_row.wf_task_daysallocated, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_DAYSALLOCATED ['
                                                                                || new_row.wf_task_id
                                                                                || ']', new_row.wf_task_daysallocated, -44444,
                                   record_version, old_row.wf_task_daysallocated);
            end if;

            if nvl(old_row.wf_task_notifydays, -1) <> nvl(new_row.wf_task_notifydays, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_NOTIFYDAYS ['
                                                                                || new_row.wf_task_id
                                                                                || ']', new_row.wf_task_notifydays, -44444,
                                   record_version, old_row.wf_task_notifydays);
            end if;

            if nvl(old_row.wf_task_escalatedays, -1) <> nvl(new_row.wf_task_escalatedays, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_ESCALATEDAYS ['
                                                                                || new_row.wf_task_id
                                                                                || ']', new_row.wf_task_escalatedays, -44444,
                                   record_version, old_row.wf_task_escalatedays);
            end if;

            if nvl(old_row.wf_task_createtime, to_date('01-jan-1900', 'dd-mon-yyyy hh24:mi:ss')) <> nvl(new_row.wf_task_createtime, to_date
            ('01-jan-1900', 'dd-mon-yyyy hh24:mi:ss')) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_CREATETIME ['
                                                                                || new_row.wf_task_id
                                                                                || ']', new_row.wf_task_createtime, -44444,
                                   record_version, old_row.wf_task_createtime);
            end if;

            begin
                select
                    decode(new_row.wf_task_type, 0, 'Manual', 1, 'Automatic (function)',
                           2, 'Automatic (external bot)', null)
                into l_temp
                from
                    dual;

            exception
                when others then
                    null;
            end;

            begin
                select
                    decode(old_row.wf_task_type, 0, 'Manual', 1, 'Automatic (function)',
                           2, 'Automatic (external bot)', null)
                into l_temp_old
                from
                    dual;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.wf_task_type, -1) <> nvl(new_row.wf_task_type, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_TYPE ['
                                                                                || new_row.wf_task_id
                                                                                || ']', l_temp, -44444,
                                   record_version, l_temp_old);
            end if; 	
--            if nvl(old_row.WF_TASK_TYPE, -1) <> nvl(new_row.WF_TASK_TYPE, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_TYPE ['|| new_row.wf_task_id ||']', APEX_ITEM.TEXT_FROM_LOV(new_row.WF_TASK_TYPE,'WF_TASK_TYPES',null), -44444, record_version, APEX_ITEM.TEXT_FROM_LOV(old_row.WF_TASK_TYPE,'WF_TASK_TYPES',null)); end if; 
            if nvl(old_row.wf_task_sortorder, -1) <> nvl(new_row.wf_task_sortorder, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_SORTORDER ['
                                                                                || new_row.wf_task_id
                                                                                || ']', new_row.wf_task_sortorder, -44444,
                                   record_version, old_row.wf_task_sortorder);
            end if;

            begin
                select
                    lv_charval1
                    || ' ('
                    || lv_charval2
                    || ')'
                into l_temp
                from
                    gom_lv
                where
                        lv_refid = 22
                    and lv_numval1 = new_row.wf_task_bot_function;

            exception
                when others then
                    null;
            end;

            begin
                select
                    lv_charval1
                    || ' ('
                    || lv_charval2
                    || ')'
                into l_temp_old
                from
                    gom_lv
                where
                        lv_refid = 22
                    and lv_numval1 = old_row.wf_task_bot_function;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.wf_task_bot_function, -1) <> nvl(new_row.wf_task_bot_function, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_BOT_FUNCTION ['
                                                                                || new_row.wf_task_id
                                                                                || ']', l_temp, -44444,
                                   record_version, l_temp_old);
            end if; 						
--            if nvl(old_row.WF_TASK_BOT_FUNCTION, -1) <> nvl(new_row.WF_TASK_BOT_FUNCTION, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_BOT_FUNCTION ['|| new_row.wf_task_id ||']', APEX_ITEM.TEXT_FROM_LOV(new_row.WF_TASK_BOT_FUNCTION, 'WF_BOT_FUNCTIONS', null), -44444, record_version, APEX_ITEM.TEXT_FROM_LOV(old_row.WF_TASK_BOT_FUNCTION, 'WF_BOT_FUNCTIONS', null)); end if; 
            if nvl(old_row.wf_task_lock_proc_rec, -1) <> nvl(new_row.wf_task_lock_proc_rec, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_TASK_LOCK_PROC_REC ['
                                   || new_row.wf_task_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_task_lock_proc_rec),
                                   -44444,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_task_lock_proc_rec));
            end if;

            if nvl(old_row.wf_task_allowdateoverride, -1) <> nvl(new_row.wf_task_allowdateoverride, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_TASK_ALLOWDATEOVERRIDE ['
                                   || new_row.wf_task_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_task_allowdateoverride),
                                   -44444,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_task_allowdateoverride));
            end if;

            begin
                select
                    lv_charval1
                into l_temp
                from
                    gom_lv
                where
                        lv_refid = 5
                    and lv_numval1 = new_row.wf_task_childform;

            exception
                when others then
                    null;
            end;

            begin
                select
                    lv_charval1
                into l_temp_old
                from
                    gom_lv
                where
                        lv_refid = 5
                    and lv_numval1 = old_row.wf_task_childform;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.wf_task_childform, -1) <> nvl(new_row.wf_task_childform, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_CHILDFORM ['
                                                                                || new_row.wf_task_id
                                                                                || ']', l_temp, -44444,
                                   record_version, l_temp_old);
            end if;  
--            if nvl(old_row.WF_TASK_CHILDFORM, -1) <> nvl(new_row.WF_TASK_CHILDFORM, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_CHILDFORM ['|| new_row.wf_task_id ||']', APEX_ITEM.TEXT_FROM_LOV(new_row.WF_TASK_CHILDFORM, 'FORMS', null), -44444, record_version, APEX_ITEM.TEXT_FROM_LOV(old_row.WF_TASK_CHILDFORM, 'FORMS', null)); end if;    
            if nvl(old_row.wf_task_hide_on_individ_assign, -1) <> nvl(new_row.wf_task_hide_on_individ_assign, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_TASK_HIDE_ON_INDIVID_ASSIGN ['
                                   || new_row.wf_task_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_task_hide_on_individ_assign),
                                   -44444,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_task_hide_on_individ_assign));
            end if;    
            /* Not used */
            /* If nvl(old_row.WF_TASK_COMPLETION_NOTIF, -1) <> nvl(new_row.WF_TASK_COMPLETION_NOTIF, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_COMPLETION_NOTIF ['|| new_row.wf_task_id ||']', APEX_ITEM.TEXT_FROM_LOV(new_row.WF_TASK_COMPLETION_NOTIF, 'USERGROUPS', null), -44444, record_version); end if;     */
            if nvl(old_row.wf_notify_create_user, -1) <> nvl(new_row.wf_notify_create_user, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_NOTIFY_CREATE_USER ['
                                                                                || new_row.wf_task_id
                                                                                || ']', new_row.wf_notify_create_user, -44444,
                                   record_version, old_row.wf_notify_create_user);
            end if;

            if nvl(old_row.wf_task_creation_notification, -1) <> nvl(new_row.wf_task_creation_notification, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_CREATION_NOTIFICATION ['
                                                                                || new_row.wf_task_id
                                                                                || ']', new_row.wf_task_creation_notification, -44444
                                                                                ,
                                   record_version, old_row.wf_task_creation_notification);
            end if;

            if nvl(old_row.wf_task_disabled, -1) <> nvl(new_row.wf_task_disabled, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_TASK_DISABLED ['
                                   || new_row.wf_task_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_task_disabled),
                                   -44444,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_task_disabled));
            end if;

            if nvl(old_row.wf_task_show_notes, -1) <> nvl(new_row.wf_task_show_notes, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_TASK_SHOW_NOTES ['
                                   || new_row.wf_task_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_task_show_notes),
                                   -44444,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_task_show_notes));
            end if;

            if nvl(old_row.wf_task_incl_late_invest, -1) <> nvl(new_row.wf_task_incl_late_invest, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_TASK_INCL_LATE_INVEST ['
                                   || new_row.wf_task_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_task_incl_late_invest),
                                   -44444,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_task_incl_late_invest));
            end if;

            if nvl(old_row.wf_execute_field_validations, -1) <> nvl(new_row.wf_execute_field_validations, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_EXECUTE_FIELD_VALIDATIONS ['
                                   || new_row.wf_task_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_execute_field_validations),
                                   -44444,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_execute_field_validations));
            end if;

            begin
                select
                    decode(new_row.wf_task_condition, 1, 'Always run', 2, 'Only run on validation errors',
                           null)
                into l_temp
                from
                    dual;

            exception
                when others then
                    null;
            end;

            begin
                select
                    decode(old_row.wf_task_condition, 1, 'Always run', 2, 'Only run on validation errors',
                           null)
                into l_temp_old
                from
                    dual;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.wf_task_condition, -1) <> nvl(new_row.wf_task_condition, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_CONDITION ['
                                                                                || new_row.wf_task_id
                                                                                || ']', l_temp, -44444,
                                   record_version, l_temp_old);
            end if;    
--            If nvl(old_row.WF_TASK_CONDITION, -1) <> nvl(new_row.WF_TASK_CONDITION, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_CONDITION ['|| new_row.wf_task_id ||']', APEX_ITEM.TEXT_FROM_LOV(new_row.WF_TASK_CONDITION, 'WF_TASK_CONDITIONS', null), -44444, record_version, APEX_ITEM.TEXT_FROM_LOV(old_row.WF_TASK_CONDITION, 'WF_TASK_CONDITIONS', null)); end if;    
            begin
                select
                    decode(new_row.wf_task_autoassign, 0, 'No', 1, 'Yes, to random group member',
                           2, 'Yes, to least assigned group member within last 24h', 3, 'Yes, to the group member who is currently least assigned'
                           , 4,
                           'Yes, always assign to specific person', null)
                into l_temp
                from
                    dual;

            exception
                when others then
                    null;
            end;

            begin
                select
                    decode(old_row.wf_task_autoassign, 0, 'No', 1, 'Yes, to random group member',
                           2, 'Yes, to least assigned group member within last 24h', 3, 'Yes, to the group member who is currently least assigned'
                           , 4,
                           'Yes, always assign to specific person', null)
                into l_temp
                from
                    dual;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.wf_task_autoassign, -1) <> nvl(new_row.wf_task_autoassign, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_AUTOASSIGN ['
                                                                                || new_row.wf_task_id
                                                                                || ']', l_temp, -44444,
                                   record_version, l_temp_old);
            end if;    
--            If nvl(old_row.WF_TASK_AUTOASSIGN, -1) <> nvl(new_row.WF_TASK_AUTOASSIGN, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_AUTOASSIGN ['|| new_row.wf_task_id ||']', APEX_ITEM.TEXT_FROM_LOV(new_row.WF_TASK_CONDITION, 'WF_TASK_AUTOASSIGN', null), -44444, record_version, APEX_ITEM.TEXT_FROM_LOV(old_row.WF_TASK_CONDITION, 'WF_TASK_AUTOASSIGN', null)); end if;    
           
            --If nvl(old_row.WF_TASK_ASSIGN_OVERRIDE, -1) <> nvl(new_row.WF_TASK_ASSIGN_OVERRIDE, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_ASSIGN_OVERRIDE ['|| new_row.wf_task_id ||']', APEX_ITEM.TEXT_FROM_LOV(new_row.WF_TASK_CONDITION, 'WF_TASK_ASSIGN_OVERRIDE', null), -44444, record_version, APEX_ITEM.TEXT_FROM_LOV(old_row.WF_TASK_CONDITION, 'WF_TASK_ASSIGN_OVERRIDE', null)); end if;    

            begin
                select
                    decode(new_row.wf_task_assign_override, 1, 'Yes', 0, 'No',
                           null)
                into l_temp
                from
                    dual;

            exception
                when others then
                    null;
            end;

            begin
                select
                    decode(old_row.wf_task_assign_override, 1, 'Yes', 0, 'No',
                           null)
                into l_temp_old
                from
                    dual;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.wf_task_assign_override, -1) <> nvl(new_row.wf_task_assign_override, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_ASSIGN_OVERRIDE ['
                                                                                || new_row.wf_task_id
                                                                                || ']', l_temp, -44444,
                                   record_version, l_temp_old);
            end if;

            begin
                select
                    case
                        when deleted = 1 then
                            user_fullname || ' (Deleted)'
                        else
                            user_fullname
                    end
                into l_temp
                from
                    gom_users
                where
                    user_id = new_row.wf_task_assign_userid;

            exception
                when others then
                    null;
            end;

            begin
                select
                    case
                        when deleted = 1 then
                            user_fullname || ' (Deleted)'
                        else
                            user_fullname
                    end
                into l_temp_old
                from
                    gom_users
                where
                    user_id = old_row.wf_task_assign_userid;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.wf_task_assign_userid, -1) <> nvl(new_row.wf_task_assign_userid, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_ASSIGN_USERID ['
                                                                                || new_row.wf_task_id
                                                                                || ']', l_temp, -44444,
                                   record_version, l_temp_old);
            end if;    
--            If nvl(old_row.WF_TASK_ASSIGN_USERID, -1) <> nvl(new_row.WF_TASK_ASSIGN_USERID, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_ASSIGN_USERID ['|| new_row.wf_task_id ||']', APEX_ITEM.TEXT_FROM_LOV(new_row.WF_TASK_CONDITION, 'WF_TASK_ASSIGN_USERID', null), -44444, record_version, APEX_ITEM.TEXT_FROM_LOV(old_row.WF_TASK_CONDITION, 'WF_TASK_ASSIGN_USERID', null)); end if;    
            begin
                select
                    lv_charval1
                into l_temp
                from
                    gom_lv
                where
                        lv_refid = 105
                    and lv_numval1 = new_row.wf_task_assign_userlevel;

            exception
                when others then
                    null;
            end;

            begin
                select
                    lv_charval1
                into l_temp_old
                from
                    gom_lv
                where
                        lv_refid = 105
                    and lv_numval1 = old_row.wf_task_assign_userlevel;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.wf_task_assign_userlevel, -1) <> nvl(new_row.wf_task_assign_userlevel, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_ASSIGN_USERLEVEL ['
                                                                                || new_row.wf_task_id
                                                                                || ']', l_temp, -44444,
                                   record_version, l_temp_old);
            end if;    
--            If nvl(old_row.WF_TASK_ASSIGN_USERLEVEL, -1) <> nvl(new_row.WF_TASK_ASSIGN_USERLEVEL, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_ASSIGN_USERLEVEL ['|| new_row.wf_task_id ||']', APEX_ITEM.TEXT_FROM_LOV(new_row.WF_TASK_CONDITION, 'WF_TASK_ASSIGN_USERLEVEL', null), -44444, record_version, APEX_ITEM.TEXT_FROM_LOV(old_row.WF_TASK_CONDITION, 'WF_TASK_ASSIGN_USERLEVEL', null)); end if;    
        elsif deleting = 1 then
            record_version := gom_current_record_version(-44444) + 1;
            if old_row.wf_task_kpi_high is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_KPI_HIGH ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);

            end if;

            if old_row.wf_task_kpi_low is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_KPI_LOW ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_id is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_ID ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_id is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_ID ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_name is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_NAME ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_description is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_DESCRIPTION ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_assignment_1 is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_ASSIGNMENT_1 ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_escalation is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_ESCALATION ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_escalation_workflow is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_ESCALATION_WORKFLOW ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_allow_attachments is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_ALLOW_ATTACHMENTS ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_allow_sendback is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_ALLOW_SENDBACK ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_allow_routetocomplete is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_ALLOW_ROUTETOCOMPLETE ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_daysallocated is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_DAYSALLOCATED ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_escalatedays is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_ESCALATEDAYS ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_notifydays is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_NOTIFYDAYS ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_createtime is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_CREATETIME ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_type is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_TYPE ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_sortorder is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_SORTORDER ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_bot_function is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_BOT_FUNCTION ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_lock_proc_rec is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_LOCK_PROC_REC ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_allowdateoverride is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_ALLOWDATEOVERRIDE ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_childform is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_CHILDFORM ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_hide_on_individ_assign is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_HIDE_ON_INDIVID_ASSIGN ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_completion_notif is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_COMPLETION_NOTIF ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_notify_create_user is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_NOTIFY_CREATE_USER ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_creation_notification is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_CREATION_NOTIFICATION ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_disabled is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_DISABLED ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_show_notes is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_SHOW_NOTES ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_incl_late_invest is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_INCL_LATE_INVEST ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_execute_field_validations is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_EXECUTE_FIELD_VALIDATIONS ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_condition is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_CONDITION ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_autoassign is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_AUTOASSIGN ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_assign_override is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_ASSIGN_OVERRIDE ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_assign_userid is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_ASSIGN_USERID ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

            if old_row.wf_task_assign_userlevel is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_ASSIGN_USERLEVEL ['
                                                                                || old_row.wf_task_id
                                                                                || ']', '[Deleted]', -44444,
                                   record_version);
            end if;

        end if; 
      -- Clear temp audit record after moving data into the audit log 
        delete from gom_wf_tasks_temp_audit
        where
            audit_seq = recs.audit_seq;

    end loop;
end;
/

