-- liquibase formatted sql
-- changeset HALO:1764246185135 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\halo_mail.sql
-- sqlcl_snapshot src/database/halo/package_bodies/halo_mail.sql:null:270911933d778895377d37ebdef0eb5a25c29c52:create

create or replace package body halo.halo_mail is
/******************************************************************************
   NAME:       HALO_MAIL
   PURPOSE:    Wrapper for fetching configuration and sending emails
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.8        2024/10/07  lomaxd     10. Moved mail configuration here from GLOBAL_CONFIG.
   1.7        2024/05/24  lomaxd     9. Workaround for persistent error ORA-06508: PL/SQL: could not find program unit being called, when logging called.
   1.6        2023/12/21  lomaxd     8. HLP-7540: Moved HALO_MAIL from HALO to HALODB for bulk/batch jobs.
   1.51       2023/11/23  lomaxd     7. Added exception handling.  Split default TO into Support vs. Alarms.
   1.5        2023/11/21  lomaxd     6. Added loggers and RECOMPILE_ME procs.
   1.4        2023/07/04  lomaxd     5. Added check if Halo Mail is disabled in config (DKMA).
   1.301      2024/09/10  lomaxd     5. HLP-10360: Added fallback defaults for sender/receiver.
   1.3        2023/04/07  lomaxd     4. Added TEST_MAIL overload.
   1.2        2023/04/04  lomaxd     3. Added even simplier overload.
   1.1        2023/01/05  lomaxd     2. Moved all parameters from constants to GLOBAL_CONFIG lookups
   1.0        2022/12/16  lomaxd     1. Created this package
******************************************************************************/

    procedure write_log (
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is
    begin
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                 p_text);
    exception
        when others then
         -- Workaround for persistent error ORA-06508: PL/SQL: could not find program unit being called, when logging called
            if sqlcode = -6508 then
            -- Retry once
                begin
                    halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                             p_text);
                exception
                    when others then
                        null;
                end;

            end if;
    end write_log;

    procedure log_error (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_error, p_logtext);
    end log_error;

    procedure log_warn (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
    end log_warn;

    procedure log_info (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
    end log_info;

    procedure log_info_warn (
        p_procname  in varchar2,
        p_logtext   varchar2,
        p_condition in boolean
    ) is
    begin
        if p_condition then
            write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
        else
            write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
        end if;
    end log_info_warn;

    procedure log_debug (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_debug, p_logtext);
    end log_debug;

    procedure recompile_me is
    begin
        log_debug(
            p_procname => 'RECOMPILE_ME',
            p_logtext  => 'Dummy log entry.  Ignore.'
        );
    end recompile_me;

   -- Workaround for persistent error ORA-06508: PL/SQL: could not find program unit being called, when logging called
    procedure recompile_halo_db_util is
    begin
        halo_db_util.recompile_me;
    exception
        when others then
            null;
    end recompile_halo_db_util;

    procedure set_defaults is
    begin

      -- SMTP Mail server
        global_config.set_value(
            p_parameter   => k_parameter_ora_wallet,
            p_key         => k_key_wallet_path,
            p_value       => k_default_wallet_path,
            p_description => ''
        );

        global_config.set_value(
            p_parameter   => global_config.k_parameter_core_config,
            p_key         => k_key_smtp_server_host,
            p_value       => k_default_smtp_server_host,
            p_description => ''
        );   -- Use Global/Root
        global_config.set_value(
            p_parameter   => global_config.k_parameter_core_config,
            p_key         => k_key_smtp_server_port,
            p_value       => k_default_smtp_server_port,
            p_description => ''
        );   -- Use Global/Root
        global_config.set_value(
            p_parameter   => global_config.k_parameter_core_config,
            p_key         => k_key_smtp_server_username,
            p_value       => k_default_smtp_server_username,
            p_description => ''
        );   -- Use Global/Root
        global_config.set_value(
            p_parameter   => global_config.k_parameter_core_config,
            p_key         => k_key_smtp_server_password,
            p_value       => k_default_smtp_server_password,
            p_description => ''
        );   -- Use Global/Root
        global_config.set_value(
            p_parameter   => global_config.k_parameter_core_config,
            p_key         => k_key_smtp_sender_email,
            p_value       => k_default_smtp_sender_email,
            p_description => 'The default sender email address for automated emails.'
        );

        global_config.set_value(
            p_parameter   => global_config.k_parameter_core_config,
            p_key         => k_key_smtp_receiver_email,
            p_value       => k_default_smtp_receiver_email,
            p_description => 'The default sender email address for automated emails.'
        );

        global_config.set_value(
            p_parameter   => global_config.k_parameter_core_config,
            p_key         => k_key_smtp_disabled,
            p_value       => 'FALSE',
            p_description => 'Should Halo Mail / SMTP be disabled? (TRUE/FALSE)'
        );

      -- MedDRA
        global_config.set_value(
            p_parameter   => 'MedDRA',
            p_key         => 'TC_SMQ_CREATE_NARROW',
            p_value       => 'FALSE',
            p_description => 'Should the MedDRA loader create Narrow Term Collections for SMQs? (TRUE/FALSE)'
        );

        global_config.set_value(
            p_parameter   => 'MedDRA',
            p_key         => 'TC_SMQ_INCLUDE_LLT',
            p_value       => 'FALSE',
            p_description => 'Should the MedDRA loader include LLTs in Term Collections for SMQs? (TRUE/FALSE)'
        );

        global_config.set_value(
            p_parameter   => 'MedDRA',
            p_key         => 'TC_SMQ_ACTIVE_ONLY',
            p_value       => 'FALSE',
            p_description => 'Should the MedDRA loader only include Active SMQs in Term Collections for SMQs? (TRUE/FALSE)'
        );

    end set_defaults;

    function get_wallet_path return varchar2 is
        v_result varchar2(4000 char) := k_default_wallet_path;
    begin
        v_result := nvl(
            global_config.get_value(
                p_parameter => k_parameter_ora_wallet,
                p_key       => k_key_wallet_path
            ),
            k_default_wallet_path
        );

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_WALLET_PATH',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_wallet_path;

    function get_server return varchar2 is
        v_result varchar2(4000 char) := k_default_smtp_server_host;
    begin
        v_result := nvl(
            global_config.get_value(
                p_parameter => global_config.k_parameter_core_config,
                p_key       => k_key_smtp_server_host
            ),
            k_default_smtp_server_host
        );

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SERVER',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_server;

    function get_smtp_port return number is
        v_result number := k_default_smtp_server_port;
    begin
        v_result := nvl(
            global_config.get_value(
                p_parameter => global_config.k_parameter_core_config,
                p_key       => k_key_smtp_server_port
            ),
            k_default_smtp_server_port
        );

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SMTP_PORT',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_smtp_port;

    function get_smtp_username return varchar2 is
        v_result varchar2(4000 char) := k_default_smtp_server_username;
    begin
        v_result := nvl(
            global_config.get_value(
                p_parameter => global_config.k_parameter_core_config,
                p_key       => k_key_smtp_server_username
            ),
            k_default_smtp_server_username
        );

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SMTP_USERNAME',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_smtp_username;

    function get_smtp_password return varchar2 is
        v_result varchar2(4000 char) := k_default_smtp_server_password;
    begin
        v_result := nvl(
            global_config.get_value(
                p_parameter => global_config.k_parameter_core_config,
                p_key       => k_key_smtp_server_password
            ),
            k_default_smtp_server_password
        );

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_SMTP_PASSWORD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_smtp_password;

    function get_default_sender return varchar2 is
        v_result varchar2(2000 char) := k_default_smtp_sender_email;
    begin
        v_result := nvl(
            global_config.get_value(
                p_parameter => global_config.k_parameter_core_config,
                p_key       => k_key_smtp_sender_email
            ),
            k_default_smtp_sender_email
        );

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEFAULT_SENDER',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- HLP-10360: Return default
            return v_result;
    end get_default_sender;

    function get_default_receiver return varchar2 is
        v_result varchar2(4000 char) := k_default_smtp_receiver_email;
    begin
        v_result := nvl(
            global_config.get_value(
                p_parameter => global_config.k_parameter_core_config,
                p_key       => k_key_smtp_receiver_email
            ),
            k_default_smtp_receiver_email
        );

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEFAULT_RECEIVER',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_default_receiver;

    function halo_mail_enabled return boolean is
        v_result boolean := true;
    begin
        v_result := not nvl(
            global_config.get_value_boolean(
                p_parameter => global_config.k_parameter_core_config,
                p_key       => k_key_smtp_disabled
            ),
            false
        );

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('HALO_MAIL_ENABLED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end halo_mail_enabled;

    procedure send_mail_multi (
        p_to          in halo_db_util.typ_email_address_array,
        p_cc          in halo_db_util.typ_email_address_array,
        p_bcc         in halo_db_util.typ_email_address_array,
        p_from        in varchar2,
        p_subject     in varchar2,
        p_text_msg    in clob,
        p_attach_name in varchar2,
        p_attach_mime in varchar2,
        p_attach_clob in clob
    ) is
    begin
        if halo_mail_enabled then
            log_debug('SEND_MAIL_MULTI',
                      'Sending mail From: '
                      || p_from
                      || ', To: <multiple recipients>, Subject: '
                      || p_subject
                      || ', Body length: '
                      || to_char(dbms_lob.getlength(p_text_msg))
                      || '...');

            recompile_halo_db_util;
            halo_db_util.send_mail_multi(
                p_to          => p_to,
                p_cc          => p_cc,
                p_bcc         => p_bcc,
                p_from        => nvl(p_from, get_default_sender),
                p_subject     => p_subject,
                p_text_msg    => p_text_msg,
                p_attach_name => p_attach_name,
                p_attach_mime => p_attach_mime,
                p_attach_clob => p_attach_clob,
                p_smtp_host   => get_server,
                p_smtp_port   => get_smtp_port,
                p_username    => get_smtp_username,
                p_password    => get_smtp_password,
                p_wallet_path => get_wallet_path
            );

        else
            log_debug('SEND_MAIL_MULTI', 'Not sending mail - HALO_MAIL is Disabled!');
        end if;
    end send_mail_multi;

    procedure send_mail (
        p_to          in varchar2,
        p_cc          in varchar2,
        p_bcc         in varchar2,
        p_from        in varchar2,
        p_subject     in varchar2,
        p_text_msg    in clob,
        p_attach_name in varchar2,
        p_attach_mime in varchar2,
        p_attach_clob in clob
    ) is
    begin
        if halo_mail_enabled then
            log_debug('SEND_MAIL',
                      'Sending mail (#1) From: '
                      || p_from
                      || ', To: '
                      || p_to
                      || ', Subject: '
                      || p_subject
                      || ', Body length: '
                      || to_char(dbms_lob.getlength(p_text_msg))
                      || '...');

            recompile_halo_db_util;
            halo_db_util.send_mail(
                p_to          => nvl(p_to, get_default_receiver),
                p_cc          => p_cc,
                p_bcc         => p_bcc,
                p_from        => nvl(p_from, get_default_sender),
                p_subject     => p_subject,
                p_text_msg    => p_text_msg,
                p_attach_name => p_attach_name,
                p_attach_mime => p_attach_mime,
                p_attach_clob => p_attach_clob,
                p_smtp_host   => get_server,
                p_smtp_port   => get_smtp_port,
                p_username    => get_smtp_username,
                p_password    => get_smtp_password,
                p_wallet_path => get_wallet_path
            );

        else
            log_error('SEND_MAIL_MULTI', 'Not sending mail - HALO_MAIL is Disabled!');
        end if;
    end send_mail;

    procedure send_mail (
        p_to          in varchar2,
        p_from        in varchar2,
        p_subject     in varchar2,
        p_text_msg    in clob,
        p_attach_name in varchar2,
        p_attach_mime in varchar2,
        p_attach_clob in clob
    ) is
    begin
        if halo_mail_enabled then
            log_debug('SEND_MAIL',
                      'Sending mail (#2) From: '
                      || p_from
                      || ', To: '
                      || p_to
                      || ', Subject: '
                      || p_subject
                      || ', Body length: '
                      || to_char(dbms_lob.getlength(p_text_msg))
                      || '...');

            recompile_halo_db_util;
            halo_db_util.send_mail(
                p_to          => nvl(p_to, get_default_receiver),
                p_from        => nvl(p_from, get_default_sender),
                p_subject     => p_subject,
                p_text_msg    => p_text_msg,
                p_attach_name => p_attach_name,
                p_attach_mime => p_attach_mime,
                p_attach_clob => p_attach_clob,
                p_smtp_host   => get_server,
                p_smtp_port   => get_smtp_port,
                p_username    => get_smtp_username,
                p_password    => get_smtp_password,
                p_wallet_path => get_wallet_path
            );

        else
            log_error('SEND_MAIL_MULTI', 'Not sending mail - HALO_MAIL is Disabled!');
        end if;
    end send_mail;

    procedure send_mail (
        p_to       in varchar2,
        p_from     in varchar2,
        p_subject  in varchar2,
        p_text_msg in clob
    ) is
    begin
        if halo_mail_enabled then
            log_debug('SEND_MAIL',
                      'Sending mail (#3) From: '
                      || p_from
                      || ', To: '
                      || p_to
                      || ', Subject: '
                      || p_subject
                      || ', Body length: '
                      || to_char(dbms_lob.getlength(p_text_msg))
                      || '...');

            recompile_halo_db_util;
            halo_db_util.send_mail(
                p_to          => nvl(p_to, get_default_receiver),
                p_from        => nvl(p_from, get_default_sender),
                p_subject     => p_subject,
                p_text_msg    => p_text_msg,
                p_attach_name => null,
                p_attach_mime => null,
                p_attach_clob => null,
                p_smtp_host   => get_server,
                p_smtp_port   => get_smtp_port,
                p_username    => get_smtp_username,
                p_password    => get_smtp_password,
                p_wallet_path => get_wallet_path
            );

        else
            log_error('SEND_MAIL', 'Not sending mail - HALO_MAIL is Disabled!');
        end if;
    end send_mail;

    procedure print_parameters is
    begin
        log_debug(
            p_procname => 'PRINT_PARAMETERS',
            p_logtext  => 'BEGIN'
        );
        dbms_output.put_line('Sender: ' || get_default_sender);
        dbms_output.put_line('Receiver: ' || get_default_receiver);
        dbms_output.put_line('Server: ' || get_server);
        dbms_output.put_line('Port: ' || get_smtp_port);
        dbms_output.put_line('Username: ' || get_smtp_username);
        dbms_output.put_line('Password: ' || get_smtp_password);
        dbms_output.put_line('Wallet Path: ' || get_wallet_path);
    end print_parameters;

    procedure test_mail (
        p_receiver in varchar2,
        p_sender   in varchar2
    ) is
    begin
        log_debug(
            p_procname => 'TEST_MAIL',
            p_logtext  => 'BEGIN p_Receiver='
                         || p_receiver
                         || ', p_Sender='
                         || p_sender
        );

        send_mail(
            p_to          => nvl(p_receiver, get_default_receiver),
            p_from        => nvl(p_sender, get_default_sender),
            p_subject     => 'Test message subject',
            p_text_msg    => 'This is a test message sent by HALO_MAIL.TEST_MAIL.  ' || k_test_encoding,
            p_attach_name => null,
            p_attach_mime => null,
            p_attach_clob => null
        );

    end test_mail;

    procedure test_mail is
    begin
        log_debug(
            p_procname => 'TEST_MAIL',
            p_logtext  => 'BEGIN'
        );

      --TEST_MAIL (p_Receiver => 'David.Lomax@insife.com', p_Sender => 'support@insife.com');
        test_mail(
            p_receiver => null,
            p_sender   => null
        );
    end test_mail;

end halo_mail;
/

