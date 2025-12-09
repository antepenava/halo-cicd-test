-- liquibase formatted sql
-- changeset HALO:1764324959800 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_submit_report_via_email.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_submit_report_via_email.sql:null:04f83ae51f779063ec9da8b161c32051654587e6:create

create or replace procedure halo.gom_submit_report_via_email (
    p_instance_id number
) is 
------------------------------------------------ 
-- Purpose:            Submits generated reports to members of the configured reporting destination  
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update 
-- Changes:            1.0, 2020-08-25 Created (PSP) 
--                     2.0, 2020-08-30 PSP: Updated to create links to page 1 instead of 29 (HALO 2.3)  
--                     3.0, 2022-08-06 CSP / AK: Updated to support multiple attachments JIRA HLP-1105
--                     4.0, 2022-08-09 PSP: Added API key (security hardening)
------------------------------------------------  
    v_master_id               number := gom_get_instance_master_id(p_instance_id);
    v_key                     varchar2(4000);
    v_attachment              blob;
    v_attachment_name         varchar2(4000);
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
    l_preassign_val           varchar2(4000);
    type key_list is
        table of varchar2(400) index by pls_integer;
    key_tab                   key_list;
    type attachment_name_list is
        table of varchar2(400) index by pls_integer;
    attachment_name_tab       key_list;
    l_cnt                     number := 0;
    l_cnt_key                 number := 0;
    l_errormessage            clob;
