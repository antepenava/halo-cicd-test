-- liquibase formatted sql
-- changeset HALO:1764246438364 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\azure_mail.sql
-- sqlcl_snapshot src/database/halo/package_specs/azure_mail.sql:null:3fab6353cf5c703e1b149d30b0eddf534088d977:create

create or replace package halo.azure_mail as
------------------------------------------------ 
-- Purpose:            This Procedure processes the inbound and outbound mails from Azure Mail inbox 
-- Input/Output:       p_instance_id: ID of the current task (Send correspondence) for outbound mails and scheduler job runs GET_AZURE_MAIL for inbound mails. 
-- Version:            1.0 
-- Changes:            1.1 AJ HLP-2110 - Added SEND_CORRESPONDENCE_VIA_AZURE and GET_ATTACHMENTS_JSON
------------------------------------------------  

    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'CORE';
    k_package_name constant varchar2(50 char) := 'AZURE_MAIL';
------------------------------------------------
    procedure get_azure_mail;

    procedure send_azure_mail (
        p_message     clob,
        p_org_mailbox in varchar2 default null
    );

    procedure send_correspondence_via_azure (
        p_instance_id number
    );

    procedure send_ack_via_azure (
        p_instance_id number
    );

    function get_azure_mail_token return varchar2;

    function get_attachments_json (
        p_master_id in number
    ) return clob;

end;
/

