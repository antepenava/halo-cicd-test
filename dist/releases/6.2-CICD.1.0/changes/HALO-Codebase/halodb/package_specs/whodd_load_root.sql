-- liquibase formatted sql
-- changeset HALODB:1764325192389 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\whodd_load_root.sql
-- sqlcl_snapshot src/database/halodb/package_specs/whodd_load_root.sql:null:a02785a8979a4521644e35fb30c488b7bd7fcb55:create

create or replace package halodb.whodd_load_root is
/******************************************************************************
   NAME:       WHODD_LOAD
   PURPOSE:    Import WHO Drug Dictionary from load tables
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   3.3        2025/09/23  lomaxd     25. Set config defaults to enable all IAR scenarios.
   3.2        2025/08/07  lomaxd     24. Added flag to turn off disabling the Scheduler.
   3.1        2025/07/22  lomaxd     23. Update to DELETE/INSERT instead of MERGE, for performance.
   3.01       2025/07/14  lomaxd     22. Made some index procedures public for testing.
   3.0        2025/05/08  lomaxd     21. HLP-12931: New job launching procedures to start Link KR / SDG / CRT JP separately.  Major release.
   2.5        2025/03/27  lomaxd     20. HLP-12932: Made procedures public for SDG Collection rebuilds.
   2.41       2025/02/12  lomaxd     19. HLP-12377: Create Halo collections from WHODD SDGs.
   2.4        2025/01/08  lomaxd     18. HLP-11695: Added DO_ATC_DDD for ATC DDD.
   2.3        2024/09/02  lomaxd     17. HLP-9732: Added dictionary count checks.
   2.2        2024/07/15  lomaxd     16. HLP-9745: Added DO_IDF_JP procedure for loading IDF JP separately.
   2.1        2024/07/08  lomaxd     15. PROCESS_WHODD_C_SCI_PRD.
   2.0        2024/03/21  lomaxd     14. Fix delimiter to be consistent.  Semicolon-space.
   1.9        2024/03/18  lomaxd     13. Renamed Load KR Link to Import (into MPD).
   1.81       2024/02/28  lomaxd     12. Added list delimiter.
   1.8        2024/02/09  lomaxd     11. Added special job running procedures.
   1.7        2024/01/19  lomaxd     10. Added load from staging and delete procedures.
   1.6        2023/12/01  lomaxd     9. Added STOP_JOB.
   1.5        2023/11/29  lomaxd     8. Added individual import procedures for testing/debugging.
   1.4        2023/06/29  lomaxd     7. Added separate truncates for WHODOD B, C, _LOAD and main tables.  Added FIX_UNUSABLE_INDEXES.
   1.31       2023/05/24  lomaxd     6. Added DO_KOREA_LINK, so it can be uploaded separately.
   1.3        2023/05/08  lomaxd     5. Updated for multilingual version load.  Added Email constants.
   1.2        2023/03/20  lomaxd     4. Updated for fresh WHO 2023 load.
   1.12       2022/10/03  lomaxd     3. Add control flag k_ORG_X_ORG_PERMS_TO_SELF
   1.1        2022/10/03  lomaxd     2. Added control for Permissions
   1.0        2022/06/23  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'REFERENTIALS';
    k_package_name constant varchar2(50 char) := 'WHODD_LOAD_ROOT';
                                         
   -- Email                              
    k_email_sender constant varchar2(50 char) := 'support@insife.com';
   --k_EMAIL_RECIPIENT                     CONSTANT VARCHAR2 (50 CHAR) := 'David.Lomax@insife.com';
    k_email_recipient_failed constant varchar2(4000 char) := 'database.alarms@insife.com';
    k_email_recipient_succeeded constant varchar2(4000 char) := 'db-support-group@insife.com';
                                         
   -- Scheduled job details              
    k_job_name constant varchar2(128 char) := 'JOB_WHODD_LOAD';
    k_job_name_special constant varchar2(128 char) := 'JOB_WHODD_LOAD_SPECIAL';
    k_job_name_link_kr constant varchar2(128 char) := 'JOB_WHODD_LOAD_LINK_KR';
    k_job_name_sdg constant varchar2(128 char) := 'JOB_WHODD_LOAD_SDG';
    k_job_name_crt_jp constant varchar2(128 char) := 'JOB_WHODD_LOAD_CRT_JP';
    k_job_str constant varchar2(2000 char) := 'WHODD_LOAD_ROOT.DO_ALL;';
    k_job_str_special constant varchar2(2000 char) := 'WHODD_LOAD_ROOT.DO_ALL_SPECIAL;';
    k_job_str_link_kr constant varchar2(2000 char) := 'WHODD_LOAD_ROOT.DO_LINK_KR;';
    k_job_str_sdg constant varchar2(2000 char) := 'WHODD_LOAD_ROOT.DO_SDG;';
    k_job_str_crt_jp constant varchar2(2000 char) := 'WHODD_LOAD_ROOT.DO_CRT_JP;';
                                         
   -- Sources                            
    k_src_slc_who constant varchar2(60 char) := 'WHODD';
    k_src_slc_who_kr_link constant varchar2(60 char) := 'WHODD KOREA-LINK';
    k_src_slc_idf constant varchar2(60 char) := 'IDF';

   -- Organisations
    k_org_slc_who constant varchar2(60 char) := 'WHO';

   -- Preferences
    k_clean_load_tables constant boolean := true;
    k_dedup_load_tables constant boolean := true;
    k_delete_whodd_from_mpd constant boolean := false;
    k_delete_preloaded_from_load_tables constant boolean := false;
    k_delete_loaded_from_load_tables constant boolean := true;
    k_replace_not_merge constant boolean := false;   -- If set to TRUE, data is deleted and INSERTED.  If FALSE, a MERGE is performed.
    k_truncate_whodd_load_tables constant boolean := false;
    k_truncate_whodd_tables constant boolean := false;
    k_use_delete_logs_for_truncate constant boolean := false;
    k_skip_truncate_for_whodd_c_full constant boolean := false;   -- Should be FALSE for a full load
    k_import_to_mpd constant boolean := false;
    k_org_x_org_perms_to_self constant boolean := true;
    k_org_x_org_perms_to_root constant boolean := false;
    k_analyze_tables constant boolean := true;
    k_fix_multibyte_corruption constant boolean := false;
    k_create_halo_collections_for_sdgs constant boolean := true;   -- Novartis want this
    k_debug_mode constant boolean := true;   -- Raise exception and skip summary mail
    k_overwrite_cd_by_default constant boolean := true;   -- FALSE for Prod, TRUE for development and testing table comparisons.
    k_update_config_for_new_dict_version constant boolean := true;
    k_disable_scheduler constant boolean := true;
    k_max_title_length constant number := 2000;
    k_max_sci_prd_ings constant number := 30;
    k_refid_dic_counts constant number := 911;   -- GOM_LV REFID of Language list.
    k_refid_dic_system constant varchar2(100 char) := 'WHODD';   -- GOM_LV Dictionary reference.
    k_default_entity_id constant number := 1;
    k_default_owner_org_id constant number := 1;
    k_default_language constant varchar2(5 char) := 'EN';
    k_created_by constant varchar2(60 char) := 'WHODD';
    k_list_delimiter constant varchar2(5 char) := '; ';
    k_tablespace_name_mpd constant varchar2(32 char) := 'TS_HALO_MPD';
    k_tablespace_name_core constant varchar2(32 char) := 'USERS';
    k_delta_table_suffix constant varchar2(20 char) := '_CD';

   -- System config keys
   --k_CONFIG_PARAMETER_WHODD              CONSTANT VARCHAR2(2000 CHAR) := 'WHODD';                                      -- The Parameter used for the system configuration relating to WHODD 
    k_config_key_whodd_org constant varchar2(60 char) := 'WHODDORG';

   -- IMPORTED CONSTANTS FOR PERFORMANCE

   -- Product/Substance Term Types
   -- VW_LK_MPD_TERM_TYPE
    k_tt_unknown_id constant number := halo.mpd_lookups.k_tt_unknown_id;
    k_tt_unknown_txt constant varchar2(20 char) := halo.mpd_lookups.k_tt_unknown_txt;
    k_tt_unknown_code constant varchar2(60 char) := halo.mpd_lookups.k_tt_unknown_code;
    k_tt_development_id constant number := halo.mpd_lookups.k_tt_development_id;
    k_tt_development_txt constant varchar2(20 char) := halo.mpd_lookups.k_tt_development_txt;
    k_tt_development_code constant varchar2(60 char) := halo.mpd_lookups.k_tt_development_code;
    k_tt_proposed_id constant number := halo.mpd_lookups.k_tt_proposed_id;
    k_tt_proposed_txt constant varchar2(20 char) := halo.mpd_lookups.k_tt_proposed_txt;
    k_tt_proposed_code constant varchar2(60 char) := halo.mpd_lookups.k_tt_proposed_code;
    k_tt_standard_id constant number := halo.mpd_lookups.k_tt_standard_id;
    k_tt_standard_txt constant varchar2(20 char) := halo.mpd_lookups.k_tt_standard_txt;
    k_tt_standard_code constant varchar2(60 char) := halo.mpd_lookups.k_tt_standard_code;
    k_tt_user_id constant number := halo.mpd_lookups.k_tt_user_id;
    k_tt_user_txt constant varchar2(20 char) := halo.mpd_lookups.k_tt_user_txt;
    k_tt_user_code constant varchar2(60 char) := halo.mpd_lookups.k_tt_user_code;
    k_tt_global_id constant number := halo.mpd_lookups.k_tt_global_id;
    k_tt_global_txt constant varchar2(20 char) := halo.mpd_lookups.k_tt_global_txt;
    k_tt_global_code constant varchar2(60 char) := halo.mpd_lookups.k_tt_global_code;

   -- Product/Substance Authorisation Types
   -- VW_LK_MPD_TERM_TYPE
    k_at_unknown_id constant number := halo.mpd_lookups.k_at_unknown_id;
    k_at_unknown_txt constant varchar2(20 char) := halo.mpd_lookups.k_at_unknown_txt;
    k_at_unknown_code constant varchar2(60 char) := halo.mpd_lookups.k_at_unknown_code;
    k_at_investigational_id constant number := halo.mpd_lookups.k_at_investigational_id;
    k_at_investigational_txt constant varchar2(20 char) := halo.mpd_lookups.k_at_investigational_txt;
    k_at_investigational_code constant varchar2(60 char) := halo.mpd_lookups.k_at_investigational_code;
    k_at_proposed_id constant number := halo.mpd_lookups.k_at_proposed_id;
    k_at_proposed_txt constant varchar2(20 char) := halo.mpd_lookups.k_at_proposed_txt;
    k_at_proposed_code constant varchar2(60 char) := halo.mpd_lookups.k_at_proposed_code;
    k_at_authorised_id constant number := halo.mpd_lookups.k_at_authorised_id;
    k_at_authorised_txt constant varchar2(20 char) := halo.mpd_lookups.k_at_authorised_txt;
    k_at_authorised_code constant varchar2(60 char) := halo.mpd_lookups.k_at_authorised_code;
    k_at_user_id constant number := halo.mpd_lookups.k_at_user_id;
    k_at_user_txt constant varchar2(20 char) := halo.mpd_lookups.k_at_user_txt;
    k_at_user_code constant varchar2(60 char) := halo.mpd_lookups.k_at_user_code;
    k_at_global_id constant number := halo.mpd_lookups.k_at_global_id;
    k_at_global_txt constant varchar2(20 char) := halo.mpd_lookups.k_at_global_txt;
    k_at_global_code constant varchar2(60 char) := halo.mpd_lookups.k_at_global_code;
   
   -- Product Types
   -- VW_LK_MPD_PRODUCT_TYPE
    k_product_type_unknown_id constant number := halo.mpd_lookups.k_product_type_unknown_id;
    k_product_type_unknown_txt constant varchar2(60 char) := halo.mpd_lookups.k_product_type_unknown_txt;           -- -0   Unknown
    k_product_type_medicine_id constant number := halo.mpd_lookups.k_product_type_medicine_id;
    k_product_type_medicine_txt constant varchar2(60 char) := halo.mpd_lookups.k_product_type_medicine_txt;          --  001 Medicinal product / Drug / Scientific Product / Substance
    k_product_type_herbal_id constant number := halo.mpd_lookups.k_product_type_herbal_id;
    k_product_type_herbal_txt constant varchar2(60 char) := halo.mpd_lookups.k_product_type_herbal_txt;            --  002 Herbal remedy
    k_product_type_vaccine_id constant number := halo.mpd_lookups.k_product_type_vaccine_id;
    k_product_type_vaccine_txt constant varchar2(60 char) := halo.mpd_lookups.k_product_type_vaccine_txt;           --  003 Vaccine
    k_product_type_homeopathic_id constant number := halo.mpd_lookups.k_product_type_homeopathic_id;
    k_product_type_homeopathic_txt constant varchar2(60 char) := halo.mpd_lookups.k_product_type_homeopathic_txt;       --  005 Homeopathic remedy
    k_product_type_dietary_supp_id constant number := halo.mpd_lookups.k_product_type_dietary_supp_id;
    k_product_type_dietary_supp_txt constant varchar2(60 char) := halo.mpd_lookups.k_product_type_dietary_supp_txt;      --  006 Dietary supplement
    k_product_type_radio_id constant number := halo.mpd_lookups.k_product_type_radio_id;
    k_product_type_radio_txt constant varchar2(60 char) := halo.mpd_lookups.k_product_type_radio_txt;             --  007 Radio-pharmaceutical
    k_product_type_blood_prd_id constant number := halo.mpd_lookups.k_product_type_blood_prd_id;
    k_product_type_blood_prd_txt constant varchar2(60 char) := halo.mpd_lookups.k_product_type_blood_prd_txt;         --  008 Blood product
    k_product_type_diag_agent_id constant number := halo.mpd_lookups.k_product_type_diag_agent_id;
    k_product_type_diag_agent_txt constant varchar2(60 char) := halo.mpd_lookups.k_product_type_diag_agent_txt;        --  009 Diagnostic agent
    k_product_type_trad_med_id constant number := halo.mpd_lookups.k_product_type_trad_med_id;
    k_product_type_trad_med_txt constant varchar2(60 char) := halo.mpd_lookups.k_product_type_trad_med_txt;          --  010 Traditional Medicine
    k_product_type_med_with_herbal_id constant number := halo.mpd_lookups.k_product_type_med_with_herbal_id;
    k_product_type_med_with_herbal_txt constant varchar2(60 char) := halo.mpd_lookups.k_product_type_med_with_herbal_txt;   --  011 Medicinal product with herbal
    k_product_type_cosmetic_id constant number := halo.mpd_lookups.k_product_type_cosmetic_id;
    k_product_type_cosmetic_txt constant varchar2(60 char) := halo.mpd_lookups.k_product_type_cosmetic_txt;          --  015 Cosmetic
    k_product_type_device_id constant number := halo.mpd_lookups.k_product_type_device_id;
    k_product_type_device_txt constant varchar2(60 char) := halo.mpd_lookups.k_product_type_device_txt;            --  020 Devices
    k_product_type_med_with_device_id constant number := halo.mpd_lookups.k_product_type_med_with_device_id;
    k_product_type_med_with_device_txt constant varchar2(60 char) := halo.mpd_lookups.k_product_type_med_with_device_txt;   --  021 Combined Medicinal Products + Devices
    k_product_type_counterfeit_id constant number := halo.mpd_lookups.k_product_type_counterfeit_id;
    k_product_type_counterfeit_txt constant varchar2(60 char) := halo.mpd_lookups.k_product_type_counterfeit_txt;       --  040 Counterfeits?
    k_product_type_efag_id constant number := halo.mpd_lookups.k_product_type_efag_id;
    k_product_type_efag_txt constant varchar2(60 char) := halo.mpd_lookups.k_product_type_efag_txt;              --  050 E-Cigarettes

   -- Ingredient Role Types
   -- VW_LK_MPD_INGREDIENT_ROLE                                                                            
    k_irt_unknown_id constant number := halo.mpd_lookups.k_irt_unknown_id;
    k_irt_unknown_code constant varchar2(10 char) := halo.mpd_lookups.k_irt_unknown_code;
    k_irt_active_id constant number := halo.mpd_lookups.k_irt_active_id;
    k_irt_active_code constant varchar2(10 char) := halo.mpd_lookups.k_irt_active_code;
    k_irt_excipient_id constant number := halo.mpd_lookups.k_irt_excipient_id;
    k_irt_excipient_code constant varchar2(10 char) := halo.mpd_lookups.k_irt_excipient_code;
    k_irt_adjuvant_id constant number := halo.mpd_lookups.k_irt_adjuvant_id;
    k_irt_adjuvant_code constant varchar2(10 char) := halo.mpd_lookups.k_irt_adjuvant_code;   

   -- Public Helpers
    function get_version_col (
        p_table_name in varchar2
    ) return varchar2;

    function get_short_version_col (
        p_table_name in varchar2
    ) return varchar2;
   
   -- Count reports
    procedure log_who_load_tbls_rec_count;

    procedure log_who_tbls_rec_count;

    procedure log_tgt_tbls_rec_count;

    procedure do_all_counts;

    procedure capture_counts;

    procedure export_counts;

    procedure do_count_report;

    procedure fix_unusable_indexes;

    procedure dedup_sdg_load_tables;

   -- Load from Staging
    procedure load_whodd_b_from_staging;

    procedure load_whodd_b_link_kr_from_staging;

    procedure load_whodd_c_from_staging;

    procedure load_whodd_c_link_kr_from_staging;
   --PROCEDURE LOAD_WHODD_C_NAMES_ZH_FROM_STAGING;
    procedure load_whodd_sdg_from_staging;

    procedure load_crt_jp_from_staging;

    procedure load_idf_from_staging;

    procedure process_idf;

    procedure process_whodd_c_sci_prd;

   -- Delete from Staging
    procedure delete_loaded_from_whodd_b_load_tables;

    procedure delete_loaded_from_whodd_b_kr_link_load_tables;

    procedure delete_loaded_from_whodd_c_load_tables;

    procedure delete_loaded_from_whodd_c_kr_link_load_tables;

    procedure delete_loaded_from_whodd_sdg_load_tables;

   -- Truncates: Load tables
    procedure truncate_whodd_b_load_tables;

    procedure truncate_whodd_b_link_kr_load_tables;

    procedure truncate_whodd_c_load_tables;

    procedure truncate_whodd_c_link_kr_load_tables;

    procedure truncate_crt_jp_load_tables;

    procedure truncate_whodd_load_tables;

    procedure truncate_idf_load_tables;

   -- Truncates: Live tables
    procedure truncate_whodd_b_live_tables;

    procedure truncate_whodd_b_link_kr_live_tables;

    procedure truncate_whodd_c_live_tables;

    procedure truncate_whodd_c_link_kr_live_tables;

    procedure truncate_crt_jp_live_tables;

    procedure truncate_whodd_live_tables;

    procedure truncate_idf_live_tables;

   -- Truncate all wrappers
    procedure truncate_all_whodd_tables;

    procedure truncate_all_whodd_b_tables;

    procedure truncate_all_whodd_b_link_kr_tables;

    procedure truncate_all_whodd_c_tables;

    procedure truncate_all_whodd_c_link_kr_tables;

    procedure truncate_all_whodd_link_kr_tables;

    procedure truncate_all_whodd_sdg_tables;

    procedure truncate_all_crt_jp_tables;

   -- Individual import procedures [for testing]
    procedure create_sources;

    procedure register_whodd_wf;

    procedure register_whodd_dict_current_versions;

    procedure import_mpd_st_source;

    procedure import_organisations;

    procedure import_mpd_st_atc;

    procedure import_mpd_st_pharm_form;

    procedure import_mpd_substance;

    procedure import_mpd_mp;

    procedure import_mpd_mp_atc;

    procedure import_mpd_mp_name;

    procedure import_mpd_mp_mpid;

    procedure import_mpd_mp_license;

    procedure import_mpd_sub_grp_using_drug_record_num;

    procedure import_mpd_mp_group_from_sdg;

    procedure import_mpd_c_link_kr;

   -- Debugging / manual only
    procedure do_no_idx_all;

    procedure do_idx_whodd_b;

    procedure do_idx_whodd_c;

    procedure do_idx_whodd_c_full;

    procedure do_idx_whodd_sdg;

    procedure do_idx_whodd_crt_jp;

    procedure do_idx_idf_drug_combined;

    procedure do_idx_idf_drug_en;

    procedure do_idx_idf_drug_jp;

    procedure do_idx_idf_formulation;

    procedure do_idx_all;

    procedure do_idx_gom_collection_x_prd;

    procedure do_idx_whodd_cd;

    procedure delete_whodd_from_mpd;

   -- Do all
    procedure do_all;

    procedure do_all_special;

    procedure do_link_kr;

    procedure do_crt_jp;

    procedure do_sdg;

    procedure do_idf;

    procedure do_atc_ddd;

   -- Background launchers
    procedure do_all_background;

    procedure do_all_special_background;

    procedure do_link_kr_background;

    procedure do_sdg_background;

    procedure do_crt_jp_background;
   --PROCEDURE START_SCHEDULED_JOB;
   --PROCEDURE STOP_SCHEDULED_JOB;
    procedure do_summary_mail (
        p_start_date             in timestamp,
        p_end_date               in timestamp,
        p_succeeded              in number,
        p_run_type               in varchar2,
        p_include_counts_whodd   in boolean,
        p_include_counts_idf     in boolean,
        p_include_summary_report in boolean,
        p_include_peek_report    in boolean,
        p_load_report            in clob
    );

    procedure do_summary_mail;

    procedure recompile_me;

   -- Debugging only
    procedure import_all;

    procedure clean_collections;

    procedure delete_all_sdg_collections;

    procedure create_sdg_collections;

    procedure flatten_sdg_collections;

    procedure flatten_cdg_collections;

    procedure flatten_all_collections;

    procedure compare_table (
        p_table_name       in varchar2,
        p_pk1_col_name     in varchar2,
        p_pk2_col_name     in varchar2,
        p_pk3_col_name     in varchar2,
        p_pk4_col_name     in varchar2,
        p_version_col_name in varchar2,
        p_old_ver          in number,
        p_new_ver          in number,
        p_overwrite        in boolean
    );

    procedure compare_table (
        p_table_name       in varchar2,
        p_pk1_col_name     in varchar2,
        p_pk2_col_name     in varchar2,
        p_pk3_col_name     in varchar2,
        p_pk4_col_name     in varchar2,
        p_version_col_name in varchar2,
        p_old_ver          in number,
        p_new_ver          in number
    );

    procedure compare_whodd_b_tables (
        p_old_ver in number,
        p_new_ver in number
    );

    procedure compare_whodd_b_link_kr_tables (
        p_old_ver in number,
        p_new_ver in number
    );

    procedure compare_whodd_c_tables (
        p_old_ver in number,
        p_new_ver in number
    );

    procedure compare_whodd_c_link_kr_tables (
        p_old_ver in number,
        p_new_ver in number
    );

    procedure compare_whodd_c_crt_jp_tables (
        p_old_ver in number,
        p_new_ver in number
    );

    procedure compare_whodd_all_tables (
        p_old_ver in number,
        p_new_ver in number
    );

    procedure compare_whodd_all_tables;

    procedure set_config_defaults_iar;

end whodd_load_root;
/

