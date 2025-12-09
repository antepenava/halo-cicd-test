-- liquibase formatted sql
-- changeset HALO:1764324673580 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\azure_mail.sql
-- sqlcl_snapshot src/database/halo/package_bodies/azure_mail.sql:null:8c65685f5ff4da4ddd937f08026cb34fbbf77f02:create

create or replace package body halo.azure_mail as
------------------------------------------------ 
-- Purpose:            This Procedure processes the inbound and outbound mails from Azure Mail inbox 
-- Input/Output:       p_instance_id: ID of the current task (Send correspondence) for outbound mails and scheduler job runs GET_AZURE_MAIL for inbound mails. 
-- Version:            1.0 
-- Changes:            1.1 AJ HLP-2110 - Added SEND_CORRESPONDENCE_VIA_AZURE and GET_ATTACHMENTS_JSON
--                     1.2 PSP, HLP-2729: Updated to use separate sender- and reciever mailboxes
--                     1.3 PSP, HLP-2730: Updated to allow provision of a fixed mail body (mailBody) when sending mail correspondence,
--                              Updated error handling to make sure the workflow history is always updated with errors, should they occur.
--                              The procedure responsible for sending mails is updated to raise errors (this should never be silently logged without notifying end users)
--					        1.4      HLP-2794 Changes made to AZURE_GET_MAIL to fetch from inbox only
--  				        1.5      HLP-2729 AZURE_GET_MAIL after loading to HALO move the message to archive folder instead of deleting
--                     1.6      HLP-2989 Updated GET_AZURE_MAIL to support multiple mailboxes JIRA HLP-2989
--                     1.7      HLP-3037: 2022-12-05 PSP, Added switch to control the mail header Ref. no.
--                     1.8      HLP-3074 Updated GET_AZURE_MAIL to fetch only 10 mails per iteration
--                     1.9      HLP-3153, psp, Additional error handling added + p_mailbox parameter in call to mail processing proc.
--                     2.0      HLP-3771, SEND_CORRESPONDENCE_VIA_AZURE: Added return statement in error block, removed to_char on the html_body.    
--                     2.1      HLP-5058: Stjepan B.   2023-06-20 Added support for import of .eml (itemAttachment data types of attachment) in HALO from Microsoft Graph
--                     2.2     28-02-2024 PSP, HLP-8276, Added support for ;-separated mails in the workflow configurations (for correspondence)
--                     2.3     2024-05-05 HLP-8997 - only complete if mail is successfully sent (SEND_CORRESPONDENCE_VIA_AZURE)
--                     2.4     19-05-2024 PSP, HLP-8335 - Block acks to noreply emails (configurable)
--                     2.5     27-05-2024 PSP, HLP-9305 - Updated GET_ATTACHMENTS_JSON to correctly map attachment extension to the mime-type codelist.     
--                     2.6     08-01-2025 Akash Jacob, HLP-7339 - enhance debug options - 
--                     2.7     20-11-2025 PSP & ML, HLP-15571, corrected the regexp SQL that use the values in l_ackSuppressList (changed : to ,)

