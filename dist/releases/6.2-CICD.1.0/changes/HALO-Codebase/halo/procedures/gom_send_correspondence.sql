-- liquibase formatted sql
-- changeset HALO:1764324956772 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_send_correspondence.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_send_correspondence.sql:null:d2ec59c0e6a733e2e5fb9b0e5a868077616b90ff:create

create or replace procedure halo.gom_send_correspondence (
    p_instance_id in number
) is  
------------------------------------------------  
-- Purpose:           This automator sends out correspondance to configured recipients 
-- Input/Output:       
--                    p_instance_id: task instance ID of the record which is the subject of the notification  
-- Changes:           1.0, 2021-10-25 Created (JIRA HAL-99) 
--                    1.1, 2022-02-26 Updated to split on emails and environment  
--                    1.2, 2022-03-29 Added push queue (PSP)
--                                          
------------------------------------------------  

    l_sender         varchar2(1000) := gom_get_common_profile_value('Core config', 'Sender email address');
    l_environment    varchar2(1000) := gom_get_common_profile_value('Environment', 'Unique name');
    l_body_html      clob;
    l_subject        varchar2(4000);
    l_master_id      number := gom_get_instance_master_id(p_instance_id);
    l_master_title   varchar2(255);
    v_response       clob;
    l_mail_id        number;
    l_body           clob;
    l_cnt            number := 0;
    l_cnt_invalid    number := 0;
    l_ref_prefix     varchar2(100) := ' [HALO REF: ';
    l_error          varchar2(500);
    l_binarydoc      blob;
    l_directionlabel varchar2(10) := 'Outbound';
    cursor correspondence is
    select
        notif_id,
        recipient,
        group_id
    from
        gom_notifications
    where
        sent_timestamp is null
        and master_id = l_master_id
        and recipient is not null;

begin  
    -- Get mail content 
    select
        master_contents,
        master_title
    into
        l_body_html,
        l_master_title
    from
        gom_process_master
    where
            master_id = l_master_id
        and current_revision = 1;

    l_error := 'Getting mail content..';
    for rcpt in correspondence loop
        l_error := 'Looping through recipients..';
        if gom_valid_email(rcpt.recipient) = 0 then
            l_cnt_invalid := l_cnt_invalid + 1;
        else
            l_error := 'Sending mail to ' || rcpt.recipient;
            l_mail_id := apex_mail.send(
                p_to        => rcpt.recipient,
                p_from      => l_sender,
                p_body      => null,
                p_body_html => to_char(l_body_html),
                p_subj      => l_master_title
                          || l_ref_prefix
                          || l_master_id
                          || '-'
                          || l_environment
                          || ']', -- Environment must be unique across all systems using the same queue
                p_cc        => null,
                p_bcc       => null,
                p_replyto   => null
            );

            for att in (
                select
                    gom_s3_presigned_url(key, 1)    url,
                    substr(key,
                           instr(key, '/', -1) + 1) label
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
                                                                                       || get_unique_key(l_master_id) || '/')) )
                                columns
                                    "Key" varchar2(4000) path 'Key'
                            ) xt
                        where
                            ( master_id = l_master_id )
                            and nvl(master_deactivated, 0) = 0
                            and current_revision = 1
                    )
            ) loop 
      
            -- Handle attachments 
                dbms_lob.createtemporary(l_binarydoc, false);
                l_binarydoc := gom_download_url_object_blob(p_object_url => att.url);
                if l_binarydoc is not null then
                    apex_mail.add_attachment(
                        p_mail_id    => l_mail_id,
                        p_attachment => l_binarydoc,
                        p_filename   => att.label,
                        p_mime_type  => 'application/octet-stream'
                    );
                end if;

            end loop;

            apex_mail.push_queue;
            l_error := 'Update record as sent';
            update gom_notifications
            set
                sent_timestamp = current_timestamp
            where
                notif_id = rcpt.notif_id;

            l_cnt := l_cnt + 1;
        end if;

    end loop; 
    -- Tag record as outbound
    gom_add_keywords(
        p_master_id => l_master_id,
        p_keyword   => l_directionlabel,
        p_context   => 'TAG',
        p_update    => 1
    );

    l_error := 'Complete task';
    gom_complete_wf_step_bot(p_instance_id);
    update gom_wf_task_instance
    set
        wf_task_instance_notes = 'GOM_SEND_CORRESPONDENCE: Correspondence submitted successfully to '
                                 || l_cnt
                                 || ' recipients. (Failed: '
                                 || l_cnt_invalid
                                 || ')'
    where
        wf_task_instance_id = p_instance_id;

exception
    when others then
        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'An error occured during email transmission to the corresponance recipients ('
                                     || l_error
                                     || ')'
        where
            wf_task_instance_id = p_instance_id;

        gom_write_log('ERROR: GOM_SEND_CORRESPONDENCE: An unexpected error occured during email transmission. Instance ID: '
                      || p_instance_id
                      || '. Error message: ' || substr(sqlerrm, 1, 2000));

end;
/

