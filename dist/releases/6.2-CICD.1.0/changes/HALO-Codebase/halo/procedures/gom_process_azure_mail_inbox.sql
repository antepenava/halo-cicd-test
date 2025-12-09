-- liquibase formatted sql
-- changeset HALO:1764246506464 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_process_azure_mail_inbox.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_process_azure_mail_inbox.sql:null:957008ae9adf5217eecef9b2861882cd6238132f:create

create or replace procedure halo.gom_process_azure_mail_inbox (
    p_message    in clob,
    p_message_id in varchar2,
    p_master_id  out number,
    p_mailbox    in varchar2 default null
) is ------------------------------------------------  
-- Purpose:           This procedure processes Azure inbox messages (emails)  
-- Input/Output:      none  
-- Changes:            1.0 2022-09-06 AJ: Created  
--                     1.1, 2022-10-09, PSP: https://insife.atlassian.net/browse/HLP-2484 - Updated tagging of record  
--                     1.2, 2022-10-14, AJ: https://insife.atlassian.net/browse/HLP-2528 - Updated mail body to be fetched as HTML
--                     1.3, 2022-11-04, PSP, Updated to add recipient also for mails received unsolicited (not as a response to existing records) https://insife.atlassian.net/browse/HLP-2730
--					   1.4, 2022-11-10, AJ updated the inbound workflow id  and inbound tag HLP-2794
--					   1.5, 2022-11-21, AJ HLP-2730 the type for record rectified.
--                     1.6, 2022-11-30, PSP, Updated to default "parent-less" record to the normal intake process https://insife.atlassian.net/browse/HLP-2989 
--                     1.7  2022-12-05   https://insife.atlassian.net/browse/HLP-3037 PSP, Added switch to control the mail header Ref. no. + TZ
--                     1.8, 2022-12-17 psp, Added P_MASTER_ID to share new correspondence back to caller. Added p_mailbox parameter https://insife.atlassian.net/browse/HLP-3153 
--                     1.9, 2023-01-18 psp, Updated master title logic to awoid cut-off of the last character ( l_master_title := substr(substr(l_subject, 1, instr(l_subject, l_ref_prefix) - 1), 1, 255); ) 
--                     1.10, 2023-03-18 AJ, HLP-4344 Correspondence record with unexpected text updated body for independent correspondence.
--                     1.11, 2023-06-20 PSP, Updated attachment concatenation for ',' to use the append function 
--                     1.12  2023-06-20 Stjepan B, Added support for import of .eml (itemAttachment data types of attachment) in HALO from Microsoft Graph https://insife.atlassian.net/browse/HLP-5058
--                     1.13  2024-02-08 PSP, Updated to support multi-tenancy for the email receipt process - repairing the procedure to work with HALO 5 
--                     1.14 2024-02-12 PSP, Added generation of PDF from received email (original email)
--                     1.15 28-02-2024 PSP, HLP-8276, Added support for ;-separated mails in the workflow configurations (for correspondence)
--                     1.16 28-02-2024 PSP, HLP-8325, Fixed algorithm for deriving case number from subject line of mail
--                     1.17 24-10-2024 GK, HLP-9694, Added P_DESCRIPTION to GOM_ADD_ATTACHMENT call for PDF attachments
--                     1.18 2025-05-27 DH: CUST-1796 - Changed the logging from gom_write_log to HALO_DB_LOGGER.WRITE_LOG
--                     2.0  2025-07-09 JD: HLP-13780 MHRA Bloods Backport - add MHRA specific changes
------------------------------------------------   
    l_defaultworkflowid        number := gom_get_common_profile_value('SQS Email receiver', 'Workflow ID');
    l_environment              varchar2(1000) := gom_get_common_profile_value('Environment', 'Unique name');
    l_senderemail              varchar2(1000) := gom_get_common_profile_value('Core config', 'Sender email address'); 
  --l_maxMails NUMBER := 500;    -- Never process more than 500 mails in each iteration (this is a "backstop")
    l_cnt                      number := 0;
    l_body                     clob;
    l_message                  clob;
    l_to                       varchar2(1000) := p_mailbox;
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
    l_ref_prefix               varchar2(100) := ' ['
                                  || gom_get_common_profile_value('Azure mail', 'Mail subject reference prefix')
                                  || ' REF: ';
    l_messageenvironment       varchar2(100);
    l_queue                    clob;
    l_directionlabel           varchar2(10) := 'Inbound';
    l_type_id                  number;
    l_inboundtype              varchar2(100);
    l_wf_task_instance_id      number;
    l_mailroutedtargetworkflow number;
    l_errdetails               varchar2(100);
    l_coreprocess              number;
    l_attachments              clob;
    l_filenames                varchar2(2000);
    l_master_type_id           number;
    v_graph_endpoint           varchar2(1000) := gom_get_common_profile_value('Azure mail', 'Graph endpoint');
    v_move_folder              varchar2(1000) := gom_get_common_profile_value('Azure mail', 'Mailbox (move)');
    v_getmessagesendpoint      varchar2(1000);
    v_tok                      varchar2(4000);
    l_walletpath               varchar2(1000);
    v_attachment_req           utl_http.req;
    v_attachment_resp          utl_http.resp;
    v_att_resp                 long raw;
    v_att_resp_test            long raw;
    v_url_atts                 varchar2(4000);
    v_attachments              clob;
    v_attachment               clob;
    v_blob_buf                 blob := null;
    v_url_att                  varchar2(4000);
    v_buffer                   number(10) := 2000;
    v_error                    varchar2(4000);
    v_orgemail                 blob;
    v_attid                    number;
    v_filename                 varchar2(500) := 'Original email';
    v_description              gom_attachment.description%type;

  -- Code list that holds key mapping per mailbox
    v_mailboxmappingrefid      number := 104296;
    v_orgid                    number;
    v_createdbyuser            gom_users.user_login_id%type;
