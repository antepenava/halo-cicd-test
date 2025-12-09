-- liquibase formatted sql
-- changeset HALODB:1764325191902 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\mpd_pi_sp_bulk.sql
-- sqlcl_snapshot src/database/halodb/package_specs/mpd_pi_sp_bulk.sql:null:93e7a9a1959a49f8b1d2b9320f5224fac2633e12:create

create or replace package halodb.mpd_pi_sp_bulk is
/******************************************************************************
   NAME:       MPD_PI_SP_BULK
   PURPOSE:    Build the Scientific Product, and Product Index tables
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.8        2024/10/17  lomaxd     28. HLP-8841: Make name variations multilingual.
   2.7        2024/04/09  lomaxd     27. HLP-8669: Rework long string indexes to use SUBSTR to avoid Key too long error.
   2.6        2024/02/27  lomaxd     26. Added DO_CIDX_MPD_PI + DO_CIDX_MPD_PI_MISSPELLING.  Moved DO_IDX_MPD_PI_CTX_REFRESH here.
   2.5        2023/12/19  lomaxd     25. Removed INIT_ROOT_DEFAULTS.
   2.4        2023/11/27  lomaxd     24. Added k_SEQUENCE_CACHE.
   2.3        2023/11/13  lomaxd     23. Use new NVT constants.
   2.2        2023/11/10  lomaxd     22. Moved SET_DEFAULTS config delegation to single version (HALO.MPD_PI_SP PKG).
   2.1        2023/10/13  lomaxd     21. Added INIT_MPD_NAME_VARIATION_TYPES + INIT_MPD_PI_COMBINATIONS + COPY_MPD_PI_COMBINATIONS.
   2.0        2023/09/26  lomaxd     20. ProHalo version - refactored.
   1.3        2023/09/04  lomaxd     19. Created procedures for delegated configuration.
   1.2        2023/08/13  lomaxd     18. Sorted out Index drop/create procedures.  Split into Medicines + Devices.
   1.18       2023/08/09  lomaxd     17. Split TRUNCATE_ALL to delegated specific TRUNCATE_MEDICINES + TRUNCATE_DEVICES.
   1.17       2023/08/09  lomaxd     16. Added Stability check user-defined exception.
   1.16       2023/07/06  lomaxd     15. Made procedures public: BUILD_MPD_PI_LINK_MP + BUILD_MPD_SP_LINK_PI, for fixing links in MHRA Val.
   1.15       2023/07/03  lomaxd     14. Increased Max. Ingredient Threshold for SP build, to 100.
   1.14       2023/07/02  lomaxd     13. Added DO_SUMMARY_REPORTS_MAIL.
   1.13       2023/06/29  lomaxd     12. Changed visible UoM delimiter to space.
   1.12       2023/06/27  lomaxd     11. Added DO_IDX_MPD_PI.
   1.11       2023/06/14  lomaxd     10. Added k_Strength_UoM_delimiter_name constant.
   1.10       2023/06/14  lomaxd     9. Make REPAIR_PI + REPAIR_SP private, and add REPAIR_ALL.
   1.07       2023/06/07  lomaxd     8. Added TRUNCATE_ALL overload, to leave constraints disabled.
   1.06       2023/06/05  lomaxd     7. Added REPAIR_SP.
   1.05       2023/05/28  lomaxd     6. Added REPAIR_PI.
   1.04       2023/05/11  lomaxd     5. Added more granular control constants.
   1.03       2023/04/27  lomaxd     4. HLP-4725: Added delimiter constant for Strength/UoM
   1.02       2023/04/19  lomaxd     3. Added hash timeout constant
   1.01       2023/03/12  lomaxd     2. Renamed Inspecific to Unspecific
   1.0        2022/10/09  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'MPD';
    k_package_name constant varchar2(50 char) := 'MPD_PI_SP_BULK';

   -- Email
    k_email_sender constant varchar2(50 char) := 'support@insife.com';
   --k_EMAIL_RECIPIENT              CONSTANT VARCHAR2 (50 CHAR) := 'David.Lomax@insife.com';
    k_email_recipient constant varchar2(50 char) := 'db-support-group@insife.com';   -- Don't use alarms@insife.com

   -- Scheduled job details
    k_job_name constant varchar2(50 char) := 'JOB_MPD_PI_SP';
    k_job_name_special constant varchar2(50 char) := 'JOB_MPD_PI_SP_SPECIAL';
    k_job_str constant varchar2(2000 char) := 'MPD_PI_SP_BULK.DO_ALL;';
    k_job_str_special constant varchar2(2000 char) := 'MPD_PI_SP_BULK.DO_ALL_SPECIAL;';
   
   -- Control
    k_analyze_tables constant boolean := true;
    k_sequence_cache constant boolean := true;
    k_do_mpd_indexes constant boolean := true;
    k_repair_pi constant boolean := false;
    k_repair_after_pi constant boolean := true;
    k_do_data_cleaning constant boolean := true;
    k_do_stability_checks constant boolean := true;
    k_do_wipe_pisp constant boolean := true;
    k_prefer_truncate constant boolean := true;
    k_generate_simhashes constant boolean := false;
    k_refresh_flattened_views constant boolean := false;
    k_use_substr_indexes constant boolean := false;   -- Should be FALSE.  Only needed if extended data types disabled and you get key length > block size error.

   -- Others
    k_default_owner_id constant number := 1;
    k_default_lang_code constant varchar2(5 char) := halo.mpd_pi_sp.k_default_lang_code;
    k_max_ing_count_for_sps constant number := 100;  -- Was 30.  Most Ings is 67.
    k_hashing_timebox_hrs constant number := 10 / 60;   -- 10 mins whilst in testing period
    k_strength_uom_delimiter constant varchar2(5 char) := halo.mpd_pi_sp.k_strength_uom_delimiter;   -- Comma or Period should not be used because of US/EU number formats.
    k_strength_uom_delimiter_name constant varchar2(5 char) := halo.mpd_pi_sp.k_strength_uom_delimiter_name;   -- Character(s) between Strength Value and UoM in Scientific Names (for display).  Comma or Period should not be used because of US/EU number formats.

   -- IMPORTED CONSTANTS FOR PERFORMANCE

   -- NAME VARIATION TYPES defined in MPD_PI_SP (single)

   -- Substance Name Types
   -- VW_LK_MPD_SUB_NAME_TYPE             
    k_snt_unknown_id constant number := halo.mpd_lookups.k_snt_unknown_id;
    k_snt_unknown_txt constant varchar2(20 char) := halo.mpd_lookups.k_snt_unknown_txt;
    k_snt_preferred_id constant number := halo.mpd_lookups.k_snt_preferred_id;
    k_snt_preferred_txt constant varchar2(20 char) := halo.mpd_lookups.k_snt_preferred_txt;
    k_snt_preferred_code constant varchar2(60 char) := halo.mpd_lookups.k_snt_preferred_code;
    k_snt_alternate_id constant number := halo.mpd_lookups.k_snt_alternate_id;
    k_snt_alternate_txt constant varchar2(20 char) := halo.mpd_lookups.k_snt_alternate_txt;
    k_snt_alternate_code constant varchar2(60 char) := halo.mpd_lookups.k_snt_alternate_code;
    k_snt_alias_id constant number := halo.mpd_lookups.k_snt_alias_id;
    k_snt_alias_txt constant varchar2(20 char) := halo.mpd_lookups.k_snt_alias_txt;
    k_snt_alias_code constant varchar2(60 char) := halo.mpd_lookups.k_snt_alias_code;
    k_snt_translation_id constant number := halo.mpd_lookups.k_snt_translation_id;
    k_snt_translation_txt constant varchar2(20 char) := halo.mpd_lookups.k_snt_translation_txt;
    k_snt_translation_code constant varchar2(60 char) := halo.mpd_lookups.k_snt_translation_code;
    k_snt_misspelling_id constant number := halo.mpd_lookups.k_snt_misspelling_id;
    k_snt_misspelling_txt constant varchar2(20 char) := halo.mpd_lookups.k_snt_misspelling_txt;
    k_snt_misspelling_code constant varchar2(60 char) := halo.mpd_lookups.k_snt_misspelling_code;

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

   -- Halo GOM_LV lookup codes
    k_gom_lv_ref_id_uom constant number := halo.mpd_lookups.k_gom_lv_ref_id_uom;
    k_gom_lv_ref_id_con_type constant number := halo.mpd_lookups.k_gom_lv_ref_id_con_type;
    k_gom_lv_ref_id_pi_nvt constant number := halo.mpd_lookups.k_gom_lv_ref_id_pi_nvt;

   -- Exception handling
    ex_entity_exists exception;
    ex_stabilitty_check exception;
    ex_skip_block exception;
    ex_abort exception;
    pragma exception_init ( ex_entity_exists, -20001 );
    pragma exception_init ( ex_stabilitty_check, -20002 );
    pragma exception_init ( ex_skip_block, -20003 );
    pragma exception_init ( ex_abort, -20004 );
    k_ex_entity_exists constant number := -20001;
    k_ex_stabilitty_check constant number := -20002;
    k_ex_skip_block constant number := -20003;
    k_ex_abort constant number := -20004;

   -- Helper/Util procs
    procedure recompile_me;

   -- PI Combinations matrix only
    procedure init_mpd_pi_combinations (
        p_entity_id in number
    );

    procedure copy_mpd_pi_combinations (
        p_from_entity_id in number,
        p_to_entity_id   in number
    );

   -- Fixy stuff
    procedure align_seqs;

    procedure clean_orgs;

    procedure build_pi_link_mp_all;

    procedure build_sp_link_pi_all;

    procedure performance_fixes_before;

    procedure performance_fixes_after;

   -- Indexes (DROP)
    procedure drop_all_indexes_medicines;

    procedure drop_all_indexes_device;

    procedure drop_all_indexes;

   -- Indexes (Create)
    procedure do_idx_mpd_pi;

    procedure do_cidx_mpd_pi;

    procedure do_cidx_mpd_pi_misspelling;

    procedure do_idx_mpd_mp_pp_sp_tmp;

    procedure do_idx_mpd_pi_ctx_refresh;

    procedure do_indexes_medicines;

    procedure do_indexes_devices;

    procedure do_all_indexes;

   -- Truncate
    procedure truncate_medicines (
        p_reenable_constraints in boolean
    );

    procedure truncate_devices (
        p_reenable_constraints in boolean
    );

    procedure truncate_all (
        p_reenable_constraints in boolean
    );

    procedure truncate_all;

   -- Batch build
   --FUNCTION BUILD_PI_PARENT_REF_F (p_Parent_NVT_ID IN NUMBER, p_Child_NVT_ID IN NUMBER, p_Entity_ID IN NUMBER) RETURN NUMBER;
    procedure build_pi_sub_grp;

    procedure build_pi;

    procedure build_pi_unspecific_terms;

    procedure build_pi_mpids;

    procedure build_pi_phpids;

    procedure build_pi_auth_num;

    procedure build_pi_auth_num_country;

    procedure build_pi_license;

    procedure build_pi_combinations;

    procedure build_sp;

    procedure repair_sp;

    procedure repair_pi;

    procedure repair_all;
   --PROCEDURE WIPE;

   -- Standard build job
    procedure do_all;

    procedure do_all_background;

   -- For special ad-hoc use
    procedure do_all_special;

    procedure do_all_special_background;

    procedure stop_scheduled_job;

    procedure stop_scheduled_job_special;

    procedure do_summary_reports_mail;

   -- Testing only
    procedure do_summary_mail (
        p_start_date in timestamp,
        p_end_date   in timestamp,
        p_succeeded  in number,
        p_run_type   in varchar2
    );

end mpd_pi_sp_bulk;
/