------------------------------------------------
    procedure write_log (
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is
    begin
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                 p_text);
    end;

    procedure log_error (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_error, p_logtext);
    end;

    procedure log_warn (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
    end;

    procedure log_info (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
    end;

    procedure log_debug (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_debug, p_logtext);
    end;
---------------------------------------------------
    function get_azure_mail_token return varchar2 is
---------------------------------------------------
        v_tok             varchar2(4000);
        v_response        clob;
        v_exp             timestamp;
        v_maxresponsetime number := 20; -- Secs to wait for response
        v_user            varchar2(400) := 'AZURE_MAIL';
        v_client          varchar2(4000) := gom_decrypt(gom_get_common_profile_value('Azure mail', 'Client ID'));
        v_secret          varchar2(4000) := gom_decrypt(gom_get_common_profile_value('Azure mail', 'Secret'));
        v_token_endpoint  varchar2(1000) := gom_get_common_profile_value('Azure mail', 'Token endpoint');
        -- Check existing token
    begin
        begin
            select
                tok,
                token_created
            into
                v_tok,
                v_exp
            from
                (
                    select
                        tok,
                        token_created
                    from
                        gom_user_tok
                    where
                        upper(user_login_id) = v_user
                )
            where
                    ( cast(current_timestamp as date) - cast(token_created as date) ) * 1440 < 30
                and 1 = 2 -- 17-12-2022 PSP: Currently tokens refresh is forced at all times
                ; -- Refresh if token is > 30 mins old
            log_info('GET_AZURE_MAIL_TOKEN', 'INFO: CREATE_AZURE_MAIL_TOKEN: Using existing token for '
                                             || v_user
                                             || '. Expiry: '
                                             || v_exp);
        exception
            when no_data_found then
                log_info('GET_AZURE_MAIL_TOKEN', 'INFO: CREATE_AZURE_MAIL_TOKENL: Getting token for ' || v_user);
                    -- Get new token
                apex_web_service.g_request_headers.delete();
                apex_web_service.g_request_headers(1).name := 'Content-Type';
                apex_web_service.g_request_headers(1).value := 'application/x-www-form-urlencoded';
                    --------------------------------
                    -- GET NEW TOKEN SECTION
                    --------------------------------
                log_info('GET_AZURE_MAIL_TOKEN', 'INFO: AZURE MAIL calling token API for '
                                                 || v_user
                                                 || ', v_client: '
                                                 || v_client
                                                 || ', v_secret: '
                                                 || v_secret);

                v_response := apex_web_service.make_rest_request(
                    p_url              => v_token_endpoint,                     
                            -- Get a token for the specified client valid for calls to the graph.microsoft.com service
                    p_body             => 'client_id='
                              || v_client
                              || '&'
                              || 'scope=https%3A%2F%2Fgraph.microsoft.com%2F.default'
                              || '&'
                              || 'client_secret='
                              || apex_util.url_encode(v_secret)
                              || '&'
                              || 'grant_type=client_credentials',
                    p_transfer_timeout => v_maxresponsetime,
                    p_http_method      => 'POST'
                );

                log_info('GET_AZURE_MAIL_TOKEN',
                         'INFO: AZURE MAIL: Code: '
                         || apex_web_service.g_status_code
                         || '. Endpoint: '
                         || v_token_endpoint
                         || '. Token Response: '
                         || substr(v_response, 1, 3500)
                         || '. '
                         || sqlerrm
                         || '. '
                         || utl_http.get_detailed_sqlerrm);

                begin
                    select
                        jt.tok
                    into v_tok
                    from
                        (
                            json_table ( v_response format json, '$'
                                columns (
                                    tok varchar2 ( 4000 ) path '$."access_token"' default '' on error
                                )
                            )
                        as jt );

                exception
                    when no_data_found then
                        null;
                end;

                if v_tok is null then
                    log_error('GET_AZURE_MAIL_TOKEN',
                              'ERROR: AZURE MAIL: Token is empty for '
                              || v_user
                              || '. Response: '
                              || substr(v_response, 1, 3500)
                              || '. '
                              || sqlerrm
                              || '. '
                              || utl_http.get_detailed_sqlerrm);
                else
                    delete from gom_user_tok
                    where
                        upper(v_user) = upper(user_login_id);

                    log_info('GET_AZURE_MAIL_TOKEN', 'INFO: AZURE MAIL: Cleared obsolete token for ' || v_user);
                    insert into gom_user_tok (
                        tok,
                        user_login_id,
                        token_created
                    ) values ( v_tok,
                               upper(v_user),
                               current_timestamp );

                    log_info('GET_AZURE_MAIL_TOKEN', 'INFO: AZURE MAIL: Generated new token for ' || v_user);
                end if;

        end;

        return v_tok;
    end;
---------------------------------------------------
    procedure send_correspondence_via_azure (
        p_instance_id number
    ) is
---------------------------------------------------
        l_environment    varchar2(1000) := gom_get_common_profile_value('Environment', 'Unique name');
        l_body_html      clob;
        l_subject        varchar2(4000);
        l_master_id      number := gom_get_instance_master_id(p_instance_id);
        l_master_title   varchar2(255);
        v_response       clob;
        l_body           clob;
        l_cnt            number := 0;
        l_cnt_invalid    number := 0;
        l_ref_prefix     varchar2(100) := ' ['
                                      || gom_get_common_profile_value('Azure mail', 'Mail subject reference prefix')
                                      || ' REF: ';
        l_error          varchar2(500);
        l_binarydoc      blob;
        l_directionlabel varchar2(10) := 'Outbound';
        l_attachement    clob;
        l_message        clob;
        l_mime_type      varchar2(200);
        v_documents      clob;
        cursor correspondence is
        select
            notif_id,
            recipient
        from
            gom_notifications
        where
            sent_timestamp is null
            and master_id = l_master_id
            and recipient is not null;

    begin  
		-- Get mail content (use provided mailBody if available, otherwise use the mailbody in the correspondence record)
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
        v_documents := nvl(
            get_attachments_json(l_master_id),
            '[ ]'
        );
        for rcpt in correspondence loop
            l_error := 'Looping through recipients..';
            if gom_valid_email(rcpt.recipient) = 0 then
                l_cnt_invalid := l_cnt_invalid + 1;
            else
                begin
                    select
                        json_object(
                            'message' value
                                json_object(
                                    'subject' value l_master_title
                                                    || l_ref_prefix
                                                    || l_master_id
                                                    || '-'
                                                    || l_environment
                                                    || ']',
                                            'body' value
                                        json_object(
                                            'contentType' value 'HTML',
                                            'content' value l_body_html
                                        returning clob),
                                            'toRecipients' value json_arrayagg(
                                        json_object(
                                            'emailAddress' value
                                                json_object(
                                                    'address' value rcpt.recipient
                                                returning clob)
                                        returning clob)
                                    returning clob),
                                            'attachments' value v_documents
                                format json returning clob)
                        returning clob)
                    into l_message
                    from
                        dual;

                exception
                    when others then
                        gom_update_task_notes(
                            p_instance_id  => p_instance_id,
                            p_flag         => 1,
                            p_notes        => 'An unexpected error occurred when creating the outbound mail. ' || sqlerrm,
                            p_pending_jobs => null
                        );

                        return;
                end;
				-- Call send mail 
                send_azure_mail(p_message => l_message);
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

        -- HLP-8997 - only complete if mail is successfully sent
        if l_cnt_invalid = 0 then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 0,
                p_notes        => 'Correspondence submitted successfully to '
                           || l_cnt
                           || ' recipients. (Failed: '
                           || l_cnt_invalid
                           || ')',
                p_pending_jobs => null
            );

            gom_complete_wf_step_bot(p_instance_id);
        else
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'Correspondence submitted to '
                           || l_cnt
                           || ' recipients. (Failed: '
                           || l_cnt_invalid
                           || ')',
                p_pending_jobs => null
            );
        end if;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'An unexpected error occurred when trying to send the correspondence ('
                           || l_error
                           || ') '
                           || sqlerrm,
                p_pending_jobs => null
            );
    end;
