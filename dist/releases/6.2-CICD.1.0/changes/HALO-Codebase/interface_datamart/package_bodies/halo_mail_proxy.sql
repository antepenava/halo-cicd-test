-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764246828124 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\package_bodies\halo_mail_proxy.sql
-- sqlcl_snapshot src/database/interface_datamart/package_bodies/halo_mail_proxy.sql:null:750d3ee9ba6077684c99480d38734bd3cea1392f:create

create or replace package body interface_datamart.halo_mail_proxy is

/******************************************************************************
   NAME:       HALO_MAIL_PROXY
   PURPOSE:    Wrapper for invoking HALO.HALO_MAIL from INTERFACE_DATAMART.
               Reason:  1. Not to expose HALO_DB_UTIL publicly over DB link (could be security risk).
               Reason:  2. LOB parameters not permitted over DB link.
               Reason:  3. Data Mart cant send email, needs Wallet for TLS.
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2022/12/16  lomaxd     1. Created this package
******************************************************************************/

    procedure send_mail (
        p_to       in varchar2,
        p_cc       in varchar2,
        p_bcc      in varchar2,
        p_from     in varchar2,
        p_subject  in varchar2,
        p_text_msg in varchar2
    ) is
    begin
        halo.halo_mail.send_mail(
            p_to          => p_to,
            p_cc          => p_cc,
            p_bcc         => p_bcc,
            p_from        => p_from,
            p_subject     => p_subject,
            p_text_msg    => p_text_msg,
            p_attach_name => null,
            p_attach_mime => null,
            p_attach_clob => null
        );
    end send_mail;

    procedure send_mail (
        p_to       in varchar2,
        p_from     in varchar2,
        p_subject  in varchar2,
        p_text_msg in varchar2
    ) is
    begin
        halo.halo_mail.send_mail(
            p_to          => p_to,
            p_from        => p_from,
            p_subject     => p_subject,
            p_text_msg    => p_text_msg,
            p_attach_name => null,
            p_attach_mime => null,
            p_attach_clob => null
        );
    end send_mail;

end halo_mail_proxy;
/

