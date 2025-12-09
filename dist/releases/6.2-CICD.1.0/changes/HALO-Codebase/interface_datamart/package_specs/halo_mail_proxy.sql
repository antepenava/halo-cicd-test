-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764246828216 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\package_specs\halo_mail_proxy.sql
-- sqlcl_snapshot src/database/interface_datamart/package_specs/halo_mail_proxy.sql:null:4fd058aa5b668961b4476df78e66d7794a10d462:create

create or replace package interface_datamart.halo_mail_proxy is

/******************************************************************************
   NAME:       HALO_MAIL_PROXY
   PURPOSE:    Wrapper for invoking HALO.HALO_MAIL from INTERFACE_DATAMART
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2022/12/16  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'CORE';
    k_package_name constant varchar2(50 char) := 'HALO_MAIL_PROXY';
    procedure send_mail (
        p_to       in varchar2,
        p_cc       in varchar2,
        p_bcc      in varchar2,
        p_from     in varchar2,
        p_subject  in varchar2,
        p_text_msg in varchar2
    );

    procedure send_mail (
        p_to       in varchar2,
        p_from     in varchar2,
        p_subject  in varchar2,
        p_text_msg in varchar2
    );

end halo_mail_proxy;
/