---------------------------------------------------
    procedure send_ack_via_azure (
        p_instance_id number
    ) is
---------------------------------------------------
        l_environment     varchar2(1000) := gom_get_common_profile_value('Environment', 'Unique name');
        l_template_text   varchar2(32000) := gom_get_common_profile_value('Mail acknowledgment', 'Acknowledgement template');
        l_acksuppresslist varchar2(4000) := nvl(
            gom_get_common_profile_value('Mail acknowledgment', 'Suppress keyword list'),
            'NOREPLY'
        );
        l_subject         varchar2(4000);
        l_master_id       number := gom_get_instance_master_id(p_instance_id);
        l_revision        number := gom_current_prec_revision(l_master_id);
        l_master_title    varchar2(255);
        v_response        clob;
        l_cnt             number := 0;
        l_cnt_invalid     number := 0;
        l_ref_prefix      varchar2(100) := ' ['
                                      || gom_get_common_profile_value('Azure mail', 'Mail subject reference prefix')
                                      || ' REF: ';
        l_error           varchar2(500);
        l_message         clob;
        l_mailbox         varchar2(255);
        cursor correspondence is
        select
            notif_id,
            recipient
        from
            gom_notifications
        where
            sent_timestamp is null
            and master_id = l_master_id
            and recipient is not null
            and not exists (
                select
                    1
                from
                    dual
                where
                    0 < (
                        select
                            sum(instr(
                                upper(recipient),
                                regexp_substr(
                                                              upper(l_acksuppresslist),
                                                              '[^,]+',
                                                              1,
                                                              level
                                                          )
                            ))
                        from
                            dual
                        connect by
                            regexp_substr(
                                upper(l_acksuppresslist),
                                '[^,]+',
                                1,
                                level
                            ) is not null
                    )
            );

    begin
        if l_revision = 1 then
            -- Get mail title
            select
                master_title
            into l_master_title
            from
                gom_process_master
            where
                    master_id = l_master_id
                and current_revision = 1;

            begin
                select
                    received_from_email
                into l_mailbox
                from
                    gom_process_master
                where
                        master_id = l_master_id
                    and current_revision = 1;

            exception
                when no_data_found then
                    gom_update_task_notes(
                        p_instance_id  => p_instance_id,
                        p_flag         => 1,
                        p_notes        => 'No email box present in keywords',
                        p_pending_jobs => null
                    );
                when others then
                    gom_update_task_notes(
                        p_instance_id  => p_instance_id,
                        p_flag         => 1,
                        p_notes        => 'An unexpected error occurred when calling original incoming Email box'
                                   || dbms_utility.format_error_backtrace
                                   || sqlerrm,
                        p_pending_jobs => null
                    );
            end;

            l_error := 'Getting mail content..';
            for rcpt in correspondence loop
                l_error := 'Looping through recipients..';
                if gom_valid_email(rcpt.recipient) = 0 then
                    l_cnt_invalid := l_cnt_invalid + 1;
                else
                    begin
                        select
                            json_object(
                                'message' value
                                    json_object(
                                        'subject' value l_master_title
                                                        || l_ref_prefix
                                                        || l_master_id
                                                        || '-'
                                                        || l_environment
                                                        || ']',
                                                'body' value
                                            json_object(
                                                'contentType' value 'HTML',
                                                        'content' value to_char(replace(l_template_text, ':1', l_master_id))
                                            returning clob),
                                                'toRecipients' value json_arrayagg(
                                            json_object(
                                                'emailAddress' value
                                                    json_object(
                                                        'address' value rcpt.recipient
                                                    returning clob)
                                            returning clob)
                                        returning clob)
                                    )
                            returning clob)
                        into l_message
                        from
                            dual;

                    exception
                        when others then
                            gom_update_task_notes(
                                p_instance_id  => p_instance_id,
                                p_flag         => 1,
                                p_notes        => 'An unexpected error occurred when creating mail acknowledgment',
                                p_pending_jobs => null
                            );
                    end;
                    -- Call send mail 

                    send_azure_mail(
                        p_message     => l_message,
                        p_org_mailbox => l_mailbox
                    );
                end if;

            end loop;

            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'Acknowledgment sent successfully',
                p_pending_jobs => null
            );

            gom_complete_wf_step_bot(p_instance_id);
        else
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'Acknowledgment skipped (this is not the initial version of the correspondence)',
                p_pending_jobs => null
            );

            gom_complete_wf_step_bot(p_instance_id);
        end if;
    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'An unexpected error occurred when trying to send mail acknowledgment',
                p_pending_jobs => null
            );
    end;
