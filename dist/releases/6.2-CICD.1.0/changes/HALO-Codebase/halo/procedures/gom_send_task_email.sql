-- liquibase formatted sql
-- changeset HALO:1764246522640 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_send_task_email.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_send_task_email.sql:null:46d35e19f2f387d810b9cf7e3a00eefb568e6f49:create

create or replace procedure halo.gom_send_task_email (
    recipient   in varchar2,
    instance_id in number,
    message     in varchar2 default null
) is 
------------------------------------------------ 
-- Purpose:           This procedure generates and sends task emails (notification of new task) 
-- Input/Output:      recipient: email adress of the recipient (people in the assigment group for the task) 
--                    instance_id: task instance ID to include in the notification 
-- Changes:            1.0, 2018-12-13 Created (PSP) 
--                     2.0, 2019-06-23 (PSP) Added security context settings to ensure that package can run when called from backend jobs. Sender email updated to use configured value. Application ID updated to use configured value 
--                     3.0, 2019-09-28 (PSP) Added custom message support 
--                     4.0, 2020-08-30 PSP: Updated to create links to page 1 instead of 29 (HALO 2.3)   
--                     5.0, 2025-07-02  JD: HLP-13583 - add P101_LOGIN_ENTITY_ID parameter to HALO email link    
------------------------------------------------  
    l_body         clob;
    l_body_html    clob;
    l_duedate      varchar2(12);
    l_task_details clob;
    l_entity_id    number := sys_context('halo_ctx', 'HALO_ENTITY_ID');
begin
    if
        recipient is not null
        and instance_id is not null
    then
        apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
        select
            '<h2>Task details</h2><table><tr><td><b>Record ID:</b></td><td>'
            || gom_wf.wf_recordprefix
            || '_'
            || gom_wf_task_instance.wf_task_processrecordid
            || ' (Revision '
            || gom_wf_task_instance.process_record_revision
            || ')</td></tr>'
            || '<tr><td><b>Title:</b></td><td>'
            || gm.master_title
            || '</td></tr>'
            || '<tr><td><b>Task:</b></td><td>'
            || gom_wf_tasks.wf_task_name
            || '</td></tr>'
            || '<tr><td><b>Re-routed?</b></td><td>'
            || decode(gom_wf_task_instance.wf_task_instance_routedback, 1, 'Yes', 'No')
            || '</td></tr>'
            || '<tr><td><b>Due date:</b></td><td>'
            || to_char(gom_wf_task_instance.wf_task_instance_dueby, 'DD-MON-YYYY')
            || '</td></tr>'
            || '<tr><td><b>Message:</b></td><td>'
            || message
            || '</td></tr></table>'
        into l_task_details
        from
            gom_wf_task_instance,
            gom_wf_tasks       gom_wf_tasks,
            gom_wf,
            gom_process_master gm
        where
                gm.master_id = gom_wf_task_instance.wf_task_processrecordid
            and gm.current_revision = 1
            and gom_wf_tasks.wf_task_id = gom_wf_task_instance.wf_task_instance_taskid
            and gom_wf.wf_id = gom_wf_task_instance.wf_id
            and gom_wf_task_instance.wf_task_instance_id = instance_id;

        select
            to_char(wf_task_instance_dueby, 'DD-MON-YYYY')
        into l_duedate
        from
            gom_wf_task_instance
        where
            wf_task_instance_id = instance_id;

        l_body := 'To view the content of this message, please use an HTML enabled mail client.' || utl_tcp.crlf;
        l_body_html := '<html><body>'
                       || utl_tcp.crlf
                       || '<p>You (or your group) have a new HALO PV task assignment: <a href="'
                       || apex_mail.get_instance_url
                       || 'f?p='
                       || gom_get_common_profile_value('Core config', 'Application Id')
                       || ':101:::::P101_LOGIN_ENTITY_ID,P101_WF_TASK_INSTANCE_ID:'
                       || l_entity_id
                       || ','
                       || instance_id
                       || ':">Go to Task in HALO PV</a></p>'
                       || utl_tcp.crlf
                       || utl_tcp.crlf
                       || l_task_details
                       || utl_tcp.crlf
                       || '<p><i>This email was sent automatically from HALO PV. To disable automatic emails, please modify your user configuration settings in HALO: <a href="'
                       || apex_mail.get_instance_url
                       || 'f?p='
                       || gom_get_common_profile_value('Core config', 'Application Id')
                       || ':30">User Settings</a> (Edit my Information > Email notifications)</i></p>'
                       || utl_tcp.crlf
                       || '</body></html>';

        apex_mail.send(
            p_to        => recipient,
            p_from      => gom_get_common_profile_value('Core config', 'Sender email address'),
            p_body      => l_body,
            p_body_html => l_body_html,
            p_subj      => 'You have a new HALO PV task assignment (due '
                      || l_duedate
                      || ')'
        );

        gom_write_log('INFO: Notification email sent. See APEX workspace mail log for details.');
        apex_mail.push_queue;
    else
        gom_write_log('ERROR: Missing recipient or instance ID in GOM_SEMD_TASK_EMAIL. Instance_id: '
                      || instance_id
                      || '. Recipient: ' || recipient);
    end if;
exception
    when others then
        gom_write_log('ERROR: GOM_SEND_TASK_EMAIL: An unexpected error occured during email transmission. Instance ID: '
                      || instance_id
                      || '. Error message: ' || substr(sqlerrm, 1, 2000));
end;
/

