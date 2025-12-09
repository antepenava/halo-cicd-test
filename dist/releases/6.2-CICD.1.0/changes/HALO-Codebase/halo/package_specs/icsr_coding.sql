-- liquibase formatted sql
-- changeset HALO:1764324898854 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\icsr_coding.sql
-- sqlcl_snapshot src/database/halo/package_specs/icsr_coding.sql:null:1fd1a0fe99658aa10715a47fe3bcd6a21d8e64ad:create

create or replace package halo.icsr_coding is
/******************************************************************************
   NAME:       ICSR_CODING
   PURPOSE:    Code incoming ICSRs Drugs and Substances
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   6.4        2025/08/13  lomaxd     36. Added delegation procedure for adding Top Suggestion to Map from an asynchronous job.
   6.3        2025/06/27  lomaxd     35. HLP-13831: Rework WHODD coding to use Map, so that Misspellings apply globally and retrospectively.
   6.2        2024/12/03  lomaxd     34. Added k_CODING_IDF_JP_DIRECT.
   6.1        2024/12/02  lomaxd     33. Added GET_TARGET_PI_DESC, GET_TARGET_WHODD_DESC + GET_TARGET_IDF_DESC functions for Halo coded Drug/Substance display.
   6.0        2024/10/09  lomaxd     32. Added functions to report if Drug/Substance is coded.   Added IDF JP Direct Coding.
   5.81       2024/08/29  lomaxd     31. HLP-9411: Added WHODD Direct coding - added config constants.  Added CODE_ICSR_DRUG_SUB + CODE_ICSR_PRPD_SUB + CODE_ICSR_PTPD_SUB + RESET_ICSR_PRPD_SUB_CODING + RESET_ICSR_PTPD_SUB_CODING.
   5.8        2024/06/11  lomaxd     30. HLP-9411: Added WHODD Direct coding.
   5.7        2024/06/10  lomaxd     29. HLP-9242: Added PTPD/PRPD Drug Substance coding.
   5.6        2024/02/05  lomaxd     28. Added CALCULATE_METRICS.
   5.5        2024/02/05  lomaxd     27. Added Coding metrics config keys.
   5.4        2023/12/14  lomaxd     26. Removed old control constants; added comments to them all.
   5.3        2023/12/07  lomaxd     29. HLP-7115: Added configuration switches to disable WHODD Coding, to address performance when not required.  Added SET_DEFAULTS_LEO to enable for that client only.
   5.2        2023/11/13  lomaxd     28. UNCODE_MAP_SUBSTANCE + UNCODE_MAP_DRUG must be per map.
   5.1        2023/11/13  lomaxd     27. Consolidated and alphabetically sorted the configuration options. 
   5.0        2023/09/26  lomaxd     26. ProHalo 5.0 version - refactored.
   4.5        2023/08/11  lomaxd     25. Added UNCODE procedures.  Added RECODE_*_MAPS procedures.
   4.41       2023/08/11  lomaxd     24. Added overload for CODE_BY_REPORTED_TERM, with Recode flag (recode those already coded).
   4.4        2023/08/09  lomaxd     23. Moved SET_DEFAULT_CONFIG to ICSR_CODING_BULK.
   4.3        2023/07/31  lomaxd     22. Made Fuzzy Coding a proper thing!
   4.2        2023/07/12  lomaxd     21. Added FAST_CODE_SUB_BY_MISSPELLING + FAST_CODE_BY_MISSPELLING.
   4.1        2023/07/10  lomaxd     20. Added GET_MISSPELLING, and renamed GET_HALO_CODE to GET_SPECIFIC_HALO code helper functions.
   4.01       2023/06/27  lomaxd     19. Added p_Coding_Scope to CODE_ICSR_DRUG_DOSAGE.
   4.0        2023/06/27  lomaxd     18. Added GET_ICSR_REPORT_TYPE + GET_CODING_SCOPE.
   3.92       2023/06/15  lomaxd     17. Added GET_TARGET_MP_FROM_MAP + GET_TARGET_MP_FROM_MAP + GET_TARGET_SUB_FROM_MAP.
   3.91       2023/06/02  lomaxd     16. Added CLEAN_TERM + CLEAN_STRIP_TERM
   3.9        2023/05/19  lomaxd     15. Added batch processing / background job.
   3.8        2023/04/25  lomaxd     14. Added missing overload of GET_PI_NAME.
   3.7        2023/04/19  lomaxd     13. Added Get Top Suggestions functions.
   3.6        2023/02/22  lomaxd     12. HLP-3677: Add coding of Admin Routes and Pharm Forms (CODE_ICSR_DRUG_DOSAGE_BULK)
   3.5        2023/02/20  lomaxd     11. Moved MedDRA term coding of Events to MEDDRA_CODING package.
   3.4        2023/02/17  lomaxd     10. HLP-2330: Added Suppress Coding parameters for lookups.
   3.3        2023/02/14  lomaxd     9. HLP-3609: Populate missing Primary Reporter Country from Events if possible.
   3.2        2023/01/24  lomaxd     8. Added new MedDRA coding.
   3.1        2023/01/19  lomaxd     7. HLP-3271: Added reset coding procedures.
   3.0        2022/10/17  lomaxd     6. Split ICSR Coding single vs. bulk.
   2.2        2022/07/01  lomaxd     5. HLP-1661: Made CODE_ICSR_DRUG + CODE_ICSR_PARENT_DRUG + CODE_ICSR_PATIENT_DRUG public.
   2.1        2022/06/27  lomaxd     4. Added constant control flag k_Do_ICSR_Common_logic
   2.02       2022/06/24  lomaxd     3. HLP-1523 Updated WHO DD Constant for KR Link.
   2.01       2022/06/08  lomaxd     Fixed GIT corruption.
   2.0        2022/06/02  PSP        2. Added comapny product workflow ID parameter
   1.0        2021/08/12  lomaxd     1. Created this package
******************************************************************************/

   -- Workflow IDs
    k_company_product_wf_id constant number := 721;
    k_company_license_wf_id constant number := 801;  
                                    
   -- Logging                       
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'ICSR';
    k_package_name constant varchar2(50 char) := 'ICSR_CODING';
                                    
   -- Origin of ICSR Terms for coding                  
    k_origin_drug constant varchar2(50 char) := 'DRUG';
    k_origin_patient_past_drug constant varchar2(50 char) := 'PTPD';
    k_origin_parent_past_drug constant varchar2(50 char) := 'PRPD';
    k_origin_drug_substance constant varchar2(50 char) := 'DRUGSUB';
    k_origin_ptpd_substance constant varchar2(50 char) := 'PTPDSUB';
    k_origin_prpd_substance constant varchar2(50 char) := 'PRPDSUB';
                                    
   -- Substance Name types          
    k_snt_preferred constant number := 1;
    k_snt_alias constant number := 2;
    k_snt_translation constant number := 3;
    k_snt_misspelling constant number := 4;
                                    
   -- Other                         
    k_intensive_mon_flag_true constant number := 1;
    k_auth_proc_cap constant number := 1;
    k_gom_lv_ref_id_uom constant number := 513;
    k_default_language constant varchar2(10 char) := 'EN';
    k_lang_code_english constant varchar2(10 char) := 'EN';
    k_lang_code_jp_kana constant varchar2(10 char) := 'JA';
    k_lang_code_jp_kanji constant varchar2(10 char) := 'JK';
    k_lang_code_chinese constant varchar2(10 char) := 'ZH';
                                    
   -- Preferences                   
    k_always_recode_map constant boolean := true;    -- Set to TRUE normally.  Only set to FALSE to debug updating of map without recoding.
    k_translate_icsr constant boolean := false;   -- Set to FALSE normally.  Should be a configurable automator to be executed at a defined point in the process.
    k_non_word_chars constant varchar2(100 char) := '[,.:;''@#~!"£$%^&*\(\)]';

   -- Fuzzy coding prefs
    k_fuzzy_search constant boolean := false;   -- TODO: Make config!
    k_fuzzy_create_misspellings constant boolean := false;   -- TODO: Make config!
    k_fuzzy_min_confidence constant number := 0.5;
    k_fuzzy_misspelling_confidence constant number := 0.85;
    k_use_queue_for_top_suggestion constant boolean := true;

   -- Scheduled job details
    k_job_name constant varchar2(128 char) := 'JOB_ICSR_CODING_SPECIAL';
    k_job_str constant varchar2(2000 char) := 'ICSR_CODING.DO_SPECIAL;';

   -- Sources
    k_src_slc_who constant varchar2(60 char) := 'WHODD';
    k_src_slc_who_kr_link constant varchar2(60 char) := 'WHODD KOREA-LINK';

   -- Config Keys:  Centralised/shared here
   -- Keep list sorted alphabetically
    k_coding_icsr_drug_augment_substances constant varchar2(500 char) := 'CODING_ICSR_DRUG_AUGMENT_SUBSTANCES';                 -- Should ICSR Drug Coding add the coded Drug''s Ingredients as Substances in the report, if the Drug is not a specific Medicinal/Pharmaceutical Product? (TRUE/FALSE)  -- DKMA cant understand aggregate terms
    k_coding_icsr_drug_augment_substances_delete_first constant varchar2(500 char) := 'CODING_ICSR_DRUG_AUGMENT_SUBSTANCES_DELETE_FIRST'
    ;    -- Should ICSR Drug Coding first delete reported, uncoded Substances prior to augmenting them? (TRUE/FALSE)  -- DKMA dont want rogue Substances 
    k_coding_icsr_drug_augment_substances_even_for_mp constant varchar2(500 char) := 'CODING_ICSR_DRUG_AUGMENT_SUBSTANCES_EVEN_FOR_MP'
    ;     -- Should ICSR Drug Coding add the coded Drug''s Ingredients as Substances in the report; even if the Drug is a specific Medicinal/Pharmaceutical Product? (TRUE/FALSE)  -- DKMA always want the Substances
    k_coding_icsr_drug_blinded_terms constant varchar2(500 char) := 'CODING_ICSR_DRUG_BLINDED_TERMS';                      -- Which terms appearing in Drug names suggests it is blinded? (Pipe separated)  -- Blinded Terms
    k_coding_icsr_drug_direct_using_eu_name_part_fields constant varchar2(500 char) := 'CODING_ICSR_DRUG_DIRECT_USING_EU_NAME_PART_FIELDS'
    ;   -- Should ICSR Drug Coding code directly to an MP using the new EU Drug Name Part field extensions? (TRUE/FALSE)  -- Use EU Drug Name Part extensions
    k_coding_icsr_drug_lower constant varchar2(500 char) := 'CODING_ICSR_DRUG_LOWER';                              -- Should ICSR Drug Coding try to ''lower'' the coding level if the target term corresponds to a single unique Medicinal Product? (TRUE/FALSE)  -- Lower Drug Coding
    k_coding_icsr_drug_adm_by_source_slc constant varchar2(500 char) := 'CODING_ICSR_DRUG_ADM_BY_SOURCE_SLC';                  -- Should ICSR Drug Coding restrict the coding of Admin Routes by Source (E.g. EDQM)?  Specify the Source SENDER_LOCAL_CODE here.
    k_coding_icsr_drug_phf_by_source_slc constant varchar2(500 char) := 'CODING_ICSR_DRUG_PHF_BY_SOURCE_SLC';                  -- Should ICSR Drug Coding restrict the coding of Pharm Forms by Source (E.g. EDQM)?  Specify the Source SENDER_LOCAL_CODE here.
    k_coding_icsr_drug_report_type_ct_terms constant varchar2(500 char) := 'CODING_ICSR_DRUG_REPORT_TYPE_CT_TERMS';               -- Which terms appearing in Report Type (C.1.3) suggest it is a Study/Clinical-Trial? (Pipe separated)  -- Study/CT Terms
    k_coding_icsr_drug_set_drug_name_or constant varchar2(500 char) := 'CODING_ICSR_DRUG_SET_DRUG_NAME_OR';                   -- Should ICSR Drug Coding ''lock in'' coding to a specific Medicinal Product, by copying the MP Full Name into the ICSR Drug [Drug Name Override]? (TRUE/FALSE)  -- Lock-in / Copy Drug Name Override
    k_coding_icsr_drug_set_mpid_or constant varchar2(500 char) := 'CODING_ICSR_DRUG_SET_MPID_OR';                        -- Should ICSR Drug Coding ''lock in'' coding to a specific Medicinal Product, by copying the MPID into the ICSR Drug [MPID Target Override]? (TRUE/FALSE)  -- Lock-in / Copy MPID Override
    k_coding_icsr_drug_set_phpid_or constant varchar2(500 char) := 'CODING_ICSR_DRUG_SET_PHPID_OR';                       -- Should ICSR Drug Coding ''lock in'' coding to a specific Pharmaceutical Product, by copying the PhPID into the ICSR Drug [PhPID Target Override]? (TRUE/FALSE)  -- Lock-in / Copy PhPID Override
    k_coding_icsr_drug_substitute_misspellings constant varchar2(500 char) := 'CODING_ICSR_DRUG_SUBSTITUTE_MISSPELLINGS';            -- Should ICSR Drug Coding substitute misspellings for standard terms? (TRUE/FALSE)
    k_coding_icsr_drug_sub_set_subid_or constant varchar2(500 char) := 'CODING_ICSR_DRUG_SUB_SET_SUBID_OR';                   -- Should ICSR Drug Substance Coding ''lock in'' coding to a specific Substance, by copying the SUBID into the ICSR Drug Substance [SUBID Override]? (TRUE/FALSE)  -- Lock-in / Copy SUBID Target Override
    k_coding_icsr_drug_sub_set_sub_name_or constant varchar2(500 char) := 'CODING_ICSR_DRUG_SUB_SET_SUB_NAME_OR';                -- Should ICSR Drug Substance Coding ''lock in'' coding to a specific Substance, by copying the coded target Substance Name into the ICSR Drug Substance [Substance Name Override]? (TRUE/FALSE)  -- Lock-in / Copy Substance Name Override
    k_coding_icsr_drug_sub_via_drug_misspelling constant varchar2(500 char) := 'CODING_ICSR_DRUG_SUB_VIA_DRUG_MISSPELLING';           -- Should ICSR Drug Substance Coding use Drug Misspellings? (TRUE/FALSE)  -- Use Substance Misspellings for coding Drugs
    k_coding_icsr_drug_use_auth_num constant varchar2(500 char) := 'CODING_ICSR_DRUG_USE_AUTH_NUM';                       -- Should ICSR Drug Coding use the value in the reported Authorisation Number field ()? (TRUE/FALSE)
    k_coding_icsr_drug_use_reported_name_cn constant varchar2(500 char) := 'CODING_ICSR_DRUG_USE_REPORTED_NAME_CN';               -- Should ICSR Drug Coding use the value in the Drug Name China extension field (G.k.2.2.CN)? (TRUE/FALSE)
    k_coding_icsr_drug_use_scientific_product constant varchar2(500 char) := 'CODING_ICSR_DRUG_USE_SCIENTIFIC_PRODUCT';             -- Should ICSR Drug Coding build and use the Scientific Product from the reported child Substances (G.k.2.3.r.*)? (TRUE/FALSE)
    k_coding_icsr_drug_via_misspelling_phf constant varchar2(500 char) := 'CODING_ICSR_DRUG_VIA_MISSPELLING_PHF';                -- Should ICSR Drug Coding use a combination of a Misspelling for the Reported Drug in conjunction with the Reported Pharm Form? (TRUE/FALSE)  -- Use Misspelling with PhF
    k_coding_icsr_drug_via_misspelling_str constant varchar2(500 char) := 'CODING_ICSR_DRUG_VIA_MISSPELLING_STR';                -- Should ICSR Drug Coding use a combination of a Misspelling for the Reported Drug in conjunction with the Reported Strength? (TRUE/FALSE)  -- Use Misspelling with Str
    k_coding_icsr_drug_via_misspelling_str_phf constant varchar2(500 char) := 'CODING_ICSR_DRUG_VIA_MISSPELLING_STR_PHF';            -- Should ICSR Drug Coding use a combination of a Misspelling for the Reported Drug in conjunction with the Reported Strength + Pharm Form? (TRUE/FALSE)  -- Use Misspelling with Str + PhF
    k_coding_icsr_drug_via_sub_misspelling constant varchar2(500 char) := 'CODING_ICSR_DRUG_VIA_SUB_MISSPELLING';                -- Should ICSR Drug Coding use Substance Misspellings? (TRUE/FALSE)  -- Use Substance Misspellings for coding Drugs
    k_coding_icsr_event_recode_deprecated_meddra constant varchar2(500 char) := 'CODING_ICSR_EVENT_RECODE_DEPRECATED_MEDDRA';          -- Should ICSR Coding GOM_DEPRECATED_MEDDRA_LLT_RECODE to upversion/replace deprecated MedDRA terms (Desired by DKMA only)? (TRUE/FALSE)

    k_coding_via_whodd constant varchar2(500 char) := 'CODING_VIA_WHODD';                                    -- Should ICSR Drug Coding use WHODD? (TRUE/FALSE)  -- Use WHODD?
    k_coding_via_whodd_direct constant varchar2(500 char) := 'CODING_VIA_WHODD_DIRECT';                             -- Should ICSR Drug Coding use WHODD directly (WHODD tables, without MPD)? (TRUE/FALSE)  -- Use WHODD Direct
    k_coding_via_whodd_direct_translate_phf_local constant varchar2(500 char) := 'CODING_VIA_WHODD_DIRECT_TRANSLATE_PHF_LOCAL';         -- Should ICSR Drug Coding try to translate the Pharm Form Text local? (TRUE/FALSE)
    k_coding_via_whodd_direct_match_phf_substr constant varchar2(500 char) := 'CODING_VIA_WHODD_DIRECT_MATCH_PHF_SUBSTR';            -- Should ICSR Drug Coding try to find the Pharm Form inside G.k.2.2? (TRUE/FALSE)
    k_coding_via_whodd_direct_lower_coding constant varchar2(500 char) := 'CODING_VIA_WHODD_DIRECT_LOWER_CODING';                -- Should WHODD Direct coding try to lower the coded code? (TRUE/FALSE)
    k_coding_via_whodd_kr_link constant varchar2(500 char) := 'CODING_VIA_WHODD_KR_LINK';                            -- Should ICSR Drug Coding use WHODD Korea (KR) Link? (TRUE/FALSE)  -- Use WHODD KR?
    k_coding_via_whodd_kr_link_only_unq constant varchar2(500 char) := 'CODING_VIA_WHODD_KR_LINK_ONLY_UNQ';                   -- Should ICSR Drug Coding to WHODD Korea (KR) Link, only returning a single unique MPID? (TRUE/FALSE)
    k_coding_via_whodd_idf_jp_only_unq constant varchar2(500 char) := 'CODING_VIA_WHODD_IDF_JP_ONLY_UNQ';                    -- Should ICSR Drug Coding to IDF JP Code, only return a single unique MPID? (TRUE/FALSE)
    k_coding_via_whodd_zh constant varchar2(500 char) := 'CODING_VIA_WHODD_ZH';                                 -- Should ICSR Drug Coding use WHODD Chinese (ZH)? (TRUE/FALSE)  -- Use WHODD ZH?
    k_coding_auth_numb_zh constant varchar2(500 char) := 'CODING_AUTH_NUMB_ZH';                                 -- Should ICSR Drug Coding set Chinese AUTH_NUMBS(G.K.CN.4)?
    k_coding_idf_jp_direct constant varchar2(500 char) := 'CODING_IDF_JP_DIRECT';                                -- Should ICSR Drug coding code to IDF JP directly?

    k_coding_metric_coding_sub_by_instance constant varchar2(500 char) := 'CODING_METRIC_CODING_SUB_BY_INSTANCE';                 -- What percentage of Substances are coded (by Instance)?
    k_coding_metric_coding_sub_by_icsr constant varchar2(500 char) := 'CODING_METRIC_CODING_SUB_BY_ICSR';                     -- What percentage of Substances are coded (by ICSR)?
    k_coding_metric_coding_sub_by_term constant varchar2(500 char) := 'CODING_METRIC_CODING_SUB_BY_TERM';                     -- What percentage of Substances are coded (by Term)?

    k_coding_metric_coding_drg_by_instance constant varchar2(500 char) := 'CODING_METRIC_CODING_DRG_BY_INSTANCE';                 -- What percentage of Drugs are coded (by Instance)?
    k_coding_metric_coding_drg_by_icsr constant varchar2(500 char) := 'CODING_METRIC_CODING_DRG_BY_ICSR';                     -- What percentage of Drugs are coded (by ICSR)?
    k_coding_metric_coding_drg_by_term constant varchar2(500 char) := 'CODING_METRIC_CODING_DRG_BY_TERM';                     -- What percentage of Drugs are coded (by Term)?

    type typ_suggestion is record (
            term    varchar2(2000 char),
            simhash number
    );

   -- Defaults for coding keys if not present
    k_coding_icsr_drug_phf_source_slc_default constant varchar2(500 char) := 'EDQM';
    k_coding_icsr_drug_adm_source_slc_default constant varchar2(500 char) := 'EDQM';

   -- Regular Expressions to get portions from Scientific Code
    k_re_sci_code_ing constant varchar2(60 char) := '(AI=SUB\d+;?)+';                                            -- Just the Ings   -- HLP-7411: Get the sub-code more accurately
    k_re_sci_code_str constant varchar2(60 char) := '(STR?=\([+-]?(\d*|\d{1,3}(,\d{3})*)(\.\d+)?\|.*?\);?)+';    -- Just the Str    -- HLP-7411: Get the sub-code more accurately
    k_re_sci_code_phf constant varchar2(60 char) := 'PH?F=PHF((_WHO)?_?)\d+';        -- Just the PhF part    -- HLP-7411:
    k_re_sci_code_phf_code_only constant varchar2(60 char) := 'PHF((_WHO)?_?)\d+';   -- Just the PhF part code    -- HLP-7411:
    k_re_sci_code_who_phf constant varchar2(60 char) := 'PH?FWHO=PHFWHO\d+';   -- Just the WHO PhF part
    k_re_sci_code_who_phf_code_only constant varchar2(60 char) := 'PHFWHO\d+';       -- Just the WHO PhF part code code    -- HLP-7411:

    type typ_suggestion_table is
        table of typ_suggestion index by pls_integer;

   -- Helpers
    procedure recompile_me;

    function get_coding_preference_txt (
        p_key in varchar2
    ) return varchar2;

    function get_coding_preference (
        p_key in varchar2
    ) return boolean;

    procedure set_coding_preference (
        p_key         in varchar2,
        p_value       in varchar2,
        p_description in varchar2,
        p_visible     in number
    );

    procedure set_coding_preference (
        p_key   in varchar2,
        p_value in varchar2
    );

    procedure set_defaults;

    procedure set_defaults_dkma;

    procedure set_defaults_mhra;

    procedure set_defaults_leo;

    function clean_term (
        p_term in varchar2
    ) return varchar2;

    function clean_dbl_spaces (
        p_term in varchar2
    ) return varchar2;

    function clean_strip_term (
        p_term in varchar2
    ) return varchar2;

    function get_override_name (
        p_term in varchar2
    ) return varchar2;

    function get_specific_halo_code (
        p_term in varchar2
    ) return varchar2
        deterministic;

    function get_specific_pi_from_mp (
        p_mpd_mp_id          in number,
        p_exclude_suppressed in number
    ) return number;

    function get_specific_pi_from_pp (
        p_mpd_mp_pp_id       in number,
        p_exclude_suppressed in number
    ) return number;

    procedure get_icsr_master_revision_by_id (
        p_icsr_id   in number,
        p_master_id out number,
        p_revision  out number
    );

    function get_sci_code_for_icsr_drug (
        p_drug_id in number
    ) return varchar2;

    function get_substance_by_pref_name (
        p_substance_name     in varchar2,
        p_exclude_suppressed in number
    ) return number;

    function get_substance_by_non_pref_name (
        p_substance_name     in varchar2,
        p_exclude_suppressed in number
    ) return number;

    function get_substance_by_any_name (
        p_substance_name     in varchar2,
        p_exclude_suppressed in number
    ) return number;

    function get_substance_by_misspelling (
        p_substance_name_variation in varchar2,
        p_exclude_suppressed       in number
    ) return number;

    function get_misspelling (
        p_name_non_standard in varchar2
    ) return varchar2;

    function get_pi_by_name (
        p_product_name       in varchar2,
        p_exclude_suppressed in number
    ) return number;
   --FUNCTION GET_PI_BY_NAME (p_Product_Name IN VARCHAR2, p_Report_Type IN NUMBER, p_Owner_Org_ID IN NUMBER, p_Exclude_Suppressed IN NUMBER) RETURN NUMBER;
    function get_pi_by_name (
        p_product_name       in varchar2,
        p_coding_scope       in number,
        p_owner_org_id       in number,
        p_exclude_suppressed in number
    ) return number;

    function get_pi_by_misspelling (
        p_product_name_variation in varchar2,
        p_exclude_suppressed     in number
    ) return number;

    function get_pi_by_halo_code (
        p_halo_code          in varchar2,
        p_exclude_suppressed in number
    ) return number;

    function get_target_pi_from_map (
        p_map_reported_term_id in number
    ) return number;

    function get_target_mp_from_map (
        p_map_reported_term_id in number
    ) return number;

    function get_target_sub_from_map (
        p_map_reported_sub_id in number
    ) return number;

   -- For display on the Drug pages
    function get_target_pi_desc (
        p_map_reported_term_id in number
    ) return varchar2;

    function get_target_whodd_desc (
        p_drug_code in varchar2,
        p_lang_code in varchar2
    ) return varchar2;

    function get_target_whodd_desc_for_map (
        p_map_reported_term_id in number,
        p_lang_code            in varchar2
    ) return varchar2;

    function get_target_idf_desc (
        p_idf_code  in varchar2,
        p_lang_code in varchar2
    ) return varchar2;

    function get_icsr_report_type (
        p_master_id in number,
        p_revision  in number
    ) return number;

    function get_coding_scope (
        p_report_type in number
    ) return number;

   -- Is coded functions
    function is_drug_coded (
        p_id in number
    ) return boolean;

    function is_drug_coded_to_whodd (
        p_id in number
    ) return boolean;

    function is_ptpd_coded (
        p_id in number
    ) return boolean;

    function is_ptpd_coded_to_whodd (
        p_id in number
    ) return boolean;

    function is_prpd_coded (
        p_id in number
    ) return boolean;

    function is_prpd_coded_to_whodd (
        p_id in number
    ) return boolean;

    function is_drug_sub_coded (
        p_id in number
    ) return boolean;

    function is_ptpd_sub_coded (
        p_id in number
    ) return boolean;

    function is_prpd_sub_coded (
        p_id in number
    ) return boolean;

   -- Single
   --FUNCTION GENERATE_DRG_MAP (p_Reported_PhPID_CODE IN VARCHAR2, p_Reported_MPID_CODE IN VARCHAR2, p_Reported_DRUG_NAME IN VARCHAR2, p_Reported_AUTH_NUM IN VARCHAR2, p_Reported_AUTH_COUNTRY IN VARCHAR2, p_COMPANY IN VARCHAR2, p_SCI_CODE IN VARCHAR2, p_Mig_Coded_Level IN VARCHAR2, p_Mig_Coded_Code IN VARCHAR2, p_Origin IN VARCHAR2, p_First_Reported IN DATE) RETURN NUMBER;
   --FUNCTION GENERATE_DRG_MAP
   --(
   --   p_MPID_CODE IN VARCHAR2,
   --   p_MPID_Code_Override IN VARCHAR2,
   --   p_PhPID_CODE IN VARCHAR2,
   --   p_PhPID_Code_Override IN VARCHAR2,
   --   p_Drug_Name IN VARCHAR2,
   --   p_Drug_Name_Override IN VARCHAR2,
   --   p_Drug_Name_Local IN VARCHAR2,
   --   p_Invented_Name IN VARCHAR2,
   --   p_Scientific_Name IN VARCHAR2,
   --   p_Trademark_Name IN VARCHAR2,
   --   p_Strength_Name IN VARCHAR2,
   --   p_Pharm_Form_Name IN VARCHAR2,
   --   p_Auth_Num IN VARCHAR2,
   --   p_Auth_Country IN VARCHAR2,
   --   p_Company IN VARCHAR2,
   --   p_Sci_Code IN VARCHAR2,
   --   p_Mig_Coded_Term IN VARCHAR2,
   --   p_Mig_Coded_Level IN VARCHAR2,
   --   p_Mig_Coded_Code IN VARCHAR2,
   --   p_Blinded_Reported_Flag IN VARCHAR2,
   --   p_Origin IN VARCHAR2,
   --   p_First_Reported IN DATE
   --) RETURN NUMBER;
   --FUNCTION GENERATE_SUB_MAP (p_REPORTED_SUBID IN VARCHAR2, p_REPORTED_SUBSTANCE_NAME IN VARCHAR2, p_Mig_Coded_Level IN VARCHAR2, p_Mig_Coded_Code IN VARCHAR2, p_Origin IN VARCHAR2, p_First_Reported_Date IN DATE) RETURN NUMBER;
    procedure code_map_icsr_substance (
        p_map_icsr_substance_id in number
    );

    procedure fast_code_sub_by_misspelling (
        p_misspelling  in varchar2,
        p_recode_coded in boolean
    );

    procedure code_map_reported_term (
        p_map_reported_drug_id in number
    );

    procedure code_map_reported_term_whodd (
        p_map_reported_drug_id in number
    );

    function fast_code_by_misspelling (
        p_misspelling  in varchar2,
        p_recode_coded in boolean
    ) return number;

    procedure derive_country (
        p_master_id in number,
        p_revision  in number
    );

    procedure code_per_icsr_common (
        p_master_id in number,
        p_revision  in number
    );  -- Called by bulk
    procedure code_icsr (
        p_safety_report_id in number
    );  -- Wrapper (MASTER_ID + REVISION is easier for ICSRs)
    procedure code_icsr (
        p_master_id in number,
        p_revision  in number
    );   -- Main
    procedure code_icsr_drug (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    );

    procedure code_icsr_parent_drug (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    );

    procedure code_icsr_patient_drug (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    );

    procedure code_icsr_drug_dosage (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_coding_scope in number
    );

    procedure code_icsr_drug_sub (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_substance_id in number
    );

    procedure code_icsr_prpd_sub (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_substance_id in number
    );

    procedure code_icsr_ptpd_sub (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_substance_id in number
    );

    procedure reset_icsr_drug_sub_coding (
        p_master_id    in number,
        p_revision     in number,
        p_substance_id in number
    );

    procedure reset_icsr_prpd_sub_coding (
        p_master_id    in number,
        p_revision     in number,
        p_substance_id in number
    );

    procedure reset_icsr_ptpd_sub_coding (
        p_master_id    in number,
        p_revision     in number,
        p_substance_id in number
    );

    procedure reset_icsr_drug_coding (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    );

    procedure reset_icsr_patient_drug_coding (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    );

    procedure reset_icsr_parent_drug_coding (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    );

    procedure reset_icsr_coding (
        p_master_id in number,
        p_revision  in number
    );

    procedure calculate_metrics_drug;

    procedure calculate_metrics_sub;

    procedure calculate_metrics;

    function get_top_suggestion_substance (
        p_term in varchar2
    ) return varchar2;

    function get_top_suggestion_drug (
        p_term in varchar2
    ) return varchar2;

    procedure add_top_suggestion_to_drug_map (
        p_map_reported_term_id in number,
        p_term                 in varchar2
    );

   -- Single, Batched up
   --PROCEDURE CODE_MAP_REPORTED_TERM_ALL;
   --PROCEDURE CODE_ALL_MAPS;   

   -- For Events
    procedure code_by_reported_term (
        p_term         in varchar2,
        p_recode_coded in boolean
    );

    procedure code_by_reported_term (
        p_term in varchar2
    );

    procedure code_by_icsr_substance_term (
        p_term in varchar2
    );

    procedure uncode_pi (
        p_mpd_pi_id in number
    );

    procedure uncode_substance (
        p_halo_code_substance in varchar2
    );

    procedure uncode_map_substance (
        p_map_id in number
    );

    procedure uncode_map_drug (
        p_map_id in number
    );

    procedure recode_substance_maps (
        p_do_term    in varchar2,
        p_do_pending in number,
        p_do_uncoded in number,
        p_do_coded   in number
    );

    procedure recode_substance_maps (
        p_do_term    in varchar2,
        p_do_pending in boolean,
        p_do_uncoded in boolean,
        p_do_coded   in boolean
    );

    procedure recode_drug_maps (
        p_do_term    in varchar2,
        p_do_pending in number,
        p_do_uncoded in number,
        p_do_coded   in number
    );

    procedure recode_drug_maps (
        p_do_term    in varchar2,
        p_do_pending in boolean,
        p_do_uncoded in boolean,
        p_do_coded   in boolean
    );
   
   -- For UI
   --FUNCTION LOOKUP_WHODD_C_FULL_SQL RETURN VARCHAR2;
    function lookup_whodd_c_full_sql (
        p_drug_name        in varchar2,
        p_drug_code        in varchar2,
        p_country          in varchar2,
        p_mah              in varchar2,
        p_admin_route      in varchar2,
        p_strength_text    in varchar2,
        p_pharm_form       in varchar2,
        p_whodd_version_id in number
    ) return clob;

   -- Do all
    procedure reprocess_maps_batch;

    procedure reprocess_top_drugs_icsrs;

    procedure do_special;

    procedure do_special_background;

   -- Debugging (comment or remove) - DONT CALL THESE PROCS DIRECTLY FROM THE APP!
   -- Need to reorder in the code - until then cant remove them from the Spec
    procedure lookup_whodd_c_full (
        p_drug_name           in varchar2,
        p_drug_code           in varchar2,
        p_country             in varchar2,
        p_mah                 in varchar2,
        p_admin_route         in varchar2,
        p_strength_text       in varchar2,
        p_pharm_form          in varchar2,
        p_whodd_version_id    in number,
        p_result_med_prod_id  out varchar2,
        p_result_drug_code    out varchar2,
        p_result_link_kr_mpid out varchar2,
        p_result_idf_jp_code  out varchar2
    );

    procedure code_icsr_whodd_drug (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    );

    procedure code_icsr_idf_jp_direct_drug (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    );

    procedure code_icsr_idf_jp_direct_ptpd (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    );

    procedure code_icsr_idf_jp_direct_prpd (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    );

    procedure extract_whodd_strength (
        p_superstring in varchar2,
        p_uom_id      out varchar2,
        p_value       out number,
        p_remainder   out varchar2
    );

   -- Unit tests
    procedure lookup_whodd_mp_pp_ing_test (
        p_drug_name        in varchar2,
        p_drug_code        in varchar2,
        p_country          in varchar2,
        p_mah              in varchar2,
        p_admin_route      in varchar2,
        p_strength_text    in varchar2,
        p_pharm_form       in varchar2,
        p_whodd_version_id in number
    );

    procedure lookup_whodd_c_full_test (
        p_drug_name        in varchar2,
        p_drug_code        in varchar2,
        p_country          in varchar2,
        p_mah              in varchar2,
        p_admin_route      in varchar2,
        p_strength_text    in varchar2,
        p_pharm_form       in varchar2,
        p_whodd_version_id in number
    );

end icsr_coding;
/