---------------------------------------------------
---------------------------------------------------
    procedure get_azure_mail is 
---------------------------------------------------
        /*
        8-feb-2024 PSP. 

        General Note: This procedure supports multi-tenant environments. It is called from a scheduler job (outside the context of APEX)
        The scheduler iterates through all tenants, and the procedure ensures that the appropriate mappings are retrieved. This assumes that the 
        wrapper scheduler sets the HALO context - this is not done in the package.

        Security note: It is important to keep mailbox secret / client ID configurations inside each tenant to avoid that tenants can 
        manually add other customers mailboxes and get access to the content.
        Each tenant must also update the "Mailbox target record mapping" codelist.
        */
        v_response            clob;
        v_attachments         clob;
        v_attachment_req      utl_http.req;
        v_attachment_resp     utl_http.resp;
        v_att_resp            raw(32767);
        v_master_id           number;
        cursor v_sendermails is
        select distinct
            mail
        from
            (
                select distinct
                    mail
                from
                    (
                        select
                            regexp_substr(wf_correspondence_email, '[^;]+', 1, level) mail
                        from
                            gom_wf
                        where
                                wf_enabled = 1
                            and wf_correspondence_email is not null
                        connect by
                            regexp_substr(wf_correspondence_email, '[^;]+', 1, level) is not null
                        union
                        select
                            regexp_substr(
                                gom_get_common_profile_value('Azure mail', 'Mailbox (receive)'),
                                '[^;]+',
                                1,
                                level
                            ) mail
                        from
                            dual
                        connect by
                            regexp_substr(
                                gom_get_common_profile_value('Azure mail', 'Mailbox (receive)'),
                                '[^;]+',
                                1,
                                level
                            ) is not null
                    )
                where
                    mail is not null
            );

        v_graph_endpoint      varchar2(1000) := gom_get_common_profile_value('Azure mail', 'Graph endpoint');
        v_move_folder         varchar2(1000) := gom_get_common_profile_value('Azure mail', 'Mailbox (move)');
        v_url                 varchar2(4000);
        v_url_atts            varchar2(4000);
        v_url_att             varchar2(4000);
        v_url_move            varchar2(4000);
        v_move_json           varchar2(4000);
        v_getmessagesendpoint varchar2(1000);
        v_tok                 varchar2(4000);
        l_walletpath          varchar2(1000);
    begin
    -- Empty all configured mailboxes
        for box in v_sendermails loop
            v_getmessagesendpoint := '/v1.0/users/'
                                     || box.mail
                                     || '/mailFolders/inbox/messages';
            v_tok := get_azure_mail_token();
            --------------------------------
            -- MAIL API CALLS
            --------------------------------
            apex_web_service.g_request_headers.delete();
            apex_web_service.g_request_headers(1).name := 'Authorization';
            apex_web_service.g_request_headers(1).value := 'Bearer ' || v_tok;
            apex_web_service.g_request_headers(2).name := 'Content-type';
            apex_web_service.g_request_headers(2).value := 'application/json';
            v_url := v_graph_endpoint || v_getmessagesendpoint;
            log_info('GET_AZURE_MAIL', 'INFO: GET_AZURE_MAIL calling API with v_url: ' || v_url);
            v_response := apex_web_service.make_rest_request(
                p_url         => v_url,
                p_body        => null,
                p_http_method => 'GET'
            );

            if apex_web_service.g_status_code not in ( 200, 202 ) then
                log_error('GET_AZURE_MAIL',
                          'ERROR: AZURE MAIL - Rest response ('
                          || v_url
                          || '): Code '
                          || apex_web_service.g_status_code
                          || '. Response body: '
                          || substr(v_response, 1, 2000));
            else
                -- All good - process response
                begin
                    for mailrec in (
                        select
                            *
                        from
                            json_table ( v_response, '$.value[*]'
                                columns (
                                    id varchar2 path '$.id',
                                    subject varchar2 path '$.subject',
                                    sender varchar2 path '$.sender'
                                )
                            )
                        where
                            rownum < 10
                    ) loop
                        -- Reset headers again, as other calls may have overlapped with this one
                        apex_web_service.g_request_headers.delete();
                        apex_web_service.g_request_headers(1).name := 'Authorization';
                        apex_web_service.g_request_headers(1).value := 'Bearer ' || v_tok; -- We have a 30 min buffer so no need to get a new/refreshed token
                        apex_web_service.g_request_headers(2).name := 'Content-type';
                        apex_web_service.g_request_headers(2).value := 'application/json';
                        v_url := v_graph_endpoint
                                 || v_getmessagesendpoint
                                 || '/'
                                 || mailrec.id; -- Get specific message
                        v_response := apex_web_service.make_rest_request(
                            p_url         => v_url,
                            p_body        => null,
                            p_http_method => 'GET'
                        );

                        if apex_web_service.g_status_code not in ( 200, 202 ) then
                            log_error('GET_AZURE_MAIL',
                                      'ERROR: AZURE MAIL - Rest response ('
                                      || v_url
                                      || '): Code '
                                      || apex_web_service.g_status_code
                                      || '. Response body: '
                                      || substr(v_response, 1, 2000));
                        else
                            v_url_atts := v_graph_endpoint
                                          || v_getmessagesendpoint
                                          || '/'
                                          || mailrec.id
                                          || '/attachments'; -- Get specific message  attachments      
