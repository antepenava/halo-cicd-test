-- liquibase formatted sql
-- changeset HALO:1764324949566 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_process_sqs_mail_queue.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_process_sqs_mail_queue.sql:null:a2db87f06b3e2037a64999961720194a8ef186ff:create

create or replace procedure halo.gom_process_sqs_mail_queue is ------------------------------------------------  
-- Purpose:           This procedure processes SQS messages (emails)  
-- Input/Output:      none  
-- Changes:            1.0 2020-06-21 PSP: Created  
--                     1.1 2022-01-05 PSP: Bug fix to avoid infinite loop 
--                     1.2 2022-02-02 PSP: Added response mail  
--                     1.3 2022-02-25 PSP: Added environment parameter to make sure the system only pull its owns records 
--                     1.4 2022-03-16 PSP: Updated to make sure that the to-mail is either part of a workflow config - OR is identical to the default sender mail from HALO 
--                                         Added max. processing limit of 500 per iteration
--                                         Added check of URL availability
--                     1.5  2025-05-27 DH: CUST-1796 - Changed the logging from gom_write_log to HALO_DB_LOGGER.WRITE_LOG

------------------------------------------------   
    l_defaultworkflowid        number := gom_get_common_profile_value('SQS Email receiver', 'Workflow ID');
    l_environment              varchar2(1000) := gom_get_common_profile_value('Environment', 'Unique name');
    l_senderemail              varchar2(1000) := gom_get_common_profile_value('Core config', 'Sender email address');
    l_maxmails                 number := 500; -- Never process more than 500 mails in each iteration (this is a "backstop")
    l_cnt                      number := 0;
    l_body                     clob;
    l_message                  clob;
    l_to                       varchar2(1000);
    l_from                     varchar2(1000);
    l_subject                  varchar2(1000);
    l_messagehandle            varchar2(1000);
    l_messageidentifier        varchar2(100);
    l_comprehend               clob;
    l_master_id                number;
    l_new_master_id            number;
    l_core_process_id          number;
    l_responseworkflowid       number;
    l_master_wf_id             number;
    l_master_parent_id         number;
    l_master_title             varchar2(255);
    l_ref_prefix               varchar2(100) := '[HALO REF: ';
    l_messageenvironment       varchar2(100);
    l_queue                    clob;
    l_directionlabel           varchar2(10) := 'Inbound';
    l_type_id                  number;
    l_inboundtypetype          varchar2(10) := 'Email';
    l_wf_task_instance_id      number;
    l_mailroutedtargetworkflow number;
    l_errdetails               varchar2(100);
    l_coreprocess              number;
    l_attachments              clob;
    l_filenames                varchar2(2000);
