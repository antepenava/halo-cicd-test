-- liquibase formatted sql
-- changeset HALODB:1764325190034 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\gmdn_load_root.sql
-- sqlcl_snapshot src/database/halodb/package_specs/gmdn_load_root.sql:null:f91e77c73662b1377e455a79cb603155a8e382e0:create

create or replace package halodb.gmdn_load_root is
/******************************************************************************
   NAME:       GMDN_LOAD_ROOT
   PURPOSE:    Import GMDN Dictionary from published XMLs via APIs
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.4        2025/10/29  lomaxd     6. Added Halo GMDN Explorer XML Generation for XQueries.
   2.3        2024/09/02  lomaxd     5. HLP-9732: Added dictionary count checks.
   2.2        2024/05/02  lomaxd     4. Added constants for job URLs.  Added API_ prefix.
   2.1        2022/07/23  lomaxd     3. Eliminate temporary table.  Changed to pass XML around.
   2.0        2022/06/06  lomaxd     2. Added Import functions and revamped for new APIs!
   1.0        2021/11/15  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'REFERENTIALS';
    k_package_name constant varchar2(50 char) := 'GMDN_LOAD_ROOT';

   -- Email                              
    k_email_sender constant varchar2(50 char) := 'support@insife.com';
   --k_EMAIL_RECIPIENT              CONSTANT VARCHAR2 (50 CHAR) := 'David.Lomax@insife.com';
    k_email_recipient constant varchar2(50 char) := 'db-support-group@insife.com';

   -- URLs for job
    k_url_gmdn_terms constant varchar2(255 char) := 'https://www.gmdn.org/';
    k_url_gmdn_explorer constant varchar2(255 char) := 'https://www.gmdn.org/';

   -- Preferences
    k_default_entity_id constant number := 1;
    k_download_directly constant boolean := false;
    k_refid_dic_counts constant number := 911;   -- GOM_LV REFID of Language list.
    k_refid_dic_system constant varchar2(100 char) := 'GMDN';   -- GOM_LV Dictionary reference.

    procedure truncate_all;

    procedure do_all_indexes;

   -- Count reports
    procedure capture_counts;

    procedure export_counts;

    procedure do_count_report;

    procedure do_summary_mail;

    procedure do_all;

   -- Needs to be public for SQL
    function generate_gmdn_ct_hierarchy_xml (
        p_gmdn_id in number
    ) return xmltype;

	-- New REST API
    function api_import_gmdn_terms (
        p_gmdn_xml in clob
    ) return clob;

    function api_import_gmdn_explorer (
        p_gmdn_exp_xml in clob
    ) return clob;

    function api_import_gmdn_links (
        p_gmdn_links_xml in clob
    ) return clob;

end;
/

