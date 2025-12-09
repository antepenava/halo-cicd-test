-- liquibase formatted sql
-- changeset HALODB:1764325191333 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\icsr_coding_bulk.sql
-- sqlcl_snapshot src/database/halodb/package_specs/icsr_coding_bulk.sql:null:c67532ac1ef28c780a7210197124e5ae51749ee1:create

create or replace package halodb.icsr_coding_bulk is
/******************************************************************************
   NAME:       ICSR_CODING_BULK
   PURPOSE:    Code incoming ICSRs Drugs and Substances
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   5.1        2024/07/22  lomaxd     22. Added REMOVE_DERIVED_OR_CODES_FROM_ICSRS
   5.0        2024/06/10  lomaxd     21. Added PTPD/PRPD Drug Substance coding.
   4.3        2024/04/15  lomaxd     20. Added switch k_Use_Substr_Indexes.
   4.2        2024/02/05  lomaxd     19. Added CALCULATE_METRICS.
   4.1        2023/11/10  lomaxd     18. Moved SET_DEFAULTS config delegation to single version (HALO.ICSR_CODING PKG).
   4.0        2023/09/26  lomaxd     17. ProHalo version - refactored.
   3.11       2023/08/22  lomaxd     16. Renamed SET_DEFAULT_CONFIG to SET_DEFAULTS.  Added SET_DEFAULTS_DKMA for delegation of DKMA-specific coding; centralising the preferences here.
   3.10       2023/08/09  lomaxd     15. Moved SET_DEFAULTS, GET_CODING_PREFERENCE, SET_CODING_PREFERENCE,
                                         and all Config switch constants from MIR_CODING, to here, where they are managed centrally.
   3.08       2023/06/21  lomaxd     14. Added REMOVE_INVALID_OR_CODES_FROM_ICSRS.
   3.07       2023/05/18  lomaxd     13. Made UNCODE_ICSR_DRUG/SUBSTANCE public for testing.  Added constants for k_Unlink_Maps / k_Uncode_Maps.
   3.06       2023/04/25  lomaxd     12. Added alternative sender alarms address for sending error reports.
   3.05       2023/04/19  lomaxd     11. Changed DO_TOP_SUGGESTIONS to separate DRUG/SUBSTANCE procs.
   3.04       2023/04/17  lomaxd     10. Added DO_ALL_INDEXES.
   3.03       2023/04/10  lomaxd     9. Added DO_TOP_SUGGESTIONS public.
   3.02       2023/04/09  lomaxd     8. Added Auto-Suggestion Threshold.
   3.01       2023/03/29  lomaxd     7. Added UNCODE_SUBSTANCES + UNCODE_DRUGS procedures.
   3.0        2022/10/17  lomaxd     6. Created this package.  Split ICSR Coding single vs. bulk.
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
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'ICSR';
    k_package_name constant varchar2(50 char) := 'ICSR_CODING_BULK';
   
   -- Email
    k_email_sender constant varchar2(50 char) := 'support@insife.com';
    k_email_sender_alarm constant varchar2(50 char) := 'alarms@insife.com';
   --k_EMAIL_RECIPIENT              CONSTANT VARCHAR2 (50 CHAR) := 'David.Lomax@insife.com';
    k_email_recipient constant varchar2(50 char) := 'db-support-group@insife.com';

   -- ICSR Origins
    k_origin_drug constant varchar2(50 char) := halo.icsr_coding.k_origin_drug;                -- 'DRUG';
    k_origin_parent_past_drug constant varchar2(50 char) := halo.icsr_coding.k_origin_parent_past_drug;    -- 'PRPD';
    k_origin_patient_past_drug constant varchar2(50 char) := halo.icsr_coding.k_origin_patient_past_drug;   -- 'PTPD';
    k_origin_drug_substance constant varchar2(50 char) := halo.icsr_coding.k_origin_drug_substance;      -- 'DRUGSUB';
    k_origin_ptpd_substance constant varchar2(50 char) := halo.icsr_coding.k_origin_ptpd_substance;      -- 'PTPDSUB';
    k_origin_prpd_substance constant varchar2(50 char) := halo.icsr_coding.k_origin_prpd_substance;      -- 'PRPDSUB';

   -- Substance Name types
    k_snt_preferred constant number := halo.icsr_coding.k_snt_preferred;     -- 1;
    k_snt_alias constant number := halo.icsr_coding.k_snt_alias;         -- 2;
    k_snt_translation constant number := halo.icsr_coding.k_snt_translation;   -- 3;
    k_snt_misspelling constant number := halo.icsr_coding.k_snt_misspelling;   -- 4;
   
   -- Other
    k_intensive_mon_flag_true constant number := halo.icsr_coding.k_intensive_mon_flag_true;   -- 1;
    k_auth_proc_cap constant number := halo.icsr_coding.k_auth_proc_cap;   -- 1;
   --k_Blinded_Terms_RegExp         CONSTANT VARCHAR2(2000 CHAR) := HALO.ICSR_CODING.k_Blinded_Terms_RegExp;   -- 'BLINDED|PLACEBO|CODE NOT BROKEN';
    k_auto_suggestion_threshold constant number := 0.8;
    k_top_suggestions_timebox_hrs constant number := 10 / 60;   -- 10 mins whilst in testing period
    k_hashing_timebox_hrs constant number := 10 / 60;   -- 10 mins whilst in testing period
   
   -- Preferences
    k_always_recode_map constant boolean := halo.icsr_coding.k_always_recode_map;      -- Set to TRUE normally.  Only set to FALSE to debug updating of map without recoding.  (Setting inherited from Single package).
    k_do_icsr_common_logic constant boolean := false;   -- Should bulk coding process procedural per-ICSR updates common to both [Single and Bulk]?.  Makes bulk very slow.  (It's MedDRA Coding).
    k_do_bulk_tag_creation constant boolean := false;   -- Should bulk coding create tags?  Makes bulk slow.
    k_uncode_drug_dosage_terms constant boolean := false;   -- Should never be necessary, and carries risk if information is kept solely in the GOM_E2BR3_G_K_4_R.G_K_4_R_x_1_CODELIST fields. 
    k_uncode_maps constant boolean := false;    -- Clears the target coding value in maps, before recoding.
    k_unlink_maps constant boolean := false;   -- Removes the link from ICSR tables to maps (slow).
    k_truncate_maps constant boolean := false;   -- Truncates the map tables completely..
    k_fix_invalid_refs constant boolean := true;    -- Look for invalid references and remove before coding.
    k_code_substances constant boolean := true;    -- Do coding of ICSR Substances.
    k_code_drug_dosage_adm constant boolean := true;   -- Do coding of ICSR Drug Dosage Admin Routes (not needed by anything).
    k_code_drug_dosage_phf constant boolean := true;   -- Do coding of ICSR Drug Dosage Pharm Forms (needed for Drug coding to Sci. Prd.).
    k_code_drugs constant boolean := true;    -- Do coding of ICSR Drugs.
    k_do_top_suggestions constant boolean := false;   -- Should be FALSE because JOB_NIGHTLY calls this after all other jobs are done.
    k_use_custom_simhash constant boolean := false;   -- Should be FALSE because Oracle Text index is better.
    k_use_substr_indexes constant boolean := false;   -- Should be FALSE.  Only needed if extended data types disabled and you get key length > block size error.

   -- Scheduled job details
    k_job_name constant varchar2(128 char) := 'JOB_ICSR_CODING';
    k_job_str constant varchar2(2000 char) := 'ICSR_CODING_BULK.DO_ALL;';

   -- Sources
    k_src_slc_who constant varchar2(60 char) := halo.icsr_coding.k_src_slc_who;   -- 'WHODD';
    k_src_slc_who_kr_link constant varchar2(60 char) := halo.icsr_coding.k_src_slc_who_kr_link;   -- 'WHODD KOREA-LINK';

   -- Other
    k_regex_halo_code constant varchar2(50 char) := '([A-Z][A-Z][A-Z])[0-9]+';
    k_regex_derived_halo_code constant varchar2(50 char) := '(PIX)[0-9]+';

   -- Helpers
    function get_sci_code_str_readable (
        p_sci_code in varchar2
    ) return varchar2;

   -- Bulk
    procedure uncode_map_substance;

    procedure uncode_map_drug;
   --PROCEDURE UNCODE_ICSR_DRUG;
   --PROCEDURE UNCODE_ICSR_SUBSTANCE;
    procedure remove_invalid_or_codes_from_icsrs;

    procedure remove_derived_or_codes_from_icsrs;

    procedure do_all_indexes;

    procedure generate_drug_sub_map_bulk;

    procedure generate_ptpd_sub_map_bulk;

    procedure generate_prpd_sub_map_bulk;

    procedure generate_drug_map_bulk;

    procedure generate_patient_drug_map_bulk;

    procedure generate_parent_drug_map_bulk;

    procedure build_drug_sci_code_bulk;

    procedure build_ptpd_sci_code_bulk;

    procedure build_prpd_sci_code_bulk;

    procedure apply_drug_sub_map_bulk;

    procedure apply_ptpd_sub_map_bulk;

    procedure apply_prpd_sub_map_bulk;

    procedure apply_drug_map_bulk;

    procedure apply_patient_drug_map_bulk;

    procedure apply_parent_drug_map_bulk;

    procedure code_map_icsr_substance_bulk;

    procedure code_map_reported_term_bulk;

    procedure do_top_suggestions_substance;

    procedure do_top_suggestions_drug;

    procedure calculate_metrics;

   -- Do all
    procedure do_all (
        p_code_drugs           in boolean,
        p_code_drug_dosage_adm in boolean,
        p_code_drug_dosage_phf in boolean,
        p_code_subs            in boolean
    );

    procedure do_all;

    procedure do_all_background;

    procedure recompile_me;

end icsr_coding_bulk;
/