begin
    loop
        l_cnt := l_cnt + 1;
        l_new_master_id := null;
        l_errdetails := 'Getting email queue item..';
        l_queue := gom_get_sqs_email_queue_item(); 
        -- Quite if SQS receiver is not configured..   
        if l_queue is null then
            exit;
        end if;
        -- URL is available - process..
        l_errdetails := 'Processing queue item..';
        begin
            select
                dat.receipthandle,
                dat.body
            into
                l_messagehandle,
                l_message
            from
                    json_table ( l_queue, '$.ReceiveMessageResponse.ReceiveMessageResult.messages[*]'
                        columns (
                            receipthandle varchar2 ( 1000 ) path '$.ReceiptHandle',
                            body clob path '$.Body'
                        )
                    )
                dat;

        exception
            when no_data_found then
                halo_db_logger.write_log('EMAIL', 'HALO', null, 'GOM_PROCESS_SQS_MAIL_QUEUE', 1,
                                         'INFO: GOM_PROCESS_SQS_MAIL_QUEUE: No more mails to process .. Response from Queue service: ' || l_queue
                                         );

                return;
        end;

        if l_messagehandle is not null then
            l_errdetails := 'Getting email queue item details..';
            select
                dat.mail_to,
                dat.mail_from,
                dat.mail_subject,
                dat.body
            into
                l_to,
                l_from,
                l_subject,
                l_body--, l_filenames
            from
                    json_table ( l_message, '$'
                        columns (
                            mail_to varchar2 ( 1000 ) path '$.to',
                            mail_from varchar2 ( 1000 ) path '$.from',
                            mail_subject varchar2 ( 1000 ) path '$.subject',
                            body clob path '$.body'
                        )
                    )
                dat;

            select
                listagg(dat.filenames, ',')
            into l_filenames
            from
                    json_table ( l_message, '$'
                        columns (
                            nested path '$.filenames[*]'
                                columns (
                                    filenames varchar2 ( 1000 ) path '$'
                                )
                        )
                    )
                dat;

            dbms_lob.createtemporary(l_attachments, true);
            for i in (
                select
                    dat.attachments attachments
                from
                        json_table ( l_message, '$'
                            columns (
                                nested path '$.mail_attachments[*]'
                                    columns (
                                        attachments clob path '$'
                                    )
                            )
                        )
                    dat
            ) loop
                dbms_lob.append(l_attachments, i.attachments || ',');
            end loop;

            l_attachments := dbms_lob.substr(l_attachments,
                                             dbms_lob.getlength(l_attachments) - 1,
                                             1);
            -- Handle full mail formats (i.e. "Peter <peter@insife.com>")  
            if instr(l_from, '<') > 0 then
                l_from := substr(l_from,
                                 instr(l_from, '<') + 1,
                                 instr(l_from, '>') - instr(l_from, '<') - 1);
            end if;   
            -- Handle full mail formats (i.e. "Peter <peter@insife.com>")  
            if instr(l_to, '<') > 0 then
                l_to := substr(l_to,
                               instr(l_to, '<') + 1,
                               instr(l_to, '>') - instr(l_to, '<') - 1);
            end if;  
            -- Get workflow target based on the "to-mail":
            begin
                l_errdetails := 'Getting workflow target based on the to-mail..';
                select
                    max(wf_id)
                into l_mailroutedtargetworkflow
                from
                    gom_wf
                where
                        wf_enabled = 1
                    and upper(wf_correspondence_email) = upper(l_to);

            exception
                when others then
                    l_mailroutedtargetworkflow := null;
                -- Check if mail matches the default HALO sender mail
                    if upper(l_to) != upper(l_senderemail) then 
                    -- Skip to next message - this was not "our" message as none of the mails matched. 
                    -- Skipping means that the queue item is not purged, but by timing it out we avoid processing again (in this iteration)
                    -- IMPORTANT: This method means that multiple systems using the same queue, should be scheduled to run in separate schedules (otherwise they will timeout each other)
                        continue;
                    end if;
            end;
            -----------------------------------------------  
            -- Try to find matching HALO record for this environment
            ----------------------------------------------- 
            begin
                l_errdetails := 'Getting matching HALO record based on ID..';
                    -- I.e. "123456-INSIFEDEV"
                l_messageidentifier := substr(l_subject,
                                              instr(l_subject, l_ref_prefix) + 11,
                                              instr(l_subject, ']') -(instr(l_subject, l_ref_prefix) + 11)); 
                    -- I.e. "123456"
                l_master_id := substr(l_messageidentifier,
                                      1,
                                      instr(l_messageidentifier, '-') - 1); -- Get the Master ID portion of the message identifier (remove the environment)
                    -- "I.e "INSIFEDEV"
                l_messageenvironment := substr(l_messageidentifier,
                                               instr(l_messageidentifier, '-') + 1,
                                               length(l_messageidentifier)); -- Get the Master ID portion of the message identifier (remove the environment)
                    -- I.e. 
                l_master_title := substr(
                    substr(l_subject,
                           1,
                           instr(l_subject, l_ref_prefix) - 3),
                    1,
                    255
                );

            exception
                when others then
                    l_master_id := null;
            end; 
            ----------------------------------------------- 
            -- check if the mail is related to an existing record which we will update (adding new correspondence child record and closing the step on the existing correspondence record) 
            ----------------------------------------------- 
			--IF environment not matching skip to next record without deleting from queue
            if l_messageenvironment = l_environment then
                if l_master_id is not null then
                    l_errdetails := 'Getting details of existing record..';
                    begin
                        select
                            m.master_parent_id,
                            m.master_wf_id,  
                        /* 
                            Workflow routing logic:
                            1. Check if we find a target workflow on reciever mail-address
                            2. If not, then check if we have an incoming workflow configured (Workflow config > Incoming correspondence workflow)
                            3. If not, then use the same workflow as in the outbound workflow
                        */
                            nvl(l_mailroutedtargetworkflow,
                                nvl(w.wf_correspondence_in, m.master_wf_id))
                        into
                            l_master_parent_id,
                            l_master_wf_id,
                            l_responseworkflowid
                        from
                                 gom_process_master m
                            join gom_wf w on w.wf_id = m.master_wf_id
                        where
                                m.master_id = l_master_id
                            and m.current_revision = 1;

                    exception
                        when no_data_found then
                            l_master_parent_id := null;
                            l_master_wf_id := null;
                    end;

                    if l_master_parent_id is not null then -- We found an existing correspondence thread and will use that workflow if something else is not configured
                        l_errdetails := 'Create new record..';
                    -- Find record type
                        begin
                            select
                                lv_numval1
                            into l_type_id
                            from
                                gom_lv
                            where
                                    lv_refid = 10
                                and lv_charval1 = l_inboundtypetype
                                and lv_numval2 = l_responseworkflowid;

                        exception
                            when others then
                                l_inboundtypetype := null;
                        end;

                        select
                            wf_coreprocess
                        into l_coreprocess
                        from
                            gom_wf
                        where
                            wf_id = l_responseworkflowid;

                        gom_create_new_record(
                            p_parent_id      => l_master_parent_id,
                            p_wf_coreprocess => l_coreprocess,
                            p_orgentity_id   => null,
                            p_territory_id   => null,
                            p_title          => l_master_title,
                            p_wf_id          => l_responseworkflowid,
                            p_comments       => null,
                            p_type           => l_type_id,
                            p_new_record     => l_new_master_id,
                            p_schedule       => 0, -- This is handled below 
                            p_contents       => l_body,
                            p_attachments    => l_attachments,
                            p_filenames      => l_filenames
                        );

                        insert into gom_notifications (
                            notif_id,
                            master_id,
                            master_revision,
                            recipient
                        ) values ( gom_notifications_seq.nextval,
                                   l_new_master_id,
                                   1,
                                   l_from ); 
                    -- Complete the current workflow on the outbound record
                        gom_wf_instance_allcomplete(
                            instance_id => gom_wf_current_task_inst_id(l_master_id),
                            dueby       => current_date
                        );
                    else
                        halo_db_logger.write_log('EMAIL', 'HALO', null, 'GOM_PROCESS_SQS_MAIL_QUEUE', 4,
                                                 'ERROR: GOM_PROCESS_SQS_MAIL_QUEUE: No parent record found for correspondance ' || l_master_id
                                                 );
                    end if; 
            ----------------------------------------------- 
            -- No existing record found > Create new, standalone correspondence record according to System configuration > SQS Email receiver > Workflow ID 
            ----------------------------------------------- 
                else
                    l_errdetails := 'Process as new item (not linked to existing master id)..';
                    l_responseworkflowid := nvl(l_mailroutedtargetworkflow, l_defaultworkflowid);
                    if l_responseworkflowid is not null then
                        select
                            wf_coreprocess
                        into l_core_process_id
                        from
                            gom_wf
                        where
                            wf_id = l_responseworkflowid;

                        gom_create_new_record(
                            p_parent_id      => null,
                            p_wf_coreprocess => l_core_process_id,
                            p_title          => substr(l_subject, 1, 254),
                            p_wf_id          => l_responseworkflowid,
                            p_description    => '',
                            p_type           => null,
                            p_comments       => 'This record is created from an email - no existing correspondence was found, and the email is therefore created as a new, standalone thread'
                            ,
                            p_new_record     => l_new_master_id,
                            p_contents       => replace(
                                replace(l_body,
                                        chr(10),
                                        '<br />'),
                                chr(13),
                                '<br /> '
                            ),
                            p_attachments    => l_attachments,
                            p_filenames      => l_filenames
                        );

                    else
                        halo_db_logger.write_log('EMAIL', 'HALO', null, 'GOM_PROCESS_SQS_MAIL_QUEUE', 4,
                                                 'ERROR: GOM_PROCESS_SQS_MAIL_QUEUE: No workflow is configured for SQS email processing (this should be setup either in System switch switch SQS Email receiver > Workflow ID, or via the Incoming email configured on workflows)'
                                                 );
                    end if;

                end if;

                if l_new_master_id is not null then
                -- Tag record as inbound
                    gom_add_keywords(
                        p_master_id => l_new_master_id,
                        p_keyword   => l_directionlabel,
                        p_context   => 'TAG',
                        p_update    => 1
                    );

                end if;
            -- Run workflow logic
                l_errdetails := 'Start workflow on new record (Master ID: '
                                || l_new_master_id
                                || '. WF ID '
                                || l_responseworkflowid
                                || ')..';
                gom_wf_new_task_instance_intake(
                    p_task_id         => gom_get_first_wf_task_id(l_responseworkflowid),
                    p_master_id       => l_new_master_id,
                    p_revision        => 1,
                    p_instance_id_out => l_wf_task_instance_id
                );

                gom_purge_sqs_email_queue_item(l_messagehandle);
            else
                halo_db_logger.write_log('EMAIL', 'HALO', null, 'GOM_PROCESS_SQS_MAIL_QUEUE', 1,
                                         'INFO: GOM_PROCESS_SQS_MAIL_QUEUE: No more messages to process');
            end if;

        end if;

        exit when l_messagehandle is null
                  or l_cnt > l_maxmails;  -- "Emergency" brake - we skip when queue is empty, OR if we reach a max threshold (to avoid the queue running indefinetly in case of unforeseen issues)
    end loop;
exception
    when others then
        halo_db_logger.write_log('EMAIL', 'HALO', null, 'GOM_PROCESS_SQS_MAIL_QUEUE', 4,
                                 'ERROR: GOM_PROCESS_SQS_MAIL_QUEUE: Unexpected error during processing of the SQS message queue. '
                                 || l_errdetails
                                 || '. '
                                 || sqlerrm);
end;
/

