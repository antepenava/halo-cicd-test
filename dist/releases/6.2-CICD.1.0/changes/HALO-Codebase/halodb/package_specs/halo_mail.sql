-- liquibase formatted sql
-- changeset HALODB:1764246824201 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\halo_mail.sql
-- sqlcl_snapshot src/database/halodb/package_specs/halo_mail.sql:null:25557fc2cdff1fe486e77c59641f198484914d60:create

create or replace package halodb.halo_mail is
/******************************************************************************
   NAME:       HALO_MAIL (bulk)
   PURPOSE:    Wrapper for fetching configuration and sending emails
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.4        2023/12/21  lomaxd     6. HLP-7540: Moved HALO_MAIL from HALO to HALODB for bulk/batch jobs.
   1.301      2024/09/10  lomaxd     5. HLP-10360: Added fallback defaults for sender/receiver.
   1.3        2023/04/07  lomaxd     4. Added TEST_MAIL overload.
   1.2        2023/04/04  lomaxd     3. Added even simplier overload.
   1.1        2023/01/05  lomaxd     2. Moved all parameters from constants to GLOBAL_CONFIG lookups
   1.0        2022/12/16  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'CORE';
    k_package_name constant varchar2(50 char) := 'HALO_MAIL';
    k_test_encoding constant varchar2(50 char) := 'Japanese Kana: ｼﾞﾝｴｷｹﾝｻﾖｳｼﾔｸ, Kanji: 腎液検査用試薬';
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

end halo_mail;
/

