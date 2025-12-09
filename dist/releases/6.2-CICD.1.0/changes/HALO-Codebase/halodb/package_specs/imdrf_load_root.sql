-- liquibase formatted sql
-- changeset HALODB:1764246824611 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\imdrf_load_root.sql
-- sqlcl_snapshot src/database/halodb/package_specs/imdrf_load_root.sql:null:cd810a70769ed9b12d8b08bd49ad604f28dd6885:create

create or replace package halodb.imdrf_load_root is
/******************************************************************************
   NAME:       IMDRF_LOAD_ROOT
   PURPOSE:    Import IMDRF Dictionary
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.6        2024/09/02  lomaxd     8. HLP-9732: Added dictionary count checks.
   1.5        2024/05/13  lomaxd     7. Added GENERATE_FULL.
   1.4        2024/05/10  lomaxd     6. Added DO_NO_IDX_ALL + DO_ALL_INDEXES.
   1.3        2024/05/02  lomaxd     5. Added constants for job URLs.  Added API_ prefix.
   1.21       2024/03/07  lomaxd     4. Added default Tenant ID.
   1.2        2024/01/30  lomaxd     3. Updated for ProHalo + Novartis.
   1.1        2023/05/24  lomaxd     2. Added DO_ALL.
   1.0        2022/07/13  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'REFERENTIALS';
    k_package_name constant varchar2(50 char) := 'IMDRF_LOAD_ROOT';

   -- Email                              
    k_email_sender constant varchar2(50 char) := 'support@insife.com';
   --k_EMAIL_RECIPIENT              CONSTANT VARCHAR2 (50 CHAR) := 'David.Lomax@insife.com';
    k_email_recipient constant varchar2(50 char) := 'db-support-group@insife.com';

   -- URLs for job
    k_url_annex_a constant varchar2(255 char) := 'https://www.imdrf.org/sites/default/files/2023-02/annexa.json';
    k_url_annex_b constant varchar2(255 char) := 'https://www.imdrf.org/sites/default/files/2023-02/annexb.json';
    k_url_annex_c constant varchar2(255 char) := 'https://www.imdrf.org/sites/default/files/2023-02/annexc.json';
    k_url_annex_d constant varchar2(255 char) := 'https://www.imdrf.org/sites/default/files/2023-02/annexd.json';
    k_url_annex_e constant varchar2(255 char) := 'https://www.imdrf.org/sites/default/files/2023-02/annexe.json';
    k_url_annex_f constant varchar2(255 char) := 'https://www.imdrf.org/sites/default/files/2023-02/annexf.json';
    k_url_annex_g constant varchar2(255 char) := 'https://www.imdrf.org/sites/default/files/2023-02/annexg.json';

   -- Preferences
    k_default_entity_id constant number := 1;
    k_download_directly constant boolean := false;
    k_refid_dic_counts constant number := 911;   -- GOM_LV REFID of Language list.
    k_refid_dic_system constant varchar2(100 char) := 'IMDRF';   -- GOM_LV Dictionary reference.

   -- Debugging only
    function clean_tags (
        p_json_text in clob
    ) return clob;

    procedure do_no_idx_all;

    procedure do_all_indexes;

    procedure generate_full;

   -- Count reports
    procedure capture_counts;

    procedure export_counts;

    procedure do_count_report;

    procedure do_summary_mail;

    procedure do_all;

    procedure do_all_special;

   -- New REST API
    function api_import_imdrf (
        p_json_text in clob
    ) return clob;

end imdrf_load_root;
/

