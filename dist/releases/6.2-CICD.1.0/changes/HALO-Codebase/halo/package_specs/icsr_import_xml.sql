-- liquibase formatted sql
-- changeset HALO:1764324899298 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\icsr_import_xml.sql
-- sqlcl_snapshot src/database/halo/package_specs/icsr_import_xml.sql:null:a9f684decb956ea27a1bf81465355ff1dd047fb8:create

create or replace package halo.icsr_import_xml as
/******************************************************************************
   NAME:       ICSR_IMPORT_XML
   PURPOSE:    Ingest an ICSR from XML
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.11       2024/06/07  lomaxd     4. Really cleaned.
   2.1        2022/09/26  psp        3. Cleaned PSP commit
   2.0        2022/09/17  psp        2. HLP-2372: Updated workflow routing logic (added p_wf_task_id) 
   1.0        2022/07/19  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'ICSR';
    k_package_name constant varchar2(50 char) := 'ICSR_IMPORT_XML';
   
   --Set to 1 to enable direct passthrough of causality information. Same should be done or report generation side 
    k_ema_certification_mode constant number := 0;
                                       
   -- Exception handling
   /*
   EX_BUSINESS_RULE_VIOLATION           EXCEPTION;
   PRAGMA EXCEPTION_INIT (EX_BUSINESS_RULE_VIOLATION, -20001);
   k_EX_BUSINESS_RULE_VIOLATION         CONSTANT NUMBER := -20001;
   */

   -- *************************************************** HELPER FUNCTIONS for Import: CODE TO ID ***************************************************
    function get_boolean_id (
        p_text in varchar2
    ) return number;

   -- *************************************************** MAIN ***************************************************
    procedure gom_e2br3_icsr_data_insert (
        p_json_text               in clob,
        p_master_id               in number,
        p_revision                in number,
        p_dml_type                in varchar2,
        p_new_master_id           out number,
        p_presigned_url_list      out clob,
        p_presigned_filename_list out clob,
        p_wf_task_id              in number
    );

end icsr_import_xml;
/

