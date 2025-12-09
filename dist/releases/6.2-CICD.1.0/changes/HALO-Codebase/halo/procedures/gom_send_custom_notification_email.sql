-- liquibase formatted sql
-- changeset HALO:1764246522058 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_send_custom_notification_email.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_send_custom_notification_email.sql:null:b5b75f28fd6bbc1f09ed34961f5fa229f41452ab:create

create or replace procedure halo.gom_send_custom_notification_email (
    p_recipient       in varchar2,
    p_instance_id     in number,
    p_master_id       in number,
    p_usertype        in number, -- 1 normal, 2 distribution groups, 3 light users 
    p_message         in varchar2,
    p_type            in number,
    p_subject         in varchar2,
    p_user_login_id   in varchar2 default null,
    p_attachment      in blob default null,
    p_attachment_name in varchar default null
) is 
------------------------------------------------ 
-- Purpose:           This procedure generates and sends notification emails.
-- Input/Output:      p_recipient: email adress of the recipient (notification contact) 
--                    p_instance_id: task instance ID of the record which is the subject of the notification 
--                    p_master_id: ID of the record for which a notification is sent 
--                    p_usertype: Type of user. This determines the logic (i.e. distribution group users (2) have a special logic) 
--                    p_message: custom message to include in notification 
--                    p_type: Type of notification (not currently used) 
--                    p_subject: Mail subject 
--                    p_user_login_id: user_login_id of the user (gom_users)
-- Changes:           1.0, 2020-01-15  [HALO Patch 2.1.1 / CSSERVICE-21896] 
-- Changes:           2.0, 2020-03-07  [HALO Patch 2.2 / ] Added support for burn links to light users 
--                    3.0, 2020-08-30 PSP: Updated to create links to page 1 instead of 29 (HALO 2.3)  
--                    4.0, 2020-11-09 PSP: Updated to include common properties in subject line (HALO 2.3.1)
--                    5.0, 2020-12-19 PSP: Updated to support enforced TLS for all notification types (HALO 2.3.2). Burnlink target page selection added
--                    6.0, 2021-05-12 PSP: Updated to handle substitution parameters (defined in the code list 46, Document template parameters (Email template = 1)). HALO 3.0
--                    7.0, 2021-09-21 PSP, Added support for the placeholder {LINK_PARENT_RECORD}, JIRA HAL-78
--                    7.1, 2022-02-01 PSP: Added deletion of headers before apex webservice call
--                    7.2, 2022-08-09 PSP: Added API Key configuration switch (security hardening)  
--                    8.0, 2023-10-20  JD: Updated wording "disable automatic emails" / removed link to user admin page
--                    9.0  2024-12-05 belcics: https://insife.atlassian.net/browse/HLP-11266 --> added regexp_replace for message to replace " in html body with \" 
--                         2025-01-14  AS: Updated the procedure with --> l_message := replace(l_message, '"', ''''); to handle JSON Parsing corruption issue due to ".  
--                         2025-01-20  AS: Updated the line 218 with --> '", "subject": "' || regexp_replace(l_subject, '"', '''')|| to handle double quotes in subject line.   
--                   10.0, 2025-07-02  JD: HLP-13583 - add P101_LOGIN_ENTITY_ID parameter to HALO email link    
------------------------------------------------ 
    l_body                      clob;
    l_body_html                 clob;
    l_master_title              varchar2(255);
    l_parent_master_id          number;
    l_parent_master_instance_id number;
    l_mail_id                   number;
    l_expire_burnlink           number;
    l_secure                    varchar2(10);
    l_tlsmailapi                varchar2(100) := gom_get_common_profile_value('Secure mail', 'API endpoint');
    l_tlsmailapikey             varchar2(100) := gom_decrypt(gom_get_common_profile_value('Secure mail', 'API Key'));
    l_sender                    varchar2(1000) := gom_get_common_profile_value('Core config', 'Sender email address');
    l_burnlinkpage              varchar2(1000) := gom_get_common_profile_value('Burn links', 'Target page');
    v_response                  clob;
    l_link                      varchar2(1000);
    l_parent_link               varchar2(1000);
    l_link_latest_incoming      varchar2(1000);   -- HLO-9689
    l_latest_master_id          number := null;
    l_latest_master_instance_id number;
    l_subst_value               varchar2(4000);
    l_message                   varchar2(4000) := p_message;
    l_subject                   varchar2(4000) := p_subject;
    l_master_id                 number := gom_get_instance_master_id(p_instance_id);
    l_subject_has_subst         number;
    l_message_has_subst         number;
    l_entity_id                 number := sys_context('halo_ctx', 'HALO_ENTITY_ID');
    -- Mail template placeholders
    cursor mail_placeholders is
    select
        lv_charval1 pl_name,
        lv_charval2 pl_query
    from
        gom_lv
    where
            lv_refid = 46
        and lv_numval1 = 1
        and instr(
            lower(lv_charval2),
            'select'
        ) = 1 -- Make sure it is actually a select statement
        and instr(lv_charval2, ';') < 1 -- Make sure we do not have any special characters
        and instr(
            lower(lv_charval2),
            'decrypt'
        ) < 1 -- Make sure the descryption function is not called
        and lv_charval1 not in ( '{STANDARDLINK}', '{LINK_PARENT_RECORD}', '{LINK_LAST_NOTIF_RECORD}' );  -- This is reserved for application links link
begin
    if p_recipient is not null then
        apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
        begin
            l_expire_burnlink := to_number ( gom_get_common_profile_value('Burn links', 'Expire (days)') );
            if l_burnlinkpage is null then
                l_burnlinkpage := 141;
            end if; -- Default burn link page

            if l_expire_burnlink is null then
                l_expire_burnlink := 1;
            end if; -- Default                                                                  
        exception
            when others then
                l_expire_burnlink := 1; -- Default (catch if a non-valid value is configured in system configurations) 
        end;

        begin
            select
                master_title
            into l_master_title
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = p_master_id;

        exception
            when others then
                l_master_title := 'We could not find the title for the record ' || p_master_id;
        end; 

      /*  
        begin 
          select GOM_WF_LATEST_TASK_INST_ID(master_id) into l_parent_master_instance_id 
          from gom_process_master where current_revision = 1 and master_id = GOM_GET_PARENT_RECORD_ID(p_master_id); 
          exception when others then 
          l_parent_master_instance_id := null; 
        end; 
        */

        begin
            select
                gom_get_parent_record_id(p_master_id)
            into l_parent_master_id
            from
                dual;

        exception
            when others then
                l_parent_master_id := null;
        end;

        if l_parent_master_id is not null then
            begin
                select
                    gom_wf_latest_task_inst_id(l_parent_master_id)
                into l_parent_master_instance_id
                from
                    dual;

            exception
                when others then
                    l_parent_master_instance_id := null;
            end;
        else
            l_parent_master_instance_id := null;
        end if;

        begin
            select
                master_id
            into l_latest_master_id
            from
                (
                    select
                        master_id
                    from
                             gom_process_master gm
                        join gom_wf on gom_wf.wf_id = gm.master_wf_id
                                       and gom_wf.wf_type = 2 /* Correspondance */
                        join gom_wf_task_notifications gn on gn.wf_id = gm.master_wf_id
                                                             and gn.wf_id = gm.master_wf_id
                    where
                            gm.master_parent_id = l_parent_master_id
                        and gm.current_revision = 1
                        and nvl(master_deactivated, 0) = 0
                    order by
                        master_id desc
                )
            where
                rownum = 1;

            if l_latest_master_id is not null then
                select
                    gom_wf_latest_task_inst_id(l_latest_master_id)
                into l_latest_master_instance_id
                from
                    dual;

            end if;

        exception
            when others then
                null;
        end;

        -- Check if mail must only be sent via TLS
        begin
            select
                decode(enforce_tls, 1, 'True', 'False')
            into l_secure
            from
                gom_users
            where
                user_login_id = p_user_login_id;

        exception
            when others then
                l_secure := 'False'; -- Unexpected - default to secure mail
        end;
        -- Handle line break
--      cust-93, cust-772, hlp-9542  replace CH(10) with break
        l_message := replace(l_message,
                             chr(12),
                             '<br />');
        l_message := replace(l_message,
                             chr(13)
                             || chr(10),
                             '<br />');

        l_message := replace(l_message,
                             chr(13),
                             '<br />');
        l_message := replace(l_message,
                             chr(10),
                             '<br />');

        -- Replace double quotes with single quotes to prevent JSON corruption
        l_message := replace(l_message, '"', '''');

        -- Handle substitutation parameters in message (code list 46, Document template parameters)
        select
            instr(l_subject, '{')
        into l_subject_has_subst
        from
            dual;

        select
            instr(l_message, '{')
        into l_message_has_subst
        from
            dual;

        if
            ( l_subject_has_subst > 0
            or l_message_has_subst > 0 )
            and l_master_id is not null
        then
            -- Message contains parameters
            for parm in mail_placeholders loop
                -- only process placeholder if it is used! 
                if instr(l_message, '{'
                                    || parm.pl_name
                                    || '}') > 0
                or instr(l_subject, '{'
                                    || parm.pl_name
                                    || '}') > 0 then
                    -- Get value 
                    begin
                        execute immediate parm.pl_query
                        into l_subst_value
                            using l_master_id;
                        -- Replace
                        l_message := replace(l_message, '{'
                                                        || parm.pl_name
                                                        || '}', l_subst_value);

                        l_subject := replace(l_subject, '{'
                                                        || parm.pl_name
                                                        || '}', l_subst_value);

                    exception
                        when others then
                            gom_write_log('ERROR: GOM_SEND_CUSTOM_NOTIFICATION_EMAIL - unable to process placeholder '
                                          || parm.pl_name
                                          || ' for record ' || l_master_id);
                    end;

                end if;
            end loop;
        end if; -- End substitution of mail parameters
        if p_usertype = 1 then -- Normal HALO users with the ability to log into the system 
            l_link := apex_mail.get_instance_url
                      || 'f?p='
                      || gom_get_common_profile_value('Core config', 'Application Id')
                      || ':101:::::P101_LOGIN_ENTITY_ID,P101_WF_TASK_INSTANCE_ID:'
                      || l_entity_id
                      || ','
                      || p_instance_id
                      || ':';

            l_link := '<a href='
                      || l_link
                      || '>Open record in HALO</a>';
            l_message := replace(l_message, '{STANDARDLINK}', l_link);
            if l_parent_master_instance_id is not null then
                l_parent_link := apex_mail.get_instance_url
                                 || 'f?p='
                                 || gom_get_common_profile_value('Core config', 'Application Id')
                                 || ':101:::::P101_LOGIN_ENTITY_ID,P101_WF_TASK_INSTANCE_ID:'
                                 || l_entity_id
                                 || ','
                                 || l_parent_master_instance_id
                                 || ':';

                l_parent_link := '<a href='
                                 || l_parent_link
                                 || '>Open parent record in HALO</a>';
                l_message := replace(l_message, '{LINK_PARENT_RECORD}', l_parent_link);
            end if;

            if l_latest_master_id is not null then
                l_link_latest_incoming := apex_mail.get_instance_url
                                          || 'f?p='
                                          || gom_get_common_profile_value('Core config', 'Application Id')
                                          || ':101:::::P101_LOGIN_ENTITY_ID,P101_WF_TASK_INSTANCE_ID:'
                                          || l_entity_id
                                          || ','
                                          || l_latest_master_instance_id
                                          || ':';

                l_link_latest_incoming := '<a href='
                                          || l_link_latest_incoming
                                          || '>Open record in HALO</a>';
                l_message := replace(l_message, '{LINK_LAST_NOTIF_RECORD}', l_link_latest_incoming);
            end if;

        elsif p_usertype = 3 then -- Light users - they need a one-time (burn) link to login 
            l_link := gom_create_burn_link(
                p_user_login_id    => p_user_login_id,
                p_task_instance_id => p_instance_id,
                p_page             => l_burnlinkpage
            );

            l_link := '<a href='
                      || l_link
                      || '>Open record in HALO</a>'
                      || utl_tcp.crlf
                      || ' <i>(The link will expire on '
                      || to_char(current_date + l_expire_burnlink, 'DD-MON-YYYY')
                      || ')</i>'
                      || utl_tcp.crlf;

            l_message := replace(l_message, '{STANDARDLINK}', l_link);
            if l_latest_master_id is not null then
                l_link_latest_incoming := apex_mail.get_instance_url
                                          || 'f?p='
                                          || gom_get_common_profile_value('Core config', 'Application Id')
                                          || ':101:::::P101_LOGIN_ENTITY_ID,P101_WF_TASK_INSTANCE_ID:'
                                          || l_entity_id
                                          || ','
                                          || l_latest_master_instance_id
                                          || ':';

                l_link_latest_incoming := '<a href='
                                          || l_link_latest_incoming
                                          || '>Open record in HALO</a>'
                                          || utl_tcp.crlf
                                          || ' <i>(The link will expire on '
                                          || to_char(current_date + l_expire_burnlink, 'DD-MON-YYYY')
                                          || ')</i>'
                                          || utl_tcp.crlf;

                l_message := replace(l_message, '{LINK_LAST_NOTIF_RECORD}', l_link_latest_incoming);
                l_message := l_message
                             || '<p><i>This email was sent automatically from HALO PV. To disable automatic emails, please reach out to the appropriate User who has an Admin role to modify your user configuration settings in HALO.</i></p>'
                             || utl_tcp.crlf;
            end if;

            if l_parent_master_instance_id is not null then
                l_parent_link := gom_create_burn_link(
                    p_user_login_id    => p_user_login_id,
                    p_task_instance_id => l_parent_master_instance_id,
                    p_page             => l_burnlinkpage
                );

                l_parent_link := '<a href='
                                 || l_parent_link
                                 || '>Open parent record in HALO</a>'
                                 || utl_tcp.crlf
                                 || ' <i>(The link will expire on '
                                 || to_char(current_date + l_expire_burnlink, 'DD-MON-YYYY')
                                 || ')</i>'
                                 || utl_tcp.crlf;

                l_message := replace(l_message, '{LINK_PARENT_RECORD}', l_parent_link);
            end if;

        end if;

        l_body := l_message || utl_tcp.crlf;
        l_body_html := l_message;
        apex_web_service.g_request_headers.delete();
        apex_web_service.g_request_headers(1).name := 'x-api-key';
        apex_web_service.g_request_headers(1).value := l_tlsmailapikey;
        v_response := apex_web_service.make_rest_request(
            p_url         => l_tlsmailapi,
            p_body        => '{"data": [{"name": "'
                      || l_sender
                      || '", "source": "'
                      || l_sender
                      || '", "subject": "'
                      || regexp_replace(l_subject, '"', '''')
                      || -- to handle double quotes
                       '", "message": "'
                      || regexp_replace(l_body_html, '"', '\"')
                      || '", "isSecure": "'
                      || l_secure
                      || '", "destination": "'
                      || p_recipient
                      || '", "file": ""}]}',
            p_http_method => 'POST'
        );

        gom_write_log('INFO: GOM_SEND_CUSTOM_NOTIFICATION_EMAIL - Notification (TLS: '
                      || l_secure
                      || ') sent to '
                      || p_recipient
                      || ' for Record ' || p_master_id);

    else
        gom_write_log('ERROR: Missing recipient or instance ID in GOM_SEND_CUSTOM_NOTIFICATION_EMAIL. Instance_id: '
                      || p_instance_id
                      || '. Recipient: ' || p_recipient);
    end if;
exception
    when others then
        gom_write_log('ERROR: GOM_SEND_CUSTOM_NOTIFICATION_EMAIL: An unexpected error occured during email transmission. Instance ID: '
                      || p_instance_id
                      || '. Error message: ' || substr(sqlerrm, 1, 2000));
end;
/