begin
    begin
        l_expire_burnlink := to_number ( gom_get_common_profile_value('Burn links', 'Expire (days)') );
        if l_expire_burnlink is null then
            l_expire_burnlink := 1;
        end if; -- Default                                                                  
    exception
        when others then
            l_expire_burnlink := 1; -- Default (catch if a non-valid value is configured in system configurations) 
    end;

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
            master_title
        into l_icsr_title
        from
            gom_process_master
        where
                master_id = gom_get_parent_record_id(v_master_id)
            and current_revision = 1;

    exception
        when others then
            l_icsr_title := 'Unable to retrieve ICSR information for this submission';
    end;

    if
        l_icsr_blinding_status = 'UNBLINDED'
        and nvl(l_submission_blinded, 0) = 0
    then
        l_blinding_label := ' (Unblinded)';
    end if;

    if nvl(l_submission_not_required, 0) = 0 then 
         -- dbms_lob.createtemporary(v_attachment, false); 
         -- Get attachment 
        begin
            for key_rec in (
                select
                    key
                from
                    (
                        select
                            xt."Key" key
                        from
                            gom_process_master,
                            xmltable ( xmlnamespaces ( default 'http://s3.amazonaws.com/doc/2006-03-01/' ),
                            'ListBucketResult/Contents'
                                    passing ( sys.xmltype.createxml(gom_s3_listobjects(gom_get_common_profile_value('S3 Integration',
                                    'S3_PROCESSREC_FOLDER')
                                                                                       || '/'
                                                                                       || get_unique_key(v_master_id,
                                                                                                         gom_current_prec_revision(v_master_id
                                                                                                         )) || '/')) )
                                columns
                                    "Key" varchar2(4000) path 'Key'
                            ) xt
                        where
                            ( master_id = v_master_id )
                            and current_revision = 1
                            and nvl(master_deactivated, 0) = 0
                    )
            ) loop
                l_cnt := l_cnt + 1;
                key_tab(l_cnt) := key_rec.key;
            end loop;
        exception
            when no_data_found then
                gom_write_log('ERROR: GOM_SUBMIT_REPORT_VIA_EMAIL - No attachment found for submission ' || v_master_id);
                update gom_wf_task_instance
                set
                    wf_flag_task_step = 1,
                    wf_task_instance_notes = 'GOM_SUBMIT_REPORT_VIA_EMAIL: Unable to submit report - no attachment found' || v_master_id
                where
                    wf_task_instance_id = p_instance_id;

                return;
        end;

        if
            key_tab.count > 0
            and key_tab(1) is not null
        then
            begin
                dbms_lob.createtemporary(l_presignedurl, true);
                for v_key in key_tab.first..key_tab.last loop
                    l_cnt_key := l_cnt_key + 1;
                -- Enable the following line to use BLOBs instead of presigned URLs
                -- v_attachment := GOM_DOWNLOAD_S3_OBJECT_BLOB(v_key); 
                    attachment_name_tab(l_cnt_key) := get_filename(key_tab(l_cnt_key));
                    l_preassign_val := gom_s3_presigned_url(
                        key_tab(l_cnt_key),
                        1
                    );
                    dbms_output.put_line('l_preassign_val: ' || l_preassign_val);
                --l_presignedURL := l_presignedURL||CHR(13)||CHR(10)||GOM_S3_PRESIGNED_URL(key_tab(l_cnt_key), 1);
                    dbms_lob.append(l_presignedurl, l_preassign_val || ',');
                --dbms_lob.append(l_presignedURL,CHR(13)||CHR(10));
                --l_preassign_val:=DBMS_LOB.SUBSTR(l_presignedURL,2000);
                end loop;

            exception
                when others then
                    dbms_output.put_line('Pos 2: ' || sqlerrm);
            end;

        end if;

        gom_write_log('INFO: GOM_SUBMIT_REPORT_VIA_EMAIL. Start Email submission process');
        if l_preassign_val is not null then 
            -- Get the receiver emails (users from the organizational entity owning the current record, with write access on the current task step) 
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
                            master_orgentity_id
                        from
                            gom_process_master
                        where
                                current_revision = 1
                            and master_id = v_master_id
                            and nvl(master_deactivated, 0) = 0
                    )
                    and gom_master_access(
                        p_process_record_id => v_master_id,
                        p_user_login_id     => user_login_id
                    ) = 1
                    and gom_user_task_instance_access(
                        p_task_instance_id => p_instance_id,
                        p_user_id          => user_login_id
                    ) = 2
            ) loop
                l_mailbody_link := '';
                l_burn_link := '';
                gom_write_log('INFO: GOM_SUBMIT_REPORT_VIA_EMAIL. Mail notification triggered to ' || c1.user_email);
                    -- Add burn link if user cannot receive secure (TLS) email
                if nvl(c1.enforce_tls, 0) != 1 then
                    l_burn_link := gom_create_burn_link(
                        p_user_login_id    => c1.user_login_id,
                        p_task_instance_id => p_instance_id
                    );
                    l_mailbody_link := '<p><a href="'
                                       || l_burn_link
                                       || '">'
                                       || l_burn_link
                                       || '</a></p>'
                                       || utl_tcp.crlf
                                       || '<p><b>OBS: </b><i>You receive this link because your email provider do not support secure email. Instead you can pickup the submission file directly from HALO, following the link above. '
                                       || 'The link is a one-time usage link which will automatically expire if not used. The link will expire on '
                                       || to_char(current_date + l_expire_burnlink, 'DD-MON-YYYY')
                                       || utl_tcp.crlf; 
                        -- Send normal AWS email (not enforced secure)
                    l_mail_id := apex_mail.send(
                        p_to        => c1.user_email,
                        p_from      => gom_get_common_profile_value('Core config', 'Sender email address'),
                        p_body      => 'Please use an HTML enabled mail program to read the full email text',
                        p_body_html => l_mailbody || l_mailbody_link,
                        p_subj      => l_mailsubject
                                  || ' '
                                  || l_icsr_title
                                  || ' ('
                                  || l_master_title
                                  || l_blinding_label
                                  || ')'
                    ); 
                        
						/* We do not send attachments for normal users - use the following code if it needs to be activated
                        if v_attachment is not null then 
                            APEX_MAIL.ADD_ATTACHMENT( 
                            p_mail_id    => l_mail_id, 
                            p_attachment => v_attachment, 
                            p_filename   => v_attachment_name, 
                            p_mime_type  => get_mimetype(v_attachment_name)); 
                        end if;
                        */
                    apex_mail.push_queue;
                    gom_write_log('INFO: GOM_SUBMIT_REPORT_VIA_EMAIL. Normal Mail sent to ' || c1.user_email);
                else -- Enforced TLS
                    -- Input format
                    /* {"data": 
                        [{
                        "name": "Bhawani", 
                        "source": "'bhawani.shankar@insife.com'",
                        "subject": "Test Subject", 
                        "message": "This is my message",
                        "isSecure": "True/False", 
                        "destination": "bhawani.shankar@insife.com",
                        "file": "https://pdfbhawani.s3.amazonaws.com/Input/sample2pdf.pdf?AWSAccessKeyId=AKIAYPBEZWLQWJCO5WPO&Signature=GzHDX6ugzZdwL9f3S3ro7qNvRl4%3D&Expires=1598880998"}]}
                     */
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
                                  || '", "isSecure": "True", "destination": "'
                                  || c1.user_email
                                  || '", "file": "'
                                  || l_presignedurl
                                  || '"}]}',
                        p_http_method => 'POST'
                    );

                    gom_write_log('INFO: GOM_SUBMIT_REPORT_VIA_EMAIL. TLS enforced mail sent to '
                                  || c1.user_email
                                  || ' - response from mail service: ' || v_response);
                end if;

            end loop;
        else
            gom_write_log('ERROR: GOM_SUBMIT_REPORT_VIA_EMAIL - Unable to download attachment for submission ' || v_master_id);
            return;
        end if;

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
    gom_write_log('INFO: GOM_SUBMIT_REPORT_VIA_EMAIL. End email submission process');
exception
    when others then
        l_errormessage := sqlerrm;
        gom_write_log('ERROR: GOM_SUBMIT_REPORT_VIA_EMAIL_TEST - Error processesing record '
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

