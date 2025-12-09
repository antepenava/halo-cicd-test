-- liquibase formatted sql
-- changeset HALO:1764324901082 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\mpd_lookups.sql
-- sqlcl_snapshot src/database/halo/package_specs/mpd_lookups.sql:null:85aa3783daa7ea6d22ae16b7ccaa9dee632d23fc:create

create or replace package halo.mpd_lookups as
/******************************************************************************
   NAME:       MPD_LOOKUPS
   PURPOSE:    MPD Lookup/Helper functions
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   3.5        2025/07/07  lomaxd     23. Added function GET_PHARM_FORM_PARENT_ID + GET_SOURCE_HALO_CODE_BY_SLC.
   3.4        2024/02/02  lomaxd     22. Added overloads for GET_PHARM_FORM_BY_NAME_ID for deduplication check by Name + Source.
   3.3        2023/11/15  lomaxd     21. Moved Name Variation Type constants into MPD_PI_SP package.
   3.2        2023/11/09  lomaxd     20. Added missing Ref. IDs, and added Comments for others.
   3.1        2023/09/14  lomaxd     19. Added GET_UNSPECIFIC_TERM function.
   3.02       2023/08/18  lomaxd     18. Added GET_BOOLEAN_CODE taking BOOLEAN value as input parameter.
   3.01       2023/08/11  lomaxd     17. HLP-6060: Added function GET_PI_ID_FOR_UNSPECIFIC_TERM.
   3.0        2023/07/19  lomaxd     16. Added functions to expose constants as deterministic functions for use in SQL.
   2.6        2023/07/04  lomaxd     15. Renumbered inconsistent values for "Art. 57 / ISO Name parts + PhF" - to be in 140s.
   2.5        2023/06/16  lomaxd     14. Added 4 functions for getting MP/PHP/MPID/PHPID
   2.41       2023/05/05  lomaxd     13. Added GET_SOURCE_ID_BY_SLC function.
   2.4        2023/05/03  lomaxd     12. Added GET_SUBID_FROM_MPD_SUBSTANCE_ID to fetch local code for Substance ID (DKMA).
   2.3        2023/03/22  lomaxd     11. Added function GET_MP_NAME + overload.
   2.2        2023/03/19  lomaxd     10. Added function GET_PHF_NAME_BY_CODE.
   2.1        2023/02/08  lomaxd     9. HLP-2099: Added missing Substance Group lookups.
   2.0        2023/01/09  lomaxd     8. Added referential lookups by HALO_CODE_SOURCE + SENDER_LOCAL_CODE.  Moved operation types to MPD_IMPORT pkg.
   1.6        2022/10/27  lomaxd     7. Added missing GET_SUBSTANCE_GROUP_ID by Master + Revision function
   1.5		  2022/10/03  lomaxd     6. Added VALIDATE_MASTER_TYPE_ID
   1.4		  2022/08/09  lomaxd     5. Praveen added GET_ORG_MASTERID_FROM_SOURCEID.  Cleaned header.
   1.3        2022/07/29  lomaxd     4. HLP-1864: Added lookup functions for Master_ID and Revision to ID
   1.2        2022/07/13  Jaina      3. Added lookup function for MPD_SCI_ING_GRP_ID,MPD_SUBSTANCE_GROUP_ID and MPD_MP_GROUP_ID	   
   1.1        2022/05/26  lomaxd     2. Added Device lookup functions
   1.0        2021/12/08  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'MPD';
    k_package_name constant varchar2(50 char) := 'MPD_LOOKUPS';

   -- Default Owner (usually Root Org)
    k_default_owner_org_id constant number := 1;

   -- Term Types
   -- VW_LK_MPD_TERM_TYPE
   -- 1 = Development = DEV
   -- 2 = Proposed = PRP
   -- 3 = Standard = STD

   -- Product/Substance Authorisation Types
   -- VW_LK_MPD_TERM_TYPE
    k_at_unknown_id constant number := 0;
    k_at_unknown_txt constant varchar2(20 char) := 'UNKNOWN';
    k_at_unknown_code constant varchar2(60 char) := 'UNKNOWN';
    k_at_investigational_id constant number := 1;
    k_at_investigational_txt constant varchar2(20 char) := 'INVESTIGATIONAL';
    k_at_investigational_code constant varchar2(60 char) := 'INV';
    k_at_proposed_id constant number := 2;
    k_at_proposed_txt constant varchar2(20 char) := 'PROPOSED';
    k_at_proposed_code constant varchar2(60 char) := 'PRP';
    k_at_authorised_id constant number := 3;
    k_at_authorised_txt constant varchar2(20 char) := 'AUTHORISED';
    k_at_authorised_code constant varchar2(60 char) := 'AUTH';
    k_at_user_id constant number := 4;
    k_at_user_txt constant varchar2(20 char) := 'USER';
    k_at_user_code constant varchar2(60 char) := 'USR';
    k_at_global_id constant number := 5;
    k_at_global_txt constant varchar2(20 char) := 'GLOBAL';
    k_at_global_code constant varchar2(60 char) := 'GLB';   

   -- Term Types (shared with Authorisation Types)
    k_tt_unknown_id constant number := 0;
    k_tt_unknown_txt constant varchar2(20 char) := 'UNKNOWN';
    k_tt_unknown_code constant varchar2(60 char) := 'UNKNOWN';
    k_tt_development_id constant number := 1;
    k_tt_development_txt constant varchar2(20 char) := 'DEVELOPMENT';
    k_tt_development_code constant varchar2(60 char) := 'DEV';
    k_tt_proposed_id constant number := 2;
    k_tt_proposed_txt constant varchar2(20 char) := 'PROPOSED';
    k_tt_proposed_code constant varchar2(60 char) := 'PRP';
    k_tt_standard_id constant number := 3;
    k_tt_standard_txt constant varchar2(20 char) := 'STANDARD';
    k_tt_standard_code constant varchar2(60 char) := 'STD';
    k_tt_user_id constant number := 4;
    k_tt_user_txt constant varchar2(20 char) := 'USER';
    k_tt_user_code constant varchar2(60 char) := 'USR';
    k_tt_global_id constant number := 5;
    k_tt_global_txt constant varchar2(20 char) := 'GLOBAL';
    k_tt_global_code constant varchar2(60 char) := 'GLB';   

   -- Substance Name Types
   -- VW_LK_MPD_SUB_NAME_TYPE             
    k_snt_unknown_id constant number := 0;
    k_snt_unknown_txt constant varchar2(20 char) := 'UNKNOWN';
    k_snt_preferred_id constant number := 1;
    k_snt_preferred_txt constant varchar2(20 char) := 'PREFERRED';
    k_snt_preferred_code constant varchar2(60 char) := 'PN';
    k_snt_alternate_id constant number := 2;
    k_snt_alternate_txt constant varchar2(20 char) := 'ALTERNATE';
    k_snt_alternate_code constant varchar2(60 char) := 'AN';
    k_snt_alias_id constant number := 3;
    k_snt_alias_txt constant varchar2(20 char) := 'ALIAS';
    k_snt_alias_code constant varchar2(60 char) := 'AL';
    k_snt_translation_id constant number := 4;
    k_snt_translation_txt constant varchar2(20 char) := 'TRANSLATION';
    k_snt_translation_code constant varchar2(60 char) := 'TR';
    k_snt_misspelling_id constant number := 5;
    k_snt_misspelling_txt constant varchar2(20 char) := 'MISSPELLING';
    k_snt_misspelling_code constant varchar2(60 char) := 'MI';
                    
   -- Substance Group Types
    k_sgt_unknown_id constant number := 0;
    k_sgt_unknown_txt constant varchar2(20 char) := 'UNKNOWN';
    k_sgt_auto_from_variant_id constant number := 1;
    k_sgt_auto_from_variant_txt constant varchar2(20 char) := 'AUTO_FROM_VARIANT';
    k_sgt_auto_from_variant_code constant varchar2(60 char) := 'AFP';
    k_sgt_auto_from_ai constant number := 2;
    k_sgt_auto_from_ai constant varchar2(20 char) := 'AUTO_FROM_AI';
    k_sgt_auto_from_ai constant varchar2(60 char) := 'AAI';
    k_sgt_auto_from_salt_algo constant number := 3;
    k_sgt_auto_from_salt_algo constant varchar2(20 char) := 'AUTO_FROM_SALT';
    k_sgt_auto_from_salt_algo constant varchar2(60 char) := 'ASA';
   
                                                                                      
   -- Ingredient Role Types
   -- VW_LK_MPD_INGREDIENT_ROLE                                                                            
    k_irt_unknown_id constant number := 0;
    k_irt_unknown_code constant varchar2(10 char) := 'UNKNOWN';
    k_irt_active_id constant number := 1;
    k_irt_active_code constant varchar2(10 char) := 'ACT';
    k_irt_excipient_id constant number := 2;
    k_irt_excipient_code constant varchar2(10 char) := 'EXC';
    k_irt_adjuvant_id constant number := 3;
    k_irt_adjuvant_code constant varchar2(10 char) := 'ADJ';   -- Correct           
   
   -- Product Types
   -- VW_LK_MPD_PRODUCT_TYPE
    k_product_type_unknown_id constant number := 0;
    k_product_type_unknown_txt constant varchar2(60 char) := 'UNKNOWN';                -- -0   Unknown
    k_product_type_medicine_id constant number := 1;
    k_product_type_medicine_txt constant varchar2(60 char) := 'MEDICINE';               --  001 Medicinal product / Drug / Scientific Product / Substance
    k_product_type_herbal_id constant number := 2;
    k_product_type_herbal_txt constant varchar2(60 char) := 'HERBAL';                 --  002 Herbal remedy
    k_product_type_vaccine_id constant number := 3;
    k_product_type_vaccine_txt constant varchar2(60 char) := 'VACCINE';                --  003 Vaccine
    k_product_type_homeopathic_id constant number := 5;
    k_product_type_homeopathic_txt constant varchar2(60 char) := 'HOMEOPATHIC';            --  005 Homeopathic remedy
    k_product_type_dietary_supp_id constant number := 6;
    k_product_type_dietary_supp_txt constant varchar2(60 char) := 'DIETARY_SUPP';           --  006 Dietary supplement
    k_product_type_radio_id constant number := 7;
    k_product_type_radio_txt constant varchar2(60 char) := 'RADIO';                  --  007 Radio-pharmaceutical
    k_product_type_blood_prd_id constant number := 8;
    k_product_type_blood_prd_txt constant varchar2(60 char) := 'BLOOD_PRD';              --  008 Blood product
    k_product_type_diag_agent_id constant number := 9;
    k_product_type_diag_agent_txt constant varchar2(60 char) := 'DIAG_AGENT';             --  009 Diagnostic agent
    k_product_type_trad_med_id constant number := 10;
    k_product_type_trad_med_txt constant varchar2(60 char) := 'TRAD_MED';               --  010 Traditional Medicine
    k_product_type_med_with_herbal_id constant number := 11;
    k_product_type_med_with_herbal_txt constant varchar2(60 char) := 'MED_WITH_HERBAL';        --  011 Medicinal product with herbal
    k_product_type_device_id constant number := 20;
    k_product_type_device_txt constant varchar2(60 char) := 'DEVICE';                 --  020 = Devices
    k_product_type_med_with_device_id constant number := 21;
    k_product_type_med_with_device_txt constant varchar2(60 char) := 'MED_WITH_DEVICE';        --  021 = Combined Medicinal Products + Devices
    k_product_type_counterfeit_id constant number := 40;
    k_product_type_counterfeit_txt constant varchar2(60 char) := 'COUNTERFEIT';            --  040 = Counterfeits?
    k_product_type_efag_id constant number := 50;
    k_product_type_efag_txt constant varchar2(60 char) := 'ECIG';                   --  050 = E-Cigarettes
    k_product_type_cosmetic_id constant number := 60;
    k_product_type_cosmetic_txt constant varchar2(60 char) := 'COSMETIC';               --  015 Cosmetic

   -- ICSR Product Types (for reference)
   --   1 = Drug
   --   2 = Vaccine
   --   3 = Device
   --   4 = Combination product
   --   5 = Cosmetics

   -- Halo GOM_LV lookup codes
    k_gom_lv_ref_id_master_type constant number := 10;
    k_gom_lv_ref_id_legal_basis constant number := 203;
    k_gom_lv_ref_id_uom constant number := 513;
    k_gom_lv_ref_id_sub_snt_map constant number := 100572;   -- MPD Substance Name Type to PI Name Variation Type Mapping
    k_gom_lv_ref_id_mpd_legal_status constant number := 100573;   -- MPD Legal Basis
    k_gom_lv_ref_id_mpd_substance_class constant number := 100575;   -- MPD Substance Class
    k_gom_lv_ref_id_ing_role constant number := 100576;   -- MPD Ingredient Role
    k_gom_lv_ref_id_con_type constant number := 100578;   -- MPD Concentration Type
    k_gom_lv_ref_id_auth_proc constant number := 100579;   -- MPD Authorisation Procedure
    k_gom_lv_ref_id_auth_status constant number := 100580;   -- MPD Authorisation Status
    k_gom_lv_ref_id_term_type constant number := 100581;   -- MPD Term Type
    k_gom_lv_ref_id_auth_type constant number := 100582;   -- MPD Auth Type
    k_gom_lv_ref_id_product_type constant number := 100583;   -- MPD Product Type
    k_gom_lv_ref_id_pi_nvt constant number := 100584;   -- MPD Name Variation Type
    k_gom_lv_ref_id_sub_grp_type constant number := 100585;   -- MPD Substance Group Type
    k_gom_lv_ref_id_sub_snt constant number := 100586;   -- MPD Substance Name Type
    k_gom_lv_ref_id_boolean_type constant number := 100587;   -- Boolean type
    k_gom_lv_ref_id_con_prefix constant number := 100588;   -- MPD Concentration Prefix
    k_gom_lv_ref_id_device_reg_status constant number := 100589;   -- MPD Device Registration Status
    k_gom_lv_ref_id_device_risk_class constant number := 100590;   -- MPD Device Risk Class

    type clob_array_type is
        table of clob;

   -- Exception handling
    ex_business_rule_violation exception;
    pragma exception_init ( ex_business_rule_violation, -20001 );
    k_ex_business_rule_violation constant number := -20001;

   -- *************************************************** Expose Constants as functions for SQL Queries ***************************************************

   -- Product/Substance Authorisation Types
   -- VW_LK_MPD_TERM_TYPE
    function f_k_at_unknown_id return number
        deterministic;

    function f_k_at_investigational_id return number
        deterministic;

    function f_k_at_proposed_id return number
        deterministic;

    function f_k_at_authorised_id return number
        deterministic;

    function f_k_at_user_id return number
        deterministic;

    function f_k_at_global_id return number
        deterministic;

   -- Term Types (shared with Authorisation Types)
    function f_k_tt_unknown_id return number
        deterministic;

    function f_k_tt_development_id return number
        deterministic;

    function f_k_tt_proposed_id return number
        deterministic;

    function f_k_tt_standard_id return number
        deterministic;

    function f_k_tt_user_id return number
        deterministic;

    function f_k_tt_global_id return number
        deterministic;

   -- Product Types
   -- VW_LK_MPD_PRODUCT_TYPE
    function f_k_product_type_unknown_id return number
        deterministic;

    function f_k_product_type_medicine_id return number
        deterministic;

    function f_k_product_type_herbal_id return number
        deterministic;

    function f_k_product_type_vaccine_id return number
        deterministic;

    function f_k_product_type_homeopathic_id return number
        deterministic;

    function f_k_product_type_dietary_supp_id return number
        deterministic;

    function f_k_product_type_radio_id return number
        deterministic;

    function f_k_product_type_blood_prd_id return number
        deterministic;

    function f_k_product_type_diag_agent_id return number
        deterministic;

    function f_k_product_type_trad_med_id return number
        deterministic;

    function f_k_product_type_med_with_herbal_id return number
        deterministic;

    function f_k_product_type_device_id return number
        deterministic;

    function f_k_product_type_med_with_device_id return number
        deterministic;

    function f_k_product_type_counterfeit_id return number
        deterministic;

    function f_k_product_type_efag_id return number
        deterministic;

    function f_k_product_type_cosmetic_id return number
        deterministic;

   -- *************************************************** HELPER FUNCTIONS for Import: CODE TO ID ***************************************************
    function get_admin_route_id (
        p_halo_code in varchar2
    ) return number;

    function get_admin_route_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;   -- For lookup without HALO_CODE
    function get_admin_route_by_name_id (
        p_term in varchar2
    ) return number;                                        -- For deduplication by name
    function get_admin_route_by_name_id (
        p_term             in varchar2,
        p_halo_code_source in varchar2
    ) return number;        -- For deduplication by name
    function get_atc_id (
        p_atc_code in varchar2
    ) return number;

    function get_atc_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;   -- For lookup without ATC_CODE
    function get_auth_proc_id (
        p_halo_code in varchar2
    ) return number;

    function get_auth_status_id (
        p_halo_code in varchar2
    ) return number;

    function get_auth_type_id (
        p_halo_code in varchar2
    ) return number;

    function get_boolean_id (
        p_text in varchar2
    ) return number;

    function get_concentration_type_id (
        p_symbol in varchar2
    ) return number;

    function get_concentration_prefix_id (
        p_symbol in varchar2
    ) return number;

    function get_concentration_unit_id (
        p_symbol in varchar2
    ) return number;

    function get_device_id (
        p_halo_code in varchar2
    ) return number;

    function get_device_id (
        p_master_id in number,
        p_revision  in number
    ) return number;

    function get_device_reg_status_id (
        p_halo_code in varchar2
    ) return number;

    function get_device_risk_class_id (
        p_halo_code in varchar2
    ) return number;

    function get_ing_role_id (
        p_halo_code in varchar2
    ) return number;

    function get_legal_basis_id (
        p_halo_code in varchar2
    ) return number;

    function get_license_id (
        p_halo_code in varchar2
    ) return number;

    function get_license_id (
        p_master_id in number,
        p_revision  in number
    ) return number;

    function get_mfl_id (
        p_halo_code in varchar2
    ) return number;

    function get_mfl_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;   -- For lookup without HALO_CODE
    function get_mp_id (
        p_halo_code in varchar2
    ) return number;

    function get_mp_id (
        p_master_id in number,
        p_revision  in number
    ) return number;

    function get_mp_id_from_php_halo_code (
        p_halo_code_php in varchar2
    ) return number;

    function get_mpid_from_mpd_mp_id (
        p_mpd_mp_id        in number,
        p_source_halo_code in varchar2
    ) return number;

    function get_pp_id_from_php_halo_code (
        p_halo_code_php in varchar2
    ) return number;

    function get_phpid_from_mpd_pp_id (
        p_mpd_mp_pp_id     in number,
        p_source_halo_code in varchar2
    ) return number;

    function get_mp_group_id (
        p_halo_code in varchar2
    ) return number;

    function get_mp_group_id (
        p_master_id in number,
        p_revision  in number
    ) return number;

    function get_name_variation_type_id (
        p_halo_code in varchar2
    ) return number;

    function get_org_type_id (
        p_org_type_name in varchar2,
        p_wf_id         in number
    ) return number;

    function get_pharm_form_id (
        p_halo_code in varchar2
    ) return number;

    function get_pharm_form_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;   -- For lookup without HALO_CODE
    function get_pharm_form_parent_id (
        p_halo_code        in varchar2,
        p_halo_code_source in varchar2
    ) return number;

    function get_pharm_form_by_name_id (
        p_term in varchar2
    ) return number;                                        -- For deduplication by name
    function get_pharm_form_by_name_id (
        p_term             in varchar2,
        p_halo_code_source in varchar2
    ) return number;        -- For deduplication by name
    function get_product_type_id (
        p_halo_code in varchar2
    ) return number;

    function get_sci_ing_grp_id (
        p_halo_code in varchar2
    ) return number;

    function get_sci_ing_grp_id (
        p_master_id in number,
        p_revision  in number
    ) return number;

    function get_source_id (
        p_halo_code in varchar2
    ) return number;

    function get_source_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;

    function get_source_by_name_id (
        p_term in varchar2
    ) return number;

    function get_sub_grp_type_id (
        p_halo_code in varchar2
    ) return number;

    function get_substance_id (
        p_halo_code in varchar2
    ) return number;

    function get_source_id_by_slc (
        p_sender_local_code in varchar2
    ) return number;

    function get_substance_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;   -- For lookup without HALO_CODE
    function get_subid_from_mpd_substance_id (
        p_mpd_substance_id        in number,
        p_mpd_st_source_halo_code in varchar2
    ) return varchar2;

    function get_subid_from_mpd_substance_id (
        p_mpd_substance_id in number
    ) return varchar2;

    function get_sub_name_type_id (
        p_halo_code in varchar2
    ) return number;

    function get_substance_group_id (
        p_halo_code in varchar2
    ) return number;

    function get_substance_group_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;   -- For lookup without HALO_CODE
    function get_substance_group_id_cnn (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;   -- For lookup without HALO_CODE
    function get_substance_group_id (
        p_master_id in number,
        p_revision  in number
    ) return number;

    function get_substance_group_id (
        p_master_id in number
    ) return number;

    function get_term_type_id (
        p_halo_code in varchar2
    ) return number;

    function get_mpd_mp_group_id (
        p_master_id in number,
        p_revision  in number
    ) return number;

-- *************************************************** HELPER FUNCTIONS for Export: ID TO CODE ***************************************************

    function get_admin_route_code (
        p_admin_route_id in number
    ) return varchar2;

    function get_atc_code (
        p_atc_id in number
    ) return varchar2;

    function get_auth_proc_code (
        p_auth_proc_id in number
    ) return varchar2;

    function get_auth_status_code (
        p_auth_status_id in number
    ) return varchar2;

    function get_auth_type_code (
        p_term_type_id in number
    ) return varchar2;

    function get_boolean_code (
        p_flag in boolean
    ) return varchar2;

    function get_boolean_code (
        p_flag_id in number
    ) return varchar2;

    function get_concentration_type_code (
        p_concentration_type_id in number
    ) return varchar2;

    function get_concentration_prefix_code (
        p_concentration_prefix_id in number
    ) return varchar2;

    function get_concentration_unit_code (
        p_concentration_unit_id in number
    ) return varchar2;

    function get_ing_role_code (
        p_ing_role_id in number
    ) return varchar2;

    function get_legal_basis_code (
        p_legal_basis_id in number
    ) return varchar2;

    function get_mfl_code (
        p_mfl_id in number
    ) return varchar2;

    function get_mp_code (
        p_mp_id in number
    ) return varchar2;

    function get_mp_group_code (
        p_mp_group_master_id in number
    ) return varchar2;

    function get_mp_group_halo_code (
        p_mp_group_id in number
    ) return varchar2;

    function get_name_variation_type_code (
        p_nvt_id in number
    ) return varchar2;

    function get_org_code (
        p_org_id in number
    ) return varchar2;

    function get_org_type_name (
        p_org_type_id in number,
        p_wf_id       in number
    ) return varchar2;

    function get_pharm_form_code (
        p_pharm_form_id in number
    ) return varchar2;

    function get_pp_code (
        p_pp_id in number
    ) return varchar2;

    function get_product_type_code (
        p_product_type_id in number
    ) return varchar2;

    function get_sci_ing_group_code (
        p_master_id in number
    ) return varchar2;

    function get_sci_ing_group_code (
        p_sci_ing_grp_id in number
    ) return varchar2;

    function get_source_code (
        p_source_id in number
    ) return varchar2;

    function get_source_halo_code_by_slc (
        p_sender_local_code in varchar2
    ) return varchar2;

    function get_sub_grp_code (
        p_sub_grp_id in number
    ) return varchar2;

    function get_sub_grp_type_code (
        p_sub_grp_type_id in number
    ) return varchar2;

    function get_sub_name_type_code (
        p_sub_name_type_id in number
    ) return varchar2;

    function get_sub_code (
        p_sub_id in number
    ) return varchar2;

    function get_term_type_code (
        p_term_type_id in number
    ) return varchar2;

    function get_unspecific_term_code (
        p_unspecific_term_id in number
    ) return varchar2;

-- *************************************************** HELPER FUNCTIONS for Export: MASTER ID TO CODE ***************************************************

    function get_license_code_from_master_id (
        p_master_id in number
    ) return varchar2;

    function get_mp_code_from_master_id (
        p_master_id in number
    ) return varchar2;

-- *************************************************** HELPER FUNCTIONS for Export: Get Names ***************************************************

    function get_sub_name_by_id (
        p_mpd_substance_id in number
    ) return varchar2;

    function get_sub_name_by_code (
        p_mpd_halo_code_sub in varchar2
    ) return varchar2;

    function get_phf_name_by_code (
        p_mpd_halo_code_phf in varchar2
    ) return varchar2;

    function get_pi_name (
        p_mpd_pi_id in number
    ) return varchar2;

    function get_mp_name (
        p_mpd_mp_id in number
    ) return varchar2;

    function get_mp_name (
        p_halo_code_mp in varchar2
    ) return varchar2;

    function get_unspecific_term (
        p_unspecific_term_id in number
    ) return varchar2;   -- HLP-6060
   
   -- Substance Group management
    procedure add_sub_group_member (
        p_sub_grp_id in number,
        p_sub_id     in number
    );

    procedure remove_sub_group_member (
        p_sub_grp_id in number,
        p_sub_id     in number
    );

    function create_sub_group_for_sub (
        p_base_sub_id in number
    ) return number;

   -- *************************************************** HELPER FUNCTIONS for Import: CODE TO *MASTER* ID ***************************************************

    function get_device_master_id (
        p_halo_code in varchar2
    ) return number;

    function get_device_master_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;   -- For lookup without HALO_CODE
    function get_device_master_id_cnn (
        p_halo_code in varchar2
    ) return number;

    function get_device_master_id_cnn (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;   -- For lookup without HALO_CODE
    function get_license_master_id (
        p_halo_code in varchar2
    ) return number;

    function get_license_master_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;   -- For lookup without HALO_CODE
    function get_license_master_id_cnn (
        p_halo_code in varchar2
    ) return number;

    function get_license_master_id_cnn (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;   -- For lookup without HALO_CODE
    function get_mp_master_id (
        p_halo_code in varchar2
    ) return number;

    function get_mp_master_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;   -- For lookup without HALO_CODE
    function get_mp_master_id_cnn (
        p_halo_code in varchar2
    ) return number;

    function get_mp_master_id_cnn (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;   -- For lookup without HALO_CODE
    function get_mp_group_master_id (
        p_halo_code in varchar2
    ) return number;

    function get_mp_group_master_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;   -- For lookup without HALO_CODE
    function get_mp_group_master_id_cnn (
        p_halo_code in varchar2
    ) return number;

    function get_mp_group_master_id_cnn (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;   -- For lookup without HALO_CODE
    function get_org_master_id (
        p_halo_code in varchar2
    ) return number;

    function get_org_master_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;   -- For lookup without HALO_CODE
    function get_org_master_id_cnn (
        p_halo_code in varchar2
    ) return number;

    function get_org_master_id_cnn (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;   -- For lookup without HALO_CODE
    function get_org_masterid_from_sourceid (
        p_sender_local_code in varchar2
    ) return number;

    function get_sci_ing_group_master_id (
        p_halo_code in varchar2
    ) return number;

    function get_sci_ing_group_master_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;   -- For lookup without HALO_CODE
    function get_sci_ing_group_master_id_cnn (
        p_halo_code in varchar2
    ) return number;

    function get_sci_ing_group_master_id_cnn (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;   -- For lookup without HALO_CODE

    function get_sub_grp_master_id (
        p_halo_code in varchar2
    ) return number;

    function get_sub_grp_master_id (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;

    function get_sub_grp_master_id_cnn (
        p_halo_code in varchar2
    ) return number;

    function get_sub_grp_master_id_cnn (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return number;

    function get_sub_grp_master_id_by_name (
        p_name in varchar2
    ) return number;

    function get_sub_grp_master_id_by_name_cnn (
        p_name in varchar2
    ) return number;

-- *************************************************** HELPER FUNCTIONS for Export: NAME TO ID ***************************************************

    function get_unspecific_term_id (
        p_unspecific_term in varchar2
    ) return varchar2;

-- *************************************************** HELPER FUNCTIONS for Export: NAME TO MASTER_ID ***************************************************

    function get_org_master_id_by_e2bid_code (
        p_orgid in varchar2
    ) return number;

    function get_mp_group_master_id_by_name (
        p_name in varchar2
    ) return number;

    function get_mp_group_master_id_by_name_cnn (
        p_name in varchar2
    ) return number;

    function get_sci_ing_group_master_id_by_name (
        p_name in varchar2
    ) return number;

    function get_sci_ing_group_master_id_by_name_cnn (
        p_name in varchar2
    ) return number;

    function validate_meddra (
        p_meddra_version in number,
        p_meddra_level   in number,
        p_meddra_code    in number
    ) return number;

    function validate_master_type_id (
        p_master_type_id in number
    ) return number;

end mpd_lookups;
/

