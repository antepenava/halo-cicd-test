-- liquibase formatted sql
-- changeset HALO:1764246441481 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\halo_mail.sql
-- sqlcl_snapshot src/database/halo/package_specs/halo_mail.sql:null:445596a4157fc059e73fd190079785aa26b3b8f6:create

create or replace package halo.halo_mail is
/******************************************************************************
   NAME:       HALO_MAIL
   PURPOSE:    Wrapper for fetching configuration and sending emails
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.4        2024/10/07  lomaxd     6. Moved mail configuration here from GLOBAL_CONFIG.
   1.301      2024/09/10  lomaxd     5. HLP-10360: Added fallback defaults for sender/receiver.
   1.3        2023/04/07  lomaxd     4. Added TEST_MAIL overload.
   1.2        2023/04/04  lomaxd     3. Added even simplier overload.
   1.1        2023/01/05  lomaxd     2. Moved all parameters from constants to GLOBAL_CONFIG lookups
   1.0        2022/12/16  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'CORE';
    k_package_name constant varchar2(50 char) := 'HALO_MAIL';
    k_test_encoding constant varchar2(50 char) := 'Japanese Kana: ｼﾞﾝｴｷｹﾝｻﾖｳｼﾔｸ, Kanji: 腎液検査用試薬';

   -- Parameters
    k_parameter_ora_wallet constant varchar2(50 char) := 'Oracle Wallet';

   -- Keys
    k_key_wallet_path constant varchar2(4000 char) := 'Path';
    k_key_smtp_server_host constant varchar2(4000 char) := 'SMTP server hostname';
    k_key_smtp_server_port constant varchar2(4000 char) := 'SMTP server port';
    k_key_smtp_server_username constant varchar2(4000 char) := 'SMTP server username';
    k_key_smtp_server_password constant varchar2(4000 char) := 'SMTP server password';
    k_key_smtp_sender_email constant varchar2(4000 char) := 'SMTP default sender email address';
    k_key_smtp_receiver_email constant varchar2(4000 char) := 'SMTP default receiver email address';
    k_key_smtp_disabled constant varchar2(4000 char) := 'SMTP Disabled';

   -- Default Values
    k_default_wallet_path constant varchar2(4000 char) := 'file://rdsdbdata/userdirs/02';
    k_default_smtp_server_host constant varchar2(4000 char) := 'email-smtp.eu-west-1.amazonaws.com';
    k_default_smtp_server_port constant varchar2(4000 char) := '587';
    k_default_smtp_server_username constant varchar2(4000 char) := 'AKIART5KSJNU6DQS5F6B';
    k_default_smtp_server_password constant varchar2(4000 char) := 'BBql1xYmxUcw4eoIC+WZwNWVxK1mQ4kX0j42JKi0DpnR';
    k_default_smtp_sender_email constant varchar2(4000 char) := 'support@insife.com';
   --k_DEFAULT_SMTP_RECEIVER_EMAIL       CONSTANT VARCHAR2 (4000 CHAR) := 'db-support-group@insife.com';
    k_default_smtp_receiver_email constant varchar2(4000 char) := 'database.alarms@insife.com';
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
    );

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
    );

    procedure send_mail (
        p_to          in varchar2,
        p_from        in varchar2,
        p_subject     in varchar2,
        p_text_msg    in clob,
        p_attach_name in varchar2,
        p_attach_mime in varchar2,
        p_attach_clob in clob
    );

    procedure send_mail (
        p_to       in varchar2,
        p_from     in varchar2,
        p_subject  in varchar2,
        p_text_msg in clob
    );

    procedure print_parameters;

    procedure test_mail (
        p_receiver in varchar2,
        p_sender   in varchar2
    );

    procedure test_mail;

    procedure recompile_me;

    procedure set_defaults;

end halo_mail;
/