--                        v_attachments:= 
--                                apex_web_service.make_rest_request (   
--                                p_url                  => v_url_atts, 
--                                p_body                 => null,                 
--                                p_http_method          => 'GET' );                         
--                        LOG_INFO ('GET_AZURE_MAIL','INFO: AZURE MAIL - Processing ' || box.mail || ' Message: ' || dbms_lob.substr(v_response, 200) || ' ---- ' || dbms_lob.substr(v_attachments,3000));
--                        SELECT 
--                                                    id into  
--                                                FROM 
--                                                    JSON_TABLE(
--                                                    v_attachments, 
--                                                    '$.value[*]' COLUMNS (
--                                                        id VARCHAR2 PATH '$.id'))
--                        -- Process individual message
--                            BEGIN
--                                    LOG_INFO ('GET_AZURE_MAIL','INFO: AZURE MAIL - In begin 356 line ');
--                                    FOR attRec in (SELECT 
--                                                    * 
--                                                FROM 
--                                                    JSON_TABLE(
--                                                    v_attachments, 
--                                                    '$.value[*]' COLUMNS (
--                                                        id VARCHAR2 PATH '$.id',
--                                                        name VARCHAR2 PATH '$.name'
--                                                        )
--                                                )) LOOP
--                                
--                                    v_tok := GET_AZURE_MAIL_TOKEN();
--                                    LOG_INFO ('GET_AZURE_MAIL','INFO: AZURE MAIL - 368 line got token :' || v_tok);
----                                    apex_web_service.g_request_headers.delete();
----                                    apex_web_service.g_request_headers(1).name := 'Authorization'; 
----                                    apex_web_service.g_request_headers(1).value := 'Bearer ' || v_tok;
--                                    
--                                    v_url_att := v_graph_endpoint || v_getMessagesEndpoint || '/' || mailRec.id||'/attachments/' || attRec.id || '/$value'; -- Get specific message  attachments      
--                                    
--                                    LOG_INFO ('GET_AZURE_MAIL','INFO: AZURE MAIL - v_url_att ' || v_url_att);
--                                    
--                                      -- Set Oracle wallet 
--                                    l_walletPath := gom_get_common_profile_value('Oracle Wallet', 'Path'); 
--                                    if l_walletPath is not null then 
--                                        Utl_Http.Set_Wallet(l_walletPath); 
--                                    else 
--                                       LOG_ERROR ('GET_AZURE_MAIL','ERROR: AZURE MAIL: Oracle Wallet - Path not configured in Common application parameters. Webservice call may fail if using HTTPs.'); 
--                                    end if; 
--
--                                    v_attachment_req:= utl_http.begin_request(v_url_att, 'GET', 'HTTP/1.1');
--                                    utl_http.set_header (v_attachment_req,'Authorization','Bearer ' || v_tok);
--                                    v_attachment_resp := utl_http.get_response(v_attachment_req); 
--                                    UTL_HTTP.READ_RAW(v_attachment_resp, v_att_resp);
--                                    utl_http.end_response(v_attachment_resp); 
--                                    UTL_HTTP.end_request(v_attachment_req);
----                                        apex_web_service.make_rest_request (   
----                                        p_url                  => v_url_att, 
----                                        p_body                 => null,                 
----                                        p_http_method          => 'GET' );
----                                    IF apex_web_service.g_status_code not in (200, 202) then 
----                                    LOG_ERROR ('GET_AZURE_MAIL','ERROR: AZURE MAIL - Code ' || apex_web_service.g_status_code || '. Response body: ' || substr(v_attachment, 1, 2000));
----                                    END IF;
--                                    LOG_INFO ('GET_AZURE_MAIL','INFO: AZURE MAIL - Processing ' || box.mail || ' Message: ' || dbms_lob.substr(v_response, 200) || ' ---- ' || dbms_lob.substr(v_att_resp,1000));
                            v_master_id := null;
                            log_info('GET_AZURE_MAIL',
                                     'INFO: GET_AZURE_MAIL calling GOM_PROCESS_AZURE_MAIL_INBOX with v_response: '
                                     || dbms_lob.substr(v_response, 200)
                                     || ', P_MESSAGE_ID: '
                                     || mailrec.id
                                     || ', p_master_id: '
                                     || v_master_id
                                     || ', p_mailbox: '
                                     || box.mail);

                            gom_process_azure_mail_inbox(
                                p_message    => v_response,
                                p_message_id => mailrec.id,
                                p_master_id  => v_master_id,
                                p_mailbox    => box.mail
                            );

                            log_info('GET_AZURE_MAIL', 'INFO: GET_AZURE_MAIL calling GOM_PROCESS_AZURE_MAIL_INBOX  - successful return'
                            );
                            if v_master_id is null then
                                log_error('GET_AZURE_MAIL',
                                          'ERROR: AZURE MAIL - Failed to process '
                                          || box.mail
                                          || ' Message: '
                                          || dbms_lob.substr(v_att_resp, 3000));

                                continue;
                            end if;

                            log_info('GET_AZURE_MAIL',
                                     'INFO: AZURE MAIL - Done processing '
                                     || box.mail
                                     || ' New ID: '
                                     || v_master_id
                                     || '. Message: '
                                     || dbms_lob.substr(v_response, 200));
                        -- Move messages to processed folder
                        -- Reset headers again, as other calls may have overlapped with this one
                            apex_web_service.g_request_headers.delete();
                            apex_web_service.g_request_headers(1).name := 'Authorization';
                            apex_web_service.g_request_headers(1).value := 'Bearer ' || v_tok; -- We have a 30 min buffer so no need to get a new/refreshed token
                            apex_web_service.g_request_headers(2).name := 'Content-type';
                            apex_web_service.g_request_headers(2).value := 'application/json';
                            log_info('GET_AZURE_MAIL',
                                     'INFO: AZURE MAIL Move / delete mail - '
                                     || box.mail
                                     || ' Message: '
                                     || dbms_lob.substr(v_response, 200));

                            if v_move_folder is not null then
                                v_url_move := v_graph_endpoint
                                              || v_getmessagesendpoint
                                              || '/'
                                              || mailrec.id
                                              || '/move'; -- Get specific message
                                select
                                    json_object(
                                        'destinationId' value v_move_folder
                                    )
                                into v_move_json
                                from
                                    dual;

                                begin
                                    v_response := apex_web_service.make_rest_request(
                                        p_url         => v_url_move,
                                        p_body        => v_move_json,
                                        p_http_method => 'POST'
                                    );

                                    if apex_web_service.g_status_code not in ( 200, 201, 202 ) then
                                        log_error('GET_AZURE_MAIL',
                                                  'ERROR : AZURE MAIL - Rest response : Code '
                                                  || apex_web_service.g_status_code
                                                  || '. Response body: '
                                                  || substr(v_response, 1, 2000));

                                    end if;

                                exception
                                    when others then
                                        log_error('GET_AZURE_MAIL',
                                                  'ERROR: AZURE MAIL - Rest response for Move message: '
                                                  || substr(v_response, 1, 2000));
                                end;

                            else
                                begin
                                    v_response := apex_web_service.make_rest_request(
                                        p_url         => v_url,
                                        p_body        => null,
                                        p_http_method => 'DELETE'
                                    );

                                exception
                                    when others then
                                        log_info('GET_AZURE_MAIL',
                                                 'AZURE MAIL - Rest response for delete('
                                                 || v_url
                                                 || '): Code '
                                                 || substr(v_response, 1, 2000));
                                end;
                            end if;

                        end if;

                    end loop;

                end;
            end if;

        end loop; -- End mailbox loop    
    exception
        when others then
            log_error('GET_AZURE_MAIL',
                      'ERROR: AZURE MAIL: Unexpected error processing mailbox ('
                      || v_getmessagesendpoint
                      || '). '
                      || dbms_utility.format_error_backtrace()
                      || '. '
                      || substr(v_response, 1, 4000)
                      || ' ------- '
                      || dbms_utility.format_error_backtrace);
    end;