begin
    gom_set_session_tz();

    -- Get mailbox security config. (target organization and creation user)
    -- The code list is tenant specific
    begin
            /*
            8-feb-2024 PSP. 

            General Note: This procedure supports multi-tenant environments. It is called from a scheduler job (outside the context of APEX)
            The scheduler iterates through all tenants, and the procedure ensures that the appropriate mappings are retrieved. This assumes that the 
            wrapper scheduler sets the HALO context - this is not done in the package.

            Security note: It is important to keep mailbox secret / client ID configurations inside each tenant to avoid that tenants can 
            manually add other customers mailboxes and get access to the content.
            Each tenant must also update the "Mailbox target record mapping" codelist.
            */
        select
            lv_charval2,
            to_number(lv_charval3)
        into
            v_createdbyuser,
            v_orgid
        from
            gom_lv
        where
                upper(lv_charval1) = upper(p_mailbox)
            and lv_refid = v_mailboxmappingrefid
            and rownum = 1; -- There must only be one mailbox config (per tenant) - if multiple, grap the first..                    
    exception
        when others then
            v_createdbyuser := null;
            v_orgid := null;
    end;

    l_new_master_id := null;
    l_responseworkflowid := null;--HLP-13780
    l_message := p_message;
    l_errdetails := 'Getting email queue item details..';
    dbms_lob.createtemporary(l_body, true);
    select
        dat.mail_from,
        dat.mail_subject,
        dat.body
    into
        l_from,
        l_subject,
        l_body--, l_filenames
    from
            json_table ( l_message, '$'
                columns (
                    mail_to varchar2 ( 1000 ) path '$.toRecipients.emailAddress.address',
                    mail_from varchar2 ( 1000 ) path '$.sender.emailAddress.address',
                    mail_subject varchar2 ( 1000 ) path '$.subject',
                    body clob path '$.body.content'
                )
            )
        dat; 

        -- Process individual message
    v_getmessagesendpoint := '/v1.0/users/'
                             || p_mailbox
                             || '/mailFolders/inbox/messages';
    v_tok := azure_mail.get_azure_mail_token();
    halo_db_logger.write_log('AZURE', 'HALO', null, 'GOM_PROCESS_AZURE_MAIL_INBOX', 1,
                             'INFO: GOM_PROCESS_AZURE_MAIL_INBOX - P_MESSAGE_ID :' || p_message_id);

    apex_web_service.g_request_headers.delete();
    apex_web_service.g_request_headers(1).name := 'Authorization';
    apex_web_service.g_request_headers(1).value := 'Bearer ' || v_tok; -- We have a 30 min buffer so no need to get a new/refreshed token
    apex_web_service.g_request_headers(2).name := 'Content-type';
    apex_web_service.g_request_headers(2).value := 'application/json';
    v_url_atts := v_graph_endpoint
                  || v_getmessagesendpoint
                  || '/'
                  || p_message_id
                  || '/attachments'; -- Get specific message  attachments
    v_attachments := apex_web_service.make_rest_request(
        p_url         => v_url_atts,
        p_body        => null,
        p_http_method => 'GET'
    );

    halo_db_logger.write_log('AZURE',
                             'HALO',
                             null,
                             'GOM_PROCESS_AZURE_MAIL_INBOX',
                             1,
                             'INFO: GOM_PROCESS_AZURE_MAIL_INBOX - Processing '
                             || p_mailbox
                             || ' Attachments: '
                             || ' ---->'
                             || dbms_lob.substr(v_attachments, 3000));

    select
        listagg(
            case
                when dat.data_type = '#microsoft.graph.itemAttachment' then
                    dat.name || '.eml'
                else
                    dat.name
            end, ',')
    into l_filenames
    from
            json_table ( v_attachments, '$.value[*]'
                columns (
                    id varchar2 ( 4000 ) path '$.id',
                    name varchar2 path '$.name',
                    data_type varchar2 path '$."@odata.type"'
                )
            )
        dat;

    dbms_lob.createtemporary(l_attachments, true);
    dbms_lob.createtemporary(v_blob_buf, true);
    begin
        for attrec in (
            select
                *
            from
                json_table ( v_attachments, '$.value[*]'
                    columns (
                        id varchar2 path '$.id',
                        name varchar2 path '$.name',
                        data_type varchar2 path '$."@odata.type"'
                    )
                )
        ) loop
            halo_db_logger.write_log('AZURE', 'HALO', null, 'GOM_PROCESS_AZURE_MAIL_INBOX', 1,
                                     'INFO: GOM_PROCESS_AZURE_MAIL_INBOX - attRec.data_type => '
                                     || attrec.data_type
                                     || '   attRec.id => '
                                     || attrec.id);

            if attrec.data_type = '#microsoft.graph.itemAttachment' then
                v_tok := azure_mail.get_azure_mail_token();
                v_url_att := v_graph_endpoint
                             || v_getmessagesendpoint
                             || '/'
                             || p_message_id
                             || '/attachments/'
                             || attrec.id
                             || '/$value'; -- Get specific message  attachments      

          -- Set Oracle wallet 
                l_walletpath := gom_get_common_profile_value('Oracle Wallet', 'Path');
                if l_walletpath is not null then
                    utl_http.set_wallet(l_walletpath);
                else
                    halo_db_logger.write_log('AZURE', 'HALO', null, 'GOM_PROCESS_AZURE_MAIL_INBOX', 4,
                                             'ERROR: GOM_PROCESS_AZURE_MAIL_INBOX: Oracle Wallet - Path not configured in Common application parameters. Webservice call may fail if using HTTPs.'
                                             );
                end if;

                v_attachment_req := utl_http.begin_request(v_url_att, 'GET', 'HTTP/1.1');
                utl_http.set_header(v_attachment_req, 'Authorization', 'Bearer ' || v_tok);
                v_attachment_resp := utl_http.get_response(v_attachment_req);
                begin
                    loop
                        utl_http.read_raw(v_attachment_resp, v_att_resp, v_buffer);
                        dbms_lob.append(v_blob_buf,
                                        to_blob(v_att_resp));
                    end loop;
                exception
                    when utl_http.end_of_body then
                        null;
                end;

                utl_http.end_response(v_attachment_resp);
                utl_http.end_request(v_attachment_req);
                l_cnt := l_cnt + 1;
                if l_cnt = 1 then
                    dbms_lob.append(l_attachments,
                                    apex_web_service.blob2clobbase64(v_blob_buf));
                else
                    dbms_lob.append(l_attachments, ',');
                    dbms_lob.append(l_attachments,
                                    apex_web_service.blob2clobbase64(v_blob_buf));
                end if;

            else
                v_tok := azure_mail.get_azure_mail_token();
                apex_web_service.g_request_headers.delete();
                apex_web_service.g_request_headers(1).name := 'Authorization';
                apex_web_service.g_request_headers(1).value := 'Bearer ' || v_tok; -- We have a 30 min buffer so no need to get a new/refreshed token
                apex_web_service.g_request_headers(2).name := 'Content-type';
                apex_web_service.g_request_headers(2).value := 'application/json';
                v_url_att := v_graph_endpoint
                             || v_getmessagesendpoint
                             || '/'
                             || p_message_id
                             || '/attachments/'
                             || attrec.id; -- Get specific message  attachments      
                v_attachment := apex_web_service.make_rest_request(
                    p_url         => v_url_att,
                    p_body        => null,
                    p_http_method => 'GET'
                );

                for i in (
                    select
                        dat.attachments attachments
                    from
                            json_table ( v_attachment, '$'
                                columns (
                                    attachments clob path '$.contentBytes'
                                )
                            )
                        dat
                ) loop
                    l_cnt := l_cnt + 1;
                    halo_db_logger.write_log('AZURE',
                                             'HALO',
                                             null,
                                             'GOM_PROCESS_AZURE_MAIL_INBOX',
                                             1,
                                             'INFO: GOM_PROCESS_AZURE_MAIL_INBOX i.attachments=> ' || length(i.attachments));

                    if l_cnt = 1 then
                        dbms_lob.append(l_attachments, i.attachments);
                    else
                        dbms_lob.append(l_attachments, ',');
                        dbms_lob.append(l_attachments, i.attachments);
                    end if;

                end loop;

            end if;

        end loop;
    exception
        when others then
            halo_db_logger.write_log('AZURE', 'HALO', null, 'GOM_PROCESS_AZURE_MAIL_INBOX', 4,
                                     'ERROR: GOM_PROCESS_AZURE_MAIL_INBOX: Unexpected error during processing of the Azure inbox message. '
                                     || l_errdetails
                                     || '. '
                                     || sqlerrm
                                     || ' ------- '
                                     || dbms_utility.format_error_backtrace);

            p_master_id := null;
            return;
    end;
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
    -- Get workflow target based on the "to-mail": -- check this with Peter
    begin
        l_errdetails := 'Getting workflow target based on the to-mail..';
        select
            max(w.wf_id)
        into l_mailroutedtargetworkflow
        from
            gom_wf w
        where
                w.wf_enabled = 1
            and upper(l_to) in (
                select
                    regexp_substr(
                        upper(wf_correspondence_email),
                        '[^;]+',
                        1,
                        level
                    ) mail
                from
                    dual
                connect by
                    regexp_substr(
                        upper(wf_correspondence_email),
                        '[^;]+',
                        1,
                        level
                    ) is not null
            );

    exception
        when others then
            l_mailroutedtargetworkflow := null;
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
                   instr(l_subject, l_ref_prefix) - 1),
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
    if l_master_id is not null then
        l_errdetails := 'Getting details of existing record..';
        begin
            select
                decode(m.master_wf_id, 2784, null, m.master_parent_id), -- HLP-13780 
                m.master_wf_id,  
                /* 
                    Workflow routing logic:
                    1. if we have an incoming workflow configured (Workflow config > Incoming correspondence workflow)
                    2. If not, then use the same workflow as in the outbound workflow
                */
                nvl(w.wf_correspondence_in, m.master_wf_id),
                m.master_type
            into
                l_master_parent_id,
                l_master_wf_id,
                l_responseworkflowid,
                l_master_type_id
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

        if l_master_type_id is not null then
            select
                lv_charval1
            into l_inboundtype
            from
                gom_lv
            where
                    lv_refid = 10
                and lv_numval1 = l_master_type_id;

        else
            l_inboundtype := 'Email';
        end if;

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
                    and lv_charval1 = l_inboundtype
                    and lv_numval2 = l_responseworkflowid;

            exception
                when others then 
					-- HLP-13780 (CUST-718)
                    if l_inboundtype = 'Request for Footnote' then
                        select
                            lv_numval1
                        into l_type_id
                        from
                            gom_lv
                        where
                                lv_refid = 10
                            and lv_charval1 = 'Email'
                            and lv_numval2 = l_responseworkflowid;

                    else
                        l_inboundtype := null;
                    end if;
            end;

            select
                wf_coreprocess
            into l_coreprocess
            from
                gom_wf
            where
                wf_id = l_responseworkflowid;

            dbms_lob.append(l_body,
                            to_clob('<br /><p><strong>Subject: </strong>'
                                    || l_subject || '</p>'));
            dbms_lob.append(l_body,
                            to_clob('<p><strong>Sender / Reporter: </strong>'
                                    || l_from || '</p>'));
            dbms_lob.append(l_body,
                            to_clob('<p><strong>Received via: </strong>'
                                    || p_mailbox || '</p>'));
            dbms_lob.append(l_body,
                            to_clob('<p><strong>Date received: </strong>'
                                    || to_char(current_date, 'DD-MON-YYYY HH24:MI') || '</p>'));

            halo_db_logger.write_log('AZURE', 'HALO', null, 'GOM_PROCESS_AZURE_MAIL_INBOX', 1,
                                     'INFO: GOM_PROCESS_AZURE_MAIL_INBOX: w ID, Master parent ID is not null, starting GOM_CREATE_NEW_RECORD'
                                     );
            gom_create_new_record(
                p_parent_id                  => l_master_parent_id,
                p_wf_coreprocess             => l_coreprocess,
                p_orgentity_id               => v_orgid,
                p_territory_id               => null,
                p_title                      => l_master_title,
                p_wf_id                      => l_responseworkflowid,
                p_comments                   => null,
                p_type                       => l_type_id,
                p_new_record                 => l_new_master_id,
                p_schedule                   => 0, -- This is handled below 
                p_contents                   => l_body,
                p_attachments                => l_attachments,
                p_filenames                  => l_filenames,
                p_clobbase64_attachment_flag => 1,
                p_tag                        => l_directionlabel,
                p_recipient                  => l_from
            );

            if v_createdbyuser is not null then
                update gom_process_master
                set
                    master_created_by = v_createdbyuser
                where
                        current_revision = 1
                    and master_id = l_new_master_id;

            end if;

            halo_db_logger.write_log('AZURE', 'HALO', null, 'GOM_PROCESS_AZURE_MAIL_INBOX', 1,
                                     'INFO: GOM_PROCESS_AZURE_MAIL_INBOX: w ID, Master parent ID is not null, finished GOM_CREATE_NEW_RECORD'
                                     );

            -- Complete the current workflow on the outbound record
            gom_wf_instance_allcomplete(
                instance_id => gom_wf_current_task_inst_id(l_master_id),
                dueby       => current_date
            );
        end if;

    end if;
       ----------------------------------------------- 
       -- No existing record thread found > Create new, standalone correspondence record according to System configuration > SQS Email receiver > Workflow ID 
       ----------------------------------------------- 
    if l_master_id is null
       or l_master_parent_id is null then
        l_errdetails := 'Process as new item (not linked to existing master id)..';
        if l_responseworkflowid is null then -- HLP-13780
            l_responseworkflowid := nvl(l_mailroutedtargetworkflow, l_defaultworkflowid);
        end if;
        if l_responseworkflowid is not null then
            select
                wf_coreprocess
            into l_core_process_id
            from
                gom_wf
            where
                wf_id = l_responseworkflowid;
            -- Find record type
            begin
                select
                    lv_numval1
                into l_type_id
                from
                    gom_lv
                where
                        lv_refid = 10
                    and lv_charval1 = 'Email'
                    and lv_numval2 = l_responseworkflowid;

            exception
                when others then
                    l_inboundtype := null;
            end;

            dbms_lob.append(l_body,
                            to_clob('<br /><p><strong>Subject: </strong>'
                                    || l_subject || '</p>'));
            dbms_lob.append(l_body,
                            to_clob('<p><strong>Sender / Reporter: </strong>'
                                    || l_from || '</p>'));
            dbms_lob.append(l_body,
                            to_clob('<p><strong>Received via: </strong>'
                                    || p_mailbox || '</p>'));
            dbms_lob.append(l_body,
                            to_clob('<p><strong>Date received: </strong>'
                                    || to_char(current_date, 'DD-MON-YYYY HH24:MI') || '</p>'));

            halo_db_logger.write_log('AZURE', 'HALO', null, 'GOM_PROCESS_AZURE_MAIL_INBOX', 1,
                                     'INFO: GOM_PROCESS_AZURE_MAIL_INBOX: w ID, l_responseWorkflowID is not null, starting GOM_CREATE_NEW_RECORD'
                                     );
            if l_responseworkflowid = 2783 then		-- HLP-13780																								

                gom_create_new_record(
                    p_parent_id                  => null,
                    p_wf_coreprocess             => l_core_process_id,
                    p_title                      => substr(l_subject, 1, 254),
                    p_wf_id                      => l_responseworkflowid,
                    p_orgentity_id               => v_orgid,
                    p_wf_task_id                 => 4495,
                    p_description                => '',
                    p_type                       => l_type_id,
                    p_comments                   => 'This record is created from an email - no existing correspondence was found, and the email is therefore created as a new, standalone thread'
                    ,
                    p_new_record                 => l_new_master_id,
                    p_contents                   => l_body,
                    p_attachments                => l_attachments,
                    p_filenames                  => l_filenames,
                    p_clobbase64_attachment_flag => 1,
                    p_tag                        => l_directionlabel,
                    p_recipient                  => l_from
                );
            else
                gom_create_new_record(
                    p_parent_id                  => null,
                    p_wf_coreprocess             => l_core_process_id,
                    p_title                      => substr(l_subject, 1, 254),
                    p_wf_id                      => l_responseworkflowid,
                    p_orgentity_id               => v_orgid,
                    p_description                => '',
                    p_type                       => l_type_id,
                    p_comments                   => 'This record is created from an email - no existing correspondence was found, and the email is therefore created as a new, standalone thread'
                    ,
                    p_new_record                 => l_new_master_id,
                    p_contents                   => l_body,
                    p_attachments                => l_attachments,
                    p_filenames                  => l_filenames,
                    p_clobbase64_attachment_flag => 1,
                    p_tag                        => l_directionlabel,
                    p_recipient                  => l_from
                );
            end if;

            halo_db_logger.write_log('AZURE', 'HALO', null, 'GOM_PROCESS_AZURE_MAIL_INBOX', 1,
                                     'INFO: GOM_PROCESS_AZURE_MAIL_INBOX: w ID, l_responseWorkflowID is not null, finished GOM_CREATE_NEW_RECORD'
                                     );
            if v_createdbyuser is not null then
                update gom_process_master
                set
                    master_created_by = v_createdbyuser
                where
                        current_revision = 1
                    and master_id = l_new_master_id;

            end if;

        else
            halo_db_logger.write_log('AZURE', 'HALO', null, 'GOM_PROCESS_AZURE_MAIL_INBOX', 4,
                                     'ERROR: GOM_PROCESS_AZURE_MAIL_INBOX: No workflow is configured for SQS email processing (this should be setup either in System switch switch SQS Email receiver > Workflow ID, or via the Incoming email configured on workflows)'
                                     );
        end if;

    end if; 
    -- Attach original email as PDF
    if
        l_new_master_id is not null
        and l_body is not null
    then
        begin
            v_url_att := null;
            v_error := null;
            gom_html_to_pdf(
                p_html     => l_body,
                p_filename => v_filename || '.pdf',
                p_response => v_url_att,
                p_error    => v_error
            );

            dbms_lob.createtemporary(v_orgemail, false);
            if v_url_att is not null then
                v_orgemail := gom_download_url_object_blob(p_object_url => v_url_att);
                v_filename := v_filename || '.pdf';
                v_description := 'application/pdf';
            else
                    -- Attach raw HTML as PDF conversion failed
                v_orgemail := clob_to_blob(l_body);
                v_filename := v_filename || '.html';
            end if;

            gom_add_attachment(
                p_master_id            => l_new_master_id,
                p_revision             => gom_current_prec_revision(l_new_master_id),
                p_object_store_ref_key => gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                                          || '/'
                                          || get_unique_key(l_new_master_id,
                                                            gom_current_prec_revision(l_new_master_id))
                                          || '/'
                                          || v_filename,
                p_filename             => v_filename,
                p_title                => v_filename,
                p_description          => v_description,
                p_blob                 => v_orgemail,
                p_id                   => v_attid
            );

        exception
            when others then
                halo_db_logger.write_log('AZURE', 'HALO', null, 'GOM_PROCESS_AZURE_MAIL_INBOX', 4,
                                         'GOM_PROCESS_AZURE_MAIL_INBOX: Unable to attach the original email to the record'
                                         || l_errdetails
                                         || '. '
                                         || sqlerrm
                                         || ' ------- '
                                         || dbms_utility.format_error_backtrace);
        end;
    end if;

    p_master_id := l_new_master_id;
exception
    when others then
        halo_db_logger.write_log('AZURE', 'HALO', null, 'GOM_PROCESS_AZURE_MAIL_INBOX', 4,
                                 'ERROR: GOM_PROCESS_AZURE_MAIL_INBOX: Unexpected error during processing of the Azure inbox message. '
                                 || l_errdetails
                                 || '. '
                                 || sqlerrm
                                 || ' ------- '
                                 || dbms_utility.format_error_backtrace);

        p_master_id := null;
end;
/

