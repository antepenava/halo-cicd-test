-- liquibase formatted sql
-- changeset HALO:1764324981795 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_wf_aud_proc.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_wf_aud_proc.sql:null:192c674902d1cd5dd88af3cce16072cbc31144b8:create

create or replace procedure halo.gom_wf_aud_proc is   
------------------------------------------------  
-- Purpose:            Writes pending audit records to the shared audit log for GOM_WF  
-- Input/Output:      https://halotest.insife.cloud:8080/ords/f?p=4500:FUNCTION_DEPENDENCIES:14928548234793::NO:RP:: N/A  
-- Version:            1.0, 2019-06-10  
-- Changes:            1.0, Created (PSP)  
--                     2.0, Updated to align with HALO 2.1 changes  
--                     3.0, 2020-02-14 PSP, Added WF_DEFAULT_PARENT_WF (HALO 2.2)  
--                     4.0, 2020-07-27 PSP, Added WF_TASK_CREATE_ROLE (2.2.7)  
--                     5.0, 12-NOV-2020 PSP, Added decoding of yes-no fields (HALO 2.3.1) 
--                     6.0, 24-10-2021 PSP, Added WF_TYPE JIRA hal-99  
--                     7.0, 26-02-2022 PSP, Added WF_TITLE_OVERWRITE_TAG (JIRA HLP-494) 
--                     8.0, 08-08-2022 PSP, Added support of "old" values (JIRA HLP-1904)
--                     9.0, 19-10-2023 JD, Added context filter for multi-tenancy
--                    10.0, 2024-11-28 HLP-10294 reset the deleting flag
--                    11.0, 2025-02-03 JD, Added WF_SHOW_OPEN_DEFAULT, WF_SHOW_COMPLETED_DEFAULT, WF_SHOW_LAST_DEFAULT (HLP-7822/10773)
--                    12.0, 2025-06-19 AJ, Call for APEX_ITEM.TEXT_FROM_LOV replaced with selecting the values in proc itself
------------------------------------------------   
    old_row        gom_wf_temp_audit%rowtype;
    new_row        gom_wf_temp_audit%rowtype;
    l_temp         varchar2(4000 char);
    l_temp_old     varchar2(4000 char);
    deleting       number := 0;
    record_version number;
    cursor audit_recs is   
     -- Fetch unprocessed audit records (ordered to ensure the audit entries are processed in the correct order if multiple exist for the same record)  
    select distinct
        audit_seq
    from
        gom_wf_temp_audit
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
            gom_wf_temp_audit
        where
                audit_seq = recs.audit_seq
            and old_new = 'OLD';

        begin
            select
                *
            into new_row
            from
                gom_wf_temp_audit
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
            record_version := gom_current_record_version(-55555) + 1;
            if nvl(old_row.wf_id, -1) <> nvl(new_row.wf_id, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_ID ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_id, -55555,
                                   record_version, old_row.wf_id);

            end if;

            if nvl(old_row.wf_name, -1) <> nvl(new_row.wf_name, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_NAME ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_name, -55555,
                                   record_version, old_row.wf_name);
            end if;

            if nvl(old_row.wf_title_label, -1) <> nvl(new_row.wf_title_label, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TITLE_LABEL ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_title_label, -55555,
                                   record_version, old_row.wf_title_label);
            end if;

            begin
                select
                    usergroup_name
                into l_temp
                from
                    gom_usergroups
                where
                    usergroup_id = new_row.wf_owner_id;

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
                    usergroup_id = old_row.wf_owner_id;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.wf_owner_id, -1) <> nvl(new_row.wf_owner_id, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_OWNER_ID ['
                                                                                || new_row.wf_id
                                                                                || ']', l_temp, -55555,
                                   record_version, l_temp_old);
            end if;  
--            if nvl(old_row.WF_OWNER_ID, -1) <> nvl(new_row.WF_OWNER_ID, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'WF_OWNER_ID ['|| new_row.wf_id ||']', APEX_ITEM.TEXT_FROM_LOV(new_row.WF_OWNER_ID, 'USERGROUPS', null), -55555, record_version, APEX_ITEM.TEXT_FROM_LOV(old_row.WF_OWNER_ID, 'USERGROUPS', null)); end if;  
            if nvl(old_row.wf_createtime, to_date('01-jan-1900', 'dd-mon-yyyy hh24:mi:ss')) <> nvl(new_row.wf_createtime, to_date('01-jan-1900'
            , 'dd-mon-yyyy hh24:mi:ss')) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_CREATETIME ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_createtime, -55555,
                                   record_version, old_row.wf_createtime);
            end if;

            if nvl(old_row.wf_recordprefix, -1) <> nvl(new_row.wf_recordprefix, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_RECORDPREFIX ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_recordprefix, -55555,
                                   record_version, old_row.wf_recordprefix);
            end if;

            begin
                select
                    process
                into l_temp
                from
                    view_processes
                where
                    process_id = new_row.wf_coreprocess;

            exception
                when others then
                    null;
            end;

            begin
                select
                    process
                into l_temp_old
                from
                    view_processes
                where
                    process_id = old_row.wf_coreprocess;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.wf_coreprocess, -1) <> nvl(new_row.wf_coreprocess, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_COREPROCESS ['
                                                                                || new_row.wf_id
                                                                                || ']', l_temp, -55555,
                                   record_version, l_temp_old);
            end if;  
--            if nvl(old_row.WF_COREPROCESS, -1) <> nvl(new_row.WF_COREPROCESS, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'WF_COREPROCESS ['|| new_row.wf_id ||']', APEX_ITEM.TEXT_FROM_LOV(new_row.WF_COREPROCESS, 'CORE_PROCESSES', null), -55555, record_version, APEX_ITEM.TEXT_FROM_LOV(old_row.WF_COREPROCESS, 'CORE_PROCESSES', null)); end if;  
            if nvl(old_row.wf_process_workflow_allocation, -1) <> nvl(new_row.wf_process_workflow_allocation, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_PROCESS_WORKFLOW_ALLOCATION ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_process_workflow_allocation, -55555
                                                                                ,
                                   record_version, old_row.wf_process_workflow_allocation);
            end if;

            if nvl(old_row.wf_kpi_low, -1) <> nvl(new_row.wf_kpi_low, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_KPI_LOW ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_kpi_low, -55555,
                                   record_version, old_row.wf_kpi_low);
            end if;

            if nvl(old_row.wf_kpi_high, -1) <> nvl(new_row.wf_kpi_high, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_KPI_HIGH ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_kpi_high, -55555,
                                   record_version, old_row.wf_kpi_high);
            end if;

            if nvl(old_row.wf_sortorder, -1) <> nvl(new_row.wf_sortorder, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_SORTORDER ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_sortorder, -55555,
                                   record_version, old_row.wf_sortorder);
            end if;

            if nvl(old_row.wf_lock_proc_rec_on_complete, -1) <> nvl(new_row.wf_lock_proc_rec_on_complete, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_LOCK_PROC_REC_ON_COMPLETE ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_lock_proc_rec_on_complete),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_lock_proc_rec_on_complete));
            end if;

            if nvl(old_row.wf_enabled, -1) <> nvl(new_row.wf_enabled, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_ENABLED ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_enabled),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_enabled));
            end if;

            if nvl(old_row.wf_link_study, -1) <> nvl(new_row.wf_link_study, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_LINK_STUDY ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_link_study),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_link_study));
            end if;

            if nvl(old_row.wf_link_product, -1) <> nvl(new_row.wf_link_product, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_LINK_PRODUCT ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_link_product),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_link_product));
            end if;

            if nvl(old_row.wf_link_orgentity, -1) <> nvl(new_row.wf_link_orgentity, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_LINK_ORGENTITY ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_link_orgentity),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_link_orgentity));
            end if;

            if nvl(old_row.wf_link_territory, -1) <> nvl(new_row.wf_link_territory, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_LINK_TERRITORY ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_link_territory),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_link_territory));
            end if;

            if nvl(old_row.wf_link_type, -1) <> nvl(new_row.wf_link_type, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_LINK_TYPE ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_link_type),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_link_type));
            end if;

            if nvl(old_row.wf_link_reportingdestination, -1) <> nvl(new_row.wf_link_reportingdestination, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_LINK_REPORTINGDESTINATION ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_link_reportingdestination),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_link_reportingdestination));
            end if;

            begin
                select
                    usergroup_name
                into l_temp
                from
                    gom_usergroups
                where
                    usergroup_id = new_row.wf_link_dueby;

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
                    usergroup_id = old_row.wf_link_dueby;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.wf_link_dueby, -1) <> nvl(new_row.wf_link_dueby, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_LINK_DUEBY ['
                                                                                || new_row.wf_id
                                                                                || ']', l_temp, -55555,
                                   record_version, l_temp_old);
            end if;

            if nvl(old_row.wf_link_customercomplaint, -1) <> nvl(new_row.wf_link_customercomplaint, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_LINK_CUSTOMERCOMPLAINT ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_link_customercomplaint, -55555,
                                   record_version, old_row.wf_link_customercomplaint);
            end if;

            if nvl(old_row.wf_link_medinfo, -1) <> nvl(new_row.wf_link_medinfo, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_LINK_MEDINFO ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_link_medinfo, -55555,
                                   record_version, old_row.wf_link_medinfo);
            end if;

            begin
                select
                    lv_charval1
                into l_temp
                from
                    gom_lv
                where
                        lv_refid = 5
                    and lv_numval1 = new_row.wf_childform;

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
                    and lv_numval1 = old_row.wf_childform;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.wf_childform, -1) <> nvl(new_row.wf_childform, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_CHILDFORM ['
                                                                                || new_row.wf_id
                                                                                || ']', l_temp, -55555,
                                   record_version, l_temp_old);
            end if;  
--            if nvl(old_row.WF_CHILDFORM, -1) <> nvl(new_row.WF_CHILDFORM, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'WF_CHILDFORM ['|| new_row.wf_id ||']', APEX_ITEM.TEXT_FROM_LOV(new_row.WF_CHILDFORM, 'FORMS', null), -55555, record_version, APEX_ITEM.TEXT_FROM_LOV(old_row.WF_CHILDFORM, 'FORMS', null)); end if;  
            if nvl(old_row.wf_link_assignedto, -1) <> nvl(new_row.wf_link_assignedto, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_LINK_ASSIGNEDTO ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_link_assignedto),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_link_assignedto));
            end if;

            if nvl(old_row.wf_record_details, -1) <> nvl(new_row.wf_record_details, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_RECORD_DETAILS ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_record_details),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_record_details));
            end if;

            if nvl(old_row.wf_basic_information, -1) <> nvl(new_row.wf_basic_information, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_BASIC_INFORMATION ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_basic_information, -55555,
                                   record_version, old_row.wf_basic_information);
            end if;

            if nvl(old_row.wf_workflow_actions, -1) <> nvl(new_row.wf_workflow_actions, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_WORKFLOW_ACTIONS ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_workflow_actions),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_workflow_actions));
            end if;

            if nvl(old_row.wf_child_records, -1) <> nvl(new_row.wf_child_records, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_CHILD_RECORDS ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_child_records),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_child_records));
            end if;

            if nvl(old_row.wf_access_filters, -1) <> nvl(new_row.wf_access_filters, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_ACCESS_FILTERS ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_access_filters, -55555,
                                   record_version, old_row.wf_access_filters);
            end if;

            if nvl(old_row.wf_print, -1) <> nvl(new_row.wf_print, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_PRINT ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_print),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_print));
            end if;

            if nvl(old_row.wf_notifications, -1) <> nvl(new_row.wf_notifications, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_NOTIFICATIONS ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_notifications),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_notifications));
            end if;

            begin
                select
                    wf_name
                into l_temp
                from
                    gom_wf
                where
                        wf_enabled = 1
                    and wf_id = new_row.wf_default_parent_wf;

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
                    and wf_id = old_row.wf_default_parent_wf;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.wf_default_parent_wf, -1) <> nvl(new_row.wf_default_parent_wf, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_DEFAULT_PARENT_WF ['
                                                                                || new_row.wf_id
                                                                                || ']', l_temp, -55555,
                                   record_version, l_temp_old);
            end if;  
--            if nvl(old_row.WF_DEFAULT_PARENT_WF, -1) <> nvl(new_row.WF_DEFAULT_PARENT_WF, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'WF_DEFAULT_PARENT_WF ['|| new_row.wf_id ||']', APEX_ITEM.TEXT_FROM_LOV(new_row.WF_DEFAULT_PARENT_WF, 'WORKFLOWS', null), -55555, record_version, APEX_ITEM.TEXT_FROM_LOV(old_row.WF_DEFAULT_PARENT_WF, 'WORKFLOWS', null)); end if;  
            begin
                select
                    'PAGE '
                    || page_id
                    || ' - '
                    || page_title
                into l_temp
                from
                    apex_application_pages
                where
                        application_id = v('APP_ID')
                    and page_id = new_row.wf_default_details_form;

            exception
                when others then
                    null;
            end;

            begin
                select
                    'PAGE '
                    || page_id
                    || ' - '
                    || page_title
                into l_temp_old
                from
                    apex_application_pages
                where
                        application_id = v('APP_ID')
                    and page_id = old_row.wf_default_details_form;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.wf_default_details_form, -1) <> nvl(new_row.wf_default_details_form, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_DEFAULT_DETAILS_FORM ['
                                                                                || new_row.wf_id
                                                                                || ']', l_temp, -55555,
                                   record_version, l_temp_old);
            end if;  
--            if nvl(old_row.WF_DEFAULT_DETAILS_FORM, -1) <> nvl(new_row.WF_DEFAULT_DETAILS_FORM, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'WF_DEFAULT_DETAILS_FORM ['|| new_row.wf_id ||']', APEX_ITEM.TEXT_FROM_LOV(new_row.WF_DEFAULT_DETAILS_FORM, 'APPLICATION_PAGES', null), -55555, record_version, APEX_ITEM.TEXT_FROM_LOV(old_row.WF_DEFAULT_DETAILS_FORM, 'APPLICATION_PAGES', null)); end if;  
            if nvl(old_row.wf_default_parent_wf_label, -1) <> nvl(new_row.wf_default_parent_wf_label, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_DEFAULT_PARENT_WF_LABEL ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_default_parent_wf_label, -55555,
                                   record_version, old_row.wf_default_parent_wf_label);
            end if;

            begin
                select
                    wf_name
                into l_temp
                from
                    gom_wf
                where
                        wf_enabled = 1
                    and wf_id = new_row.wf_default_child_wf;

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
                    and wf_id = old_row.wf_default_child_wf;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.wf_default_child_wf, -1) <> nvl(new_row.wf_default_child_wf, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_DEFAULT_CHILD_WF ['
                                                                                || new_row.wf_id
                                                                                || ']', l_temp, -55555,
                                   record_version, l_temp_old);
            end if;  
--            if nvl(old_row.WF_DEFAULT_CHILD_WF, -1) <> nvl(new_row.WF_DEFAULT_CHILD_WF, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'WF_DEFAULT_CHILD_WF ['|| new_row.wf_id ||']', APEX_ITEM.TEXT_FROM_LOV(new_row.WF_DEFAULT_CHILD_WF, 'WORKFLOWS', null), -55555, record_version, APEX_ITEM.TEXT_FROM_LOV(old_row.WF_DEFAULT_CHILD_WF, 'WORKFLOWS', null)); end if;  
            if nvl(old_row.wf_default_child_wf_label, -1) <> nvl(new_row.wf_default_child_wf_label, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_DEFAULT_CHILD_WF_LABEL ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_default_child_wf_label, -55555,
                                   record_version, old_row.wf_default_child_wf_label);
            end if;

            begin
                select
                    usergroup_name
                into l_temp
                from
                    gom_usergroups
                where
                    usergroup_id = new_row.wf_task_create_role;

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
                    usergroup_id = old_row.wf_task_create_role;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.wf_task_create_role, -1) <> nvl(new_row.wf_task_create_role, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_CREATE_ROLE ['
                                                                                || new_row.wf_id
                                                                                || ']', l_temp, -55555,
                                   record_version, l_temp_old);
            end if;

            if nvl(old_row.wf_org_persons, -1) <> nvl(new_row.wf_org_persons, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_ORG_PERSONS ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_org_persons),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_org_persons));
            end if;

            if nvl(old_row.wf_org_agreement_info, -1) <> nvl(new_row.wf_org_agreement_info, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_ORG_AGREEMENT_INFO ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_org_agreement_info),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_org_agreement_info));
            end if;

            if nvl(old_row.wf_org_reporting_obligations, -1) <> nvl(new_row.wf_org_reporting_obligations, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_ORG_REPORTING_OBLIGATIONS ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_org_reporting_obligations),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_org_reporting_obligations));
            end if;

            if nvl(old_row.wf_org_territories, -1) <> nvl(new_row.wf_org_territories, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_ORG_TERRITORIES ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_org_territories),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_org_territories));
            end if;

            if nvl(old_row.wf_org_products, -1) <> nvl(new_row.wf_org_products, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_ORG_PRODUCTS ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_org_products),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_org_products));
            end if;

            if nvl(old_row.wf_org_roles, -1) <> nvl(new_row.wf_org_roles, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_ORG_ROLES ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_org_roles),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_org_roles));
            end if;

            if nvl(old_row.wf_org_organization, -1) <> nvl(new_row.wf_org_organization, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_ORG_ORGANIZATION ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_org_organization),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_org_organization));
            end if;

            if nvl(old_row.wf_org_benchmarking, -1) <> nvl(new_row.wf_org_benchmarking, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_ORG_BENCHMARKING ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_org_benchmarking),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_org_benchmarking));
            end if;

            if nvl(old_row.wf_show_print_help, -1) <> nvl(new_row.wf_show_print_help, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_SHOW_PRINT_HELP ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_show_print_help, -55555,
                                   record_version, old_row.wf_show_print_help);
            end if;

            if nvl(old_row.wf_show_custom_url_help, -1) <> nvl(new_row.wf_show_custom_url_help, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_SHOW_CUSTOM_URL_HELP ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_show_custom_url_help, -55555,
                                   record_version, old_row.wf_show_custom_url_help);
            end if;

            if nvl(old_row.wf_upload_to_working_on_init, -1) <> nvl(new_row.wf_upload_to_working_on_init, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'WF_UPLOAD_TO_WORKING_ON_INIT  ['
                                   || new_row.wf_id
                                   || ']',
                                   gom_decode_yesno(new_row.wf_upload_to_working_on_init),
                                   -55555,
                                   record_version,
                                   gom_decode_yesno(old_row.wf_upload_to_working_on_init));
            end if;

            if nvl(old_row.wf_task_create_options, -1) <> nvl(new_row.wf_task_create_options, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TASK_CREATE_OPTIONS  ['
                                                                                || new_row.wf_id
                                                                                || ']',
                                   case new_row.wf_task_create_options
                                       when 1 then
                                           'Both'
                                       when 2 then
                                           'Wizard'
                                       when 3 then
                                           'Normal create'
                                       else
                                           null
                                   end, -55555,
                                   record_version,
                                   case old_row.wf_task_create_options
                                       when 1 then
                                           'Both'
                                       when 2 then
                                           'Wizard'
                                       when 3 then
                                           'Normal create'
                                       else
                                           null
                                   end
                );
            end if;

            if nvl(old_row.wf_type, -1) <> nvl(new_row.wf_type, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TYPE  ['
                                                                                || new_row.wf_id
                                                                                || ']',
                                   case new_row.wf_type
                                       when 1 then
                                           'Normal'
                                       when 2 then
                                           'Correspondance'
                                       else
                                           null
                                   end, -55555,
                                   record_version,
                                   case old_row.wf_type
                                       when 1 then
                                           'Normal'
                                       when 2 then
                                           'Correspondance'
                                       else
                                           null
                                   end
                );
            end if;

            if nvl(old_row.wf_correspondence_in, -1) <> nvl(new_row.wf_correspondence_in, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_CORRESPONDENCE_IN  ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_correspondence_in, -55555,
                                   record_version, old_row.wf_correspondence_in);
            end if;

            if nvl(old_row.wf_correspondence_email, -1) <> nvl(new_row.wf_correspondence_email, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_CORRESPONDENCE_EMAIL  ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_correspondence_email, -55555,
                                   record_version, old_row.wf_correspondence_email);
            end if;

            if nvl(old_row.wf_title_overwrite_tag, -1) <> nvl(new_row.wf_title_overwrite_tag, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_TITLE_OVERWRITE_TAG  ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_title_overwrite_tag, -55555,
                                   record_version, old_row.wf_title_overwrite_tag);
            end if;

            if nvl(old_row.wf_description_switch, -1) <> nvl(new_row.wf_description_switch, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_DESCRIPTION_SWITCH  ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_description_switch, -55555,
                                   record_version, old_row.wf_description_switch);
            end if;

            if nvl(old_row.wf_notes_switch, -1) <> nvl(new_row.wf_notes_switch, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_NOTES_SWITCH  ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_notes_switch, -55555,
                                   record_version, old_row.wf_notes_switch);
            end if;

            if nvl(old_row.wf_summary_switch, -1) <> nvl(new_row.wf_summary_switch, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_SUMMARY_SWITCH  ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_summary_switch, -55555,
                                   record_version, old_row.wf_summary_switch);
            end if;

            if nvl(old_row.wf_summary_id, -1) <> nvl(new_row.wf_summary_id, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_SUMMARY_ID  ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_summary_id, -55555,
                                   record_version, old_row.wf_summary_id);
            end if;

            if nvl(old_row.wf_show_open_default, -1) <> nvl(new_row.wf_show_open_default, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_SHOW_OPEN_DEFAULT  ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_show_open_default, -55555,
                                   record_version, old_row.wf_show_open_default);
            end if;

            if nvl(old_row.wf_show_completed_default, -1) <> nvl(new_row.wf_show_completed_default, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_SHOW_COMPLETED_DEFAULT  ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_show_completed_default, -55555,
                                   record_version, old_row.wf_show_completed_default);
            end if;

            begin
                select
                    nvl(lv_charval1, '-')
                into l_temp
                from
                    gom_lv
                where
                        lv_refid = 116906
                    and lv_numval1 = new_row.wf_show_last_default;

            exception
                when others then
                    null;
            end;

            begin
                select
                    nvl(lv_charval1, '-')
                into l_temp_old
                from
                    gom_lv
                where
                        lv_refid = 116906
                    and lv_numval1 = old_row.wf_show_last_default;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.wf_show_last_default, -1) <> nvl(new_row.wf_show_last_default, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_SHOW_LAST_DEFAULT  ['
                                                                                || new_row.wf_id
                                                                                || ']', l_temp, -55555,
                                   record_version, l_temp_old);
            end if;

            if nvl(old_row.wf_priority_sql, -1) <> nvl(new_row.wf_priority_sql, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'WF_PRIORITY_SQL  ['
                                                                                || new_row.wf_id
                                                                                || ']', new_row.wf_priority_sql, -55555,
                                   record_version, old_row.wf_priority_sql);
            end if;

        elsif deleting = 1 then
            record_version := gom_current_record_version(-55555) + 1;
            if old_row.wf_id is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_ID ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);

            end if;

            if old_row.wf_name is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_NAME ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_title_label is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TITLE_LABEL ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_owner_id is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_OWNER_ID ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_createtime is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_CREATETIME ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_recordprefix is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_RECORDPREFIX ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_coreprocess is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_COREPROCESS ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_process_workflow_allocation is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_PROCESS_WORKFLOW_ALLOCATION ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_kpi_low is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_KPI_LOW ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_kpi_high is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_KPI_HIGH ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_sortorder is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_SORTORDER ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_lock_proc_rec_on_complete is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_LOCK_PROC_REC_ON_COMPLETE ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_enabled is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_ENABLED ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_link_study is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_LINK_STUDY ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_link_product is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_LINK_PRODUCT ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_link_orgentity is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_LINK_ORGENTITY ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_link_territory is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_LINK_TERRITORY ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_link_type is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_LINK_TYPE ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_link_reportingdestination is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_LINK_REPORTINGDESTINATION ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_link_dueby is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_LINK_DUEBY ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_link_customercomplaint is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_LINK_CUSTOMERCOMPLAINT ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_link_medinfo is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_LINK_MEDINFO ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_childform is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_CHILDFORM ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_link_assignedto is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_LINK_ASSIGNEDTO ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_record_details is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_RECORD_DETAILS ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_basic_information is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_BASIC_INFORMATION ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_workflow_actions is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_WORKFLOW_ACTIONS ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_child_records is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_CHILD_RECORDS ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_access_filters is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_ACCESS_FILTERS ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_print is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_PRINT ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_notifications is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_NOTIFICATIONS ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_default_parent_wf is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_DEFAULT_PARENT_WF ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_default_details_form is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_DEFAULT_DETAILS_FORM ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_default_parent_wf_label is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_DEFAULT_PARENT_WF_LABEL ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_default_child_wf is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_DEFAULT_CHILD_WF ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_default_child_wf_label is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_DEFAULT_CHILD_WF_LABEL ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_org_persons is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_ORG_PERSONS ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_org_agreement_info is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_ORG_AGREEMENT_INFO ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_org_territories is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_ORG_TERRITORIES ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_org_products is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_ORG_PRODUCTS ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_org_roles is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_ORG_ROLES ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_org_organization is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_ORG_ORGANIZATION ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_org_benchmarking is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_ORG_BENCHMARKING ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_show_print_help is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_SHOW_PRINT_HELP ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_show_custom_url_help is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_SHOW_CUSTOM_URL_HELP ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_task_create_role is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_CREATE_ROLE ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_upload_to_working_on_init is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_UPLOAD_TO_WORKING_ON_INIT ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_task_create_options is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TASK_CREATE_OPTIONS ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_type is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TYPE ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_correspondence_in is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_CORRESPONDENCE_IN ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_correspondence_email is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_CORRESPONDENCE_EMAIL ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_title_overwrite_tag is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_TITLE_OVERWRITE_TAG ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_description_switch is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_DESCRIPTION_SWITCH ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_notes_switch is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_NOTES_SWITCH ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_summary_switch is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_SUMMARY_SWITCH ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_summary_id is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_SUMMARY_ID ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_show_open_default is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_SHOW_OPEN_DEFAULT ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_show_completed_default is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_SHOW_COMPLETED_DEFAULT ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_show_last_default is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_SHOW_LAST_DEFAULT ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

            if old_row.wf_priority_sql is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'WF_PRIORITY_SQL ['
                                                                                || old_row.wf_id
                                                                                || ']', '[Deleted]', -55555,
                                   record_version);
            end if;

        end if;  
      -- Clear temp audit record after moving data into the audit log  
        delete from gom_wf_temp_audit
        where
            audit_seq = recs.audit_seq;

    end loop;
end;
/

