-- liquibase formatted sql
-- changeset HALODB:1764246824986 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\meddra_load_root.sql
-- sqlcl_snapshot src/database/halodb/package_specs/meddra_load_root.sql:null:b7bbfef252743e3e97b6330d55762f3f93ea88fa:create

create or replace package halodb.meddra_load_root is
/******************************************************************************
   NAME:       MEDDRA_LOAD_ROOT
   PURPOSE:    Load derived MedDRA tables
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   3.3        2025/07/10  lomaxd     31. HLP-13866: Added tablespace constant for Index management.
   3.2        2024/12/23  lomaxd     30. HLP-XXXXX: Renamed constants for new number of versions to keep based in config.
   3.1        2024/11/25  lomaxd     29. HLP-10730: Imported GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML.
   3.0        2024/09/02  lomaxd     28. HLP-9732: Added dictionary count checks.
   2.9        2024/07/16  lomaxd     27. Added procedures DO_SEQ + DO_SMQ to to those without full MedDRA build.
   2.8        2024/07/11  lomaxd     26. Added flags to switch off parts of the load (Creation of SMQ Collections).
   2.7        2024/06/17  lomaxd     25. Added DELETE_FROM_MEDDRA_SEQ + DELETE_FROM_MEDDRA_SEQ_LOAD, to be able to delete MedDRA but not MedDRA SEQ.
   2.6        2024/05/10  lomaxd     24. Made CREATE_SMQ_COLLECTIONS_FAST public.
   2.5        2024/04/29  lomaxd     23. Made CREATE_SMQ_COLLECTIONS public.
   2.4        2024/03/19  lomaxd     22. Added ADD_MISSING_HIERARCHY.
   2.3        2024/03/14  lomaxd     21. Added BUILD_MEDDRA_TREE.
   2.2        2024/02/08  lomaxd     20. Added DO_ALL_SPECIAL.
   2.1        2024/01/29  lomaxd     19. Added LOAD_SMQ + LOAD_SEQ separate callable procedures.
   2.0        2024/01/12  lomaxd     18. Added constants to disable table defrag.
   1.9        2023/11/21  lomaxd     17. Added CLEAN_MEDDRA_J + ROLL_FORWARD_MISSING_DATA + ADD_MISSING_HIERARCHY for MedDRA J load - autogenerate missing bits from English!
   1.8        2023/09/28  lomaxd     16. New instance MEDDRA_LOAD_ROOT for ProHalo.
   1.76       2023/06/15  lomaxd     15. Added DO_LOAD_SERIOUS_TERMS.
   1.75       2023/05/22  lomaxd     14. Added constant k_SMART_UPDATE_FROM_VERSION.  Added UPDATE_LANG_CODE.
   1.74       2023/05/21  lomaxd     13. Added DO_LOAD_ONE.
   1.73       2023/05/04  lomaxd     12. Added TRUNCATE_LOAD_TABLES.
   1.72       2023/05/03  lomaxd     11. Added APPLY_MEDDRA_TO_SNOMED_MAP.
   1.71       2023/05/02  lomaxd     10. Added DO_LOAD_SYNONYMS, GENERATE_SIMPLIFIED_TERMS with overloads.
   1.7        2023/04/04  lomaxd     9. Added DELETE_OLD_VERSIONS.
   1.6        2023/04/03  lomaxd     8. Added Cleaning procedures, Count report.
   1.5        2023/03/07  lomaxd     7. Added DO_IDX_DROP_AND_REBUILD
   1.4        2023/03/07  lomaxd     6. Added OVERRIDE_LOAD_VERSION to be able to override the load version/lang in the LOAD tables.
   1.31       2023/03/06  lomaxd     5. Added ANALYZE_ALL with percentage parameter.
   1.3        2023/02/27  lomaxd     4. Depercated APPLY_SERIOUS_FLAG.
   1.2        2023/02/20  lomaxd     3. Added apply Serious flag from collection
   1.1        2023/02/09  lomaxd     2. Added direct procedure calls for index testing.
   1.0        2023/01/23  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'REFERENTIALS';
    k_package_name constant varchar2(50 char) := 'MEDDRA_LOAD_ROOT';

   -- Email
    k_email_sender constant varchar2(50 char) := 'support@insife.com';
   --k_EMAIL_RECIPIENT              CONSTANT VARCHAR2 (50 CHAR) := 'David.Lomax@insife.com';
    k_email_recipient constant varchar2(50 char) := 'db-support-group@insife.com';

   -- Scheduled job details
    k_job_name constant varchar2(128 char) := 'JOB_MEDDRA_LOAD';
    k_job_name_special constant varchar2(128 char) := 'JOB_MEDDRA_LOAD_SPECIAL';
    k_job_str constant varchar2(2000 char) := 'MEDDRA_LOAD_ROOT.DO_ALL;';
    k_job_str_special constant varchar2(2000 char) := 'MEDDRA_LOAD_ROOT.DO_ALL_SPECIAL;';

   -- Config
    k_default_entity_id constant number := 1;
    k_default_owner_org_id constant number := 1;
    k_default_language constant varchar2(5 char) := 'EN';
    k_default_keep_last_versions constant number := 10;
    k_language_code_english constant varchar2(5 char) := 'EN';
    k_language_code_jp_kana constant varchar2(5 char) := 'JA';  -- ISO2 Code for Japanese
    k_language_code_jp_kanji constant varchar2(5 char) := 'JK';  -- Unofficial code for Kanji
    k_defrag_tables constant boolean := true;           -- Defrag any tables on demand (performance benefit depending on table size)
    k_defrag_load_tables constant boolean := false;          -- Defrag the LOAD tables before reading them (small performance benefit)
    k_defrag_live_tables constant boolean := true;
    k_backup_tables constant boolean := false;
    k_analyze_tables constant boolean := true;
    k_analyze_to_100_pct constant boolean := true;
    k_roll_missing_data constant boolean := false;
    k_roll_simplified_terms constant boolean := false;
    k_full_clean_and_rebuild constant boolean := false;
    k_delete_old_serious_terms constant boolean := false;
    k_delete_dups_in_load constant boolean := true;
    k_smart_delete_versions constant boolean := true;
    k_create_smq_cols constant boolean := true;
    k_fix_meddraj_hierarchy constant boolean := false;
    k_update_version_in_config constant boolean := false;   -- HLP-13441
    k_smart_delete_from_version constant number := 99;    -- This version and newer will be deleted prior to reload.
    k_smart_update_from_version constant number := 27;    -- This provides a way to control the smart updates.  Retrospective updates should never be needed, so this number can be high.  But if you need to reload a MedDRA, lower it to the version you want to reload.
    k_refid_language_list constant number := 521;   -- GOM_LV REFID of Language list.
    k_refid_dic_counts constant number := 911;   -- GOM_LV REFID of Language list.
    k_refid_dic_system constant varchar2(100 char) := 'MEDDRA';   -- GOM_LV Dictionary reference.
    k_meddra_level_soc constant number := 1;     -- MedDRA level for TERM_LEVEL.   SOC = System Organ Class = Highest level.
    k_meddra_level_hlgt constant number := 2;     -- MedDRA level for TERM_LEVEL.   HLGT = High Level Group Term.
    k_meddra_level_hlt constant number := 3;     -- MedDRA level for TERM_LEVEL.   HLT = High Level Term.
    k_meddra_level_pt constant number := 4;     -- MedDRA level for TERM_LEVEL.   PT = Preferred Level Term.
    k_meddra_level_llt constant number := 5;     -- MedDRA level for TERM_LEVEL.   LLT = Low Level Term = Lowest level.
    k_html_ui_show_versions constant number := 2;     -- How many versions to show by default in the HTML/Tree view?  (1=Latest only, 2=Latest+previous, etc.)
    k_html_ui_show_llts constant boolean := false;   -- Should we include LLTs in the MedDRA tree HTML view?
    k_tablespace_name constant varchar2(32 char) := 'USERS';

   -- System config keys
    k_config_parameter_dictionaries constant varchar2(2000 char) := 'Dictionaries';                               -- The Parameter used for the system configuration relating to MedDRA [Legacy/old config]
    k_config_parameter_meddra constant varchar2(2000 char) := 'MedDRA';                                     -- The Parameter used for the system configuration relating to MedDRA 
    k_config_key_meddra_wf_serious_col_master_id constant varchar2(2000 char) := 'MedDRA Serious Terms Collection Workflow';   -- The Workflow ID of the MedDRA Serious Term Collection (factory default 2067)
    k_config_key_meddra_smq_wf_id constant varchar2(2000 char) := 'MedDRA SMQ Workflow';                        -- The Workflow ID of the MedDRA SMQs (factory default 2068)
    k_config_key_meddra_current_version constant varchar2(2000 char) := 'MEDDRA_CURRENT_VERSION';                     -- What is the current version of MedDRA?
    k_config_key_meddra_current_version_legacy constant varchar2(2000 char) := 'MedDRA version';                             -- What is the current version of MedDRA?  [Legacy/old config]
    k_config_key_meddra_versions_to_keep constant varchar2(2000 char) := 'MEDDRA_DICT_VERSIONS_TO_KEEP';               -- How many versions of MedDRA should be kept in the MEDDRA* tables?  (E.g. 1=Latest, 2=Latest+Previous, etc.)
    k_config_key_meddra_tree_show_versions constant varchar2(2000 char) := 'MEDDRA_TREE_SHOW_NUM_OF_VERSIONS';           -- How many versions of MedDRA should be offered for display in the new MedDRA tree browser (HTML in GOM_MEDDRA_DICT_XML_FULL)  (E.g. 1=Latest, 2=Latest+Previous, etc.)?

    procedure recompile_me;

    procedure kill_others;

    procedure clean_meddra_j;

    procedure add_missing_hierarchy;

    procedure delete_from_meddra_load (
        p_entity_id      in number,
        p_meddra_version in number,
        p_language_code  in varchar2
    );

    procedure delete_from_meddra_seq_load (
        p_entity_id      in number,
        p_meddra_version in number,
        p_language_code  in varchar2
    );

    procedure delete_from_meddra (
        p_entity_id      in number,
        p_meddra_version in number,
        p_language_code  in varchar2
    );

    procedure delete_from_meddra_seq (
        p_entity_id      in number,
        p_meddra_version in number,
        p_language_code  in varchar2
    );

    procedure roll_forward_missing_data;

    procedure update_lang_code (
        p_old_code in varchar2,
        p_new_code in varchar2
    );

    procedure capture_counts;

    procedure export_counts;

    procedure do_count_report;

    procedure override_load_version (
        p_version in number,
        p_lang    in varchar2
    );

    procedure set_primary_parent;

    procedure build_meddra_full;

    procedure build_meddra_tree;

    procedure apply_gender_specific_flag;

    procedure apply_serious_flag;

    procedure apply_meddra_to_snomed_map;

    procedure create_smq_collections;
   --PROCEDURE CREATE_SMQ_COLLECTIONS_FAST;
    procedure do_no_idx_all;

    procedure do_idx_all;

    procedure do_idx_refresh;

    procedure do_idx_drop_and_rebuild;

    procedure truncate_load_seq_tables;

    procedure truncate_load_smq_tables;

    procedure truncate_load_tables;

    procedure truncate_live_seq_tables;

    procedure truncate_live_smq_tables;

    procedure truncate_live_tables;

    procedure truncate_derived_tables;

    procedure truncate_all_tables;   -- Careful!
    procedure analyze_all (
        p_percentage in number
    );

    procedure analyze_all;

    procedure do_load;

    procedure do_load_seq;

    procedure do_load_smq;

    procedure do_load_one (
        p_full_clean in boolean
    );

    procedure do_load_synonyms;

    procedure do_load_serious_terms;

    procedure do_load_snomed_map;

    procedure do_releases_loaded;
   --PROCEDURE GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML (p_Version IN NUMBER, p_Language IN VARCHAR2, p_Include_LLT IN NUMBER, p_Tenant_ID IN NUMBER);
   --PROCEDURE GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML (p_Version IN NUMBER, p_Language IN VARCHAR2, p_Tenant_ID IN NUMBER);
   --PROCEDURE GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML_SHORT (p_Version IN NUMBER, p_Language IN VARCHAR2, p_Include_LLT IN NUMBER, p_Tenant_ID IN NUMBER);
   --PROCEDURE GOM_MEDDRA_BROWSER_REFRESH_DICTIONARY_HTML_SHORT (p_Version IN NUMBER, p_Language IN VARCHAR2, p_Tenant_ID IN NUMBER);
    procedure refresh_ui;

   -- Debugging only - comment out
   --PROCEDURE GENERATE_SIMPLIFIED_TERMS (p_MedDRA_Version IN NUMBER, p_Language_Code IN VARCHAR2);
   --PROCEDURE GENERATE_SIMPLIFIED_TERMS (p_MedDRA_Version IN NUMBER);
   --PROCEDURE GENERATE_SIMPLIFIED_TERMS;
    function get_summary_report return clob;

    function get_peek_report return clob;

    procedure delete_smq_collections;

    procedure delete_dups_load;

    procedure clean_incomplete_load;

    procedure clean_loaded_from_load;

    procedure clean_loaded_seq_from_load;

    procedure clean_loaded_smq_from_load;

    procedure clean_release_load;

   -- For special ad-hoc use
    procedure do_all_special;

    procedure do_all_special_background;

    procedure stop_scheduled_job_special;

    procedure do_send_report_mail;

   -- Do all
    procedure do_all (
        p_full_clean in boolean
    );

    procedure do_all;

    procedure do_all_background;

    procedure do_seq;

    procedure do_smq;

    procedure stop_scheduled_job;

    procedure set_defaults;

end meddra_load_root;
/