---------------------------------------------------
    procedure send_azure_mail (
        p_message     clob,
        p_org_mailbox in varchar2 default null
    ) is 
---------------------------------------------------
        v_tok              varchar2(4000);
        v_response         clob;
        v_sendermail       varchar2(1000) := gom_get_common_profile_value('Azure mail', 'Mailbox (send)');
        v_graph_endpoint   varchar2(1000) := gom_get_common_profile_value('Azure mail', 'Graph endpoint');
        v_maxresponsetime  number := 20; -- Secs to wait for response
        v_url              varchar2(4000);
        v_sendmailendpoint varchar2(1000) := '/v1.0/users/'
                                             || v_sendermail
                                             || '/sendMail';
        /*
                    Sample mail message format (p_message):
                    {
                        "message": {
                          "subject": "Hello World from Microsoft Graph API",
                          "body": {
                            "contentType": "HTML",
                            "content": "This Mail is sent via Microsoft <br>
                            GRAPH <br>
                            API<br>
                            "
                          },
                          "toRecipients": [
                            {
                              "emailAddress": {
                                "address": "psp@insife.com"
                              }
                            }
                          ]
                        },
                        "saveToSentItems": "false"
                    }
        */
    begin

            --------------------------------
            -- MAIL API CALLS
            --------------------------------
        v_tok := get_azure_mail_token();
        apex_web_service.g_request_headers.delete();
        apex_web_service.g_request_headers(1).name := 'Authorization';
        apex_web_service.g_request_headers(1).value := 'Bearer ' || v_tok;
        apex_web_service.g_request_headers(2).name := 'Content-type';
        apex_web_service.g_request_headers(2).value := 'application/json';
        v_url := v_graph_endpoint || v_sendmailendpoint;
        begin
            log_info('SEND_AZURE_MAIL', 'INFO: SEND_AZURE_MAIL calling API with v_url: ' || v_url);
            v_response := apex_web_service.make_rest_request(
                p_url         => v_url,
                p_body        => p_message,
                p_http_method => 'POST'
            );

        exception
            when others then
                log_error('SEND_AZURE_MAIL',
                          'ERROR: AZURE MAIL: Code: '
                          || apex_web_service.g_status_code
                          || '. v_response: '
                          || substr(v_response, 1, 3500)
                          || '. '
                          || sqlerrm
                          || '. '
                          || utl_http.get_detailed_sqlerrm);
        end;

        log_error('SEND_AZURE_MAIL', 'ERROR: AZURE MAIL: v_response ' || v_response);
        if apex_web_service.g_status_code not in ( 200, 202 )
           or v_response is not null then
            log_error('SEND_AZURE_MAIL', 'ERROR: AZURE MAIL: g_status_code '
                                         || apex_web_service.g_status_code
                                         || ' v_response '
                                         || v_response);
                -- Raise errors - mail sending errors should never be silently hidden or logged!

                -- raise_application_error(-20000, 'Unable to send email');
            raise_application_error(-20000,
                                    'Unable to send email ('
                                    || dbms_lob.substr(v_response, 200)
                                    || ')');

        end if;

    end;

    function get_attachments_json (
        p_master_id in number
    ) return clob is
        v_result clob;
    begin
        select --l_attachement,label,mime_type 
            json_arrayagg(
                json_object(
                    '@odata.type' value '#microsoft.graph.fileAttachment',
                    'name' value label,
                    'contentType' value mime_type,
                    'contentBytes' value l_attachement
                returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    apex_web_service.blob2clobbase64(gom_download_url_object_blob(gom_s3_presigned_url(gpm.key, 1))) l_attachement,
                    substr(gpm.key,
                           instr(gpm.key, '/', 1, 4) + 1,
                           length(gpm.key))                                                                          label,
                    lv.lv_charval3                                                                                   mime_type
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
                                                                                       || get_unique_key(p_master_id) || '/')) )
                                columns
                                    "Key" varchar2(4000) path 'Key'
                            ) xt
                        where
                            ( master_id = p_master_id )
                            and nvl(master_deactivated, 0) = 0
                            and current_revision = 1
                    )      gpm,
                    gom_lv lv
                where
                    lv.lv_charval1 = substr(gpm.key,
                                            (instr(gpm.key, '.', -1)),
                                            length(gpm.key))
            );

        return v_result;
    exception
        when no_data_found then
		-- This will happen a lot as attachments are not mandatory.
            return null;
        when others then
		-- Log Error
            log_error('GET_ATTACHMENTS_JSON', 'ERROR: GET_ATTACHMENTS_JSON: Unexpected error ' || sqlerrm);
		-- Make the caller aware
            raise;
    end get_attachments_json;

end;
/

