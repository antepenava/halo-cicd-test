-- liquibase formatted sql
-- changeset HALO:1764246526606 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_submit_report_via_email_to_dest.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_submit_report_via_email_to_dest.sql:null:7c8e8a54d80aae2725fbb65c12e5937ddde461eb:create

create or replace procedure halo.gom_submit_report_via_email_to_dest (
    p_instance_id number
) is 
------------------------------------------------ 
-- Purpose:            Submits generated reports to members of the configured reporting destination (Same logic as used in GOM_SUBMIT_REPORT_VIA_EMAIL but taking the organization from MASTER_ORGENTITY_DEST_ID rather the MASTER_ORGENTITY_ID)  
--                     Note that this procedure only sends via enforced TLS mails (ignoring user settings for whether the user accepts TLS enforced mails)
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update 
-- Changes:            
--                     4.1, 2023-12-21 PSP: Created  https://insife.atlassian.net/browse/HLP-7450
--                     5.0, 2024-05-01 PSP: HLP-8931, Updated title naming convention to add c.1.1 
------------------------------------------------  
    v_master_id               number := gom_get_instance_master_id(p_instance_id);
    l_id                      number;
    l_submission_not_required number;
    l_submission_blinded      number;
    l_master_title            varchar2(500);
    l_icsr_title              varchar2(500);
    l_icsr_blinding_status    varchar2(100) := gom_case_blinding_status(p_master_id => gom_get_parent_record_id(v_master_id));
    l_blinding_label          varchar2(100);
    l_mailbody                varchar2(4000) := gom_get_common_profile_value('Submission email configuration', 'Email body');
    l_tlsmailapi              varchar2(1000) := gom_get_common_profile_value('Secure mail', 'API Endpoint');
    l_tlsmailapikey           varchar2(1000) := gom_decrypt(gom_get_common_profile_value('Secure mail', 'API Key'));
    l_mailsubject             varchar(500) := gom_get_common_profile_value('Submission email configuration', 'Email subject');
    l_mailbody_link           varchar2(4000);
    l_burn_link               varchar2(4000);
    l_mail_id                 number;
    l_expire_burnlink         number;
    v_response                clob;
    l_presignedurl            clob;
    l_errormessage            clob;
begin 
     -- Get config. from switches   
    begin
        l_expire_burnlink := to_number ( gom_get_common_profile_value('Burn links', 'Expire (days)') );
        if l_expire_burnlink is null then
            l_expire_burnlink := 1;
        end if; -- Default                                                                  
    exception
        when others then
            l_expire_burnlink := 1; -- Default (catch if a non-valid value is configured in system configurations) 
    end; 
     -- Get Submission details
    begin
        select
            child_num_1,
            child_num_3,
            master_title
        into
            l_submission_not_required,
            l_submission_blinded,
            l_master_title
        from
                 gom_process_child
            join gom_process_master on child_id = master_id
                                       and child_revision = revision
        where
                child_id = v_master_id
            and child_current_revision = 1;

    exception
        when others then
            l_submission_not_required := 0;
    end;

    begin
        select
            nvl(c_1_1, master_title)
        into l_icsr_title
        from
            gom_process_master m
            left join gom_e2br3_c        c on c.master_id = m.master_id
                                       and c.revision = m.revision
        where
                m.master_id = gom_get_parent_record_id(v_master_id)
            and m.current_revision = 1;

    exception
        when others then
            l_icsr_title := 'Unable to retrieve ICSR information for this submission';
    end; 
     -- Blinding logic 
    if
        l_icsr_blinding_status = 'UNBLINDED'
        and nvl(l_submission_blinded, 0) = 0
    then
        l_blinding_label := ' (Unblinded)';
    end if;

    if nvl(l_submission_not_required, 0) = 0 then
        gom_write_log('INFO: GOM_SUBMIT_REPORT_VIA_EMAIL_TO_DEST. Start Email submission process');

            -- Get the receiver emails (users from the organizational entity selected as destination of the current record - NOTE THAT NO ACCESS CHECKS ARE PERFORMED - ALL USERS IN THE DEST. ORG. WITH VALID EMAILS WILL GET A MAIL) 
        for c1 in (
            select
                user_email,
                user_type,
                user_login_id,
                enforce_tls
            from
                gom_users
            where
                    email_notification = 1
                and nvl(deleted, 0) = 0
                and user_email is not null
                and user_orgentity in (
                    select
                        master_orgentity_dest_id
                    from
                        gom_process_master
                    where
                            current_revision = 1
                        and master_id = v_master_id
                        and nvl(master_deactivated, 0) = 0
                )
        ) loop
            gom_write_log('INFO: GOM_SUBMIT_REPORT_VIA_EMAIL_TO_DEST. Mail notification triggered to ' || c1.user_email);
            l_mailbody_link := '';
            l_burn_link := gom_create_burn_link(
                p_user_login_id    => c1.user_login_id,
                p_task_instance_id => p_instance_id,
                p_page             => 11
            );

            apex_web_service.g_request_headers.delete();
            apex_web_service.g_request_headers(1).name := 'x-api-key';
            apex_web_service.g_request_headers(1).value := l_tlsmailapikey;
            v_response := apex_web_service.make_rest_request(
                p_url         => l_tlsmailapi,
                p_body        => '{"data": [{"name": "'
                          || gom_get_common_profile_value('Core config', 'Sender email address')
                          || '", "source": "'
                          || gom_get_common_profile_value('Core config', 'Sender email address')
                          || '", "subject": "'
                          || l_mailsubject
                          || ' '
                          || l_icsr_title
                          || ' ('
                          || l_master_title
                          || l_blinding_label
                          || ')", "message": "'
                          || l_mailbody
                          || '<p>Go to HALOPV to acknowledge the receipt of the file: '
                          || l_burn_link
                          || '</p>'
                          || '", "isSecure": "True", "destination": "'
                          || c1.user_email
                          || '", "file": "'
                          || l_presignedurl
                          || '"}]}',
                p_http_method => 'POST'
            );

            gom_write_log('INFO: GOM_SUBMIT_REPORT_VIA_EMAIL_TO_DEST. TLS enforced mail sent to '
                          || c1.user_email
                          || ' - response from mail service: ' || v_response);
        end loop;

        update gom_wf_task_instance
        set
            wf_task_instance_notes = 'Auto-submit: Report submission task completed ' || v_master_id
        where
            wf_task_instance_id = p_instance_id; 
            -- Populate submission date
        update gom_process_child
        set
            child_date_1 = current_date
        where
                child_id = v_master_id
            and child_current_revision = 1
            and page_id = 116;

    else
        update gom_wf_task_instance
        set
            wf_task_instance_notes = 'Auto-submit: Submission not required for ' || v_master_id
        where
            wf_task_instance_id = p_instance_id;

    end if; 
    -- Done! Complete the workflow step and move to next task 
    gom_complete_wf_step_bot(p_instance_id);
    gom_write_log('INFO: GOM_SUBMIT_REPORT_VIA_EMAIL_TO_DEST. End email submission process');
exception
    when others then
        l_errormessage := sqlerrm;
        gom_write_log('ERROR: GOM_SUBMIT_REPORT_VIA_EMAIL_TO_DEST - Error processesing record '
                      || v_master_id
                      || ' ' || l_errormessage);
        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'Auto-submit: Unable to submit report - please see application error log for details, Record ID: '
                                     || v_master_id
                                     || '. '
                                     || l_errormessage
        where
            wf_task_instance_id = p_instance_id;

end;
/

