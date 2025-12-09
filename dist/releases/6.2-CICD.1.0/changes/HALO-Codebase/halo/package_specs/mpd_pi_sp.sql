-- liquibase formatted sql
-- changeset HALO:1764324905039 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\mpd_pi_sp.sql
-- sqlcl_snapshot src/database/halo/package_specs/mpd_pi_sp.sql:null:675aebd05d667f06d4213fb4c9cca4163496a4d9:create

create or replace package halo.mpd_pi_sp is
/******************************************************************************
   NAME:       MPD_PI_SP (ProHalo version)
   PURPOSE:    Build the Scientific Product, and Product Index tables
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   3.6        2024/10/17  lomaxd     25. HLP-8841: Make name variations multilingual.
   3.5        2024/02/27  lomaxd     24. HLP-7957: Nullification fixes.
   3.4        2023/12/18  lomaxd     23. Basic PI becomes the default; SET_DEFAULTS_SIMPLEUSER removed.  (v5+)
   3.3        2023/11/17  lomaxd     22. Added SET_DEFAULTS_SIMPLEUSER + SET_DEFAULTS_SUPERUSER.  (v5+)
   3.2        2023/11/15  lomaxd     21. Fixed Substance Group parameter name to p_Sub_Grp_ID.  (v5+)
   3.1        2023/11/13  lomaxd     20. Use new NVT constants.  Substance Group value changed to 3.  (v5+)
   3.0        2023/09/26  lomaxd     19. ProHalo version - refactored.  (v5+)
   2.27       2023/08/11  lomaxd     18. Added function GET_PI_ID_FOR_UNSPECIFIC_TERM.
   2.26       2023/08/09  lomaxd     17. Added missing CTX index refresh procedures for MPD_PI_MISSPELLING + MPD_SUBSTANCE_NAME_MISSPELLING.
   2.25       2023/06/29  lomaxd     16. Added separate delimiter for visible UoM name.  Added Special job procs.
   2.24       2023/06/09  lomaxd     15. Added missing Name Variation Types import from MPD_LOOKUPS.
   2.23       2023/05/28  lomaxd     14. Added separate PI Optimize Index procedure.
   2.22       2023/04/27  lomaxd     13. HLP-4725: Added delimiter constant for Strength/UoM
   2.21       2023/03/12  lomaxd     12. Renamed Inspecific to Unspecific.
   2.2        2023/02/08  lomaxd     11. HLP-2099: Added Substance Group events.
   2.1        2022/11/04  lomaxd     10. Added Unspecific Term
   2.0        2022/10/10  lomaxd     9. Moved bulk logic to separate package MPD_PI_SP_BULK.
   1.7        2022/10/05  lomaxd     8. Added CLEAN_ORGS for MIR Reporter Org coding
   1.6        2022/07/29  lomaxd     7. HLP-1864: Added wrappers with Master_ID + Revision as parameters, to aid calling from automator function.
   1.5        2022/07/05  lomaxd     6. HLP-1464: Added PRODUCT_GRP_UNLINKED + PRODUCT_GRP_LINKED
   1.4        2022/07/05  lomaxd     5. HLP-1465: Added MP_LICENSE_UNLINKED + MP_LICENSE_LINKED
   1.3        2022/06/21  lomaxd     4. Addded Special background job constants (for processing a subset of Products only).
   1.2        2022/05/25  lomaxd     3. Added Substance change events.
   1.1        2022/04/26  lomaxd     2. Made MPID + PHPID + DEVID constants singular!  Fixed GP -> GRP.
   1.0        2021/11/15  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'MPD';
    k_package_name constant varchar2(50 char) := 'MPD_PI_SP';

   -- Scheduled job details
    k_job_name_special constant varchar2(50 char) := 'JOB_MPD_PI_SP_SPECIAL';
    k_job_str_special constant varchar2(2000 char) := 'MPD_PI_SP.DO_SPECIAL;';

   -- Others
    k_default_owner_id constant number := 1;
    k_default_lang_code constant varchar2(5 char) := 'EN';
    k_root_org_id constant number := 1;
    k_max_ing_count_for_sps constant number := 30;
    k_strength_uom_delimiter constant varchar2(5 char) := '|';   -- Character(s) between Strength Value and UoM in Scientific Codes.  Comma or Period should not be used because of US/EU number formats.
    k_strength_uom_delimiter_name constant varchar2(5 char) := ' ';   -- Character(s) between Strength Value and UoM in Scientific Names (for display).  Comma or Period should not be used because of US/EU number formats.
    k_default_min_confidence constant number := 0.8;

   -- Config Keys:  Centralised/shared here
    k_config_sp_pi_parameter constant varchar2(500 char) := 'MPD_SP_PI';                    -- This is the Parameter used in the config table for all SP-PI config items.
    k_config_sp_pi_generate_sp constant varchar2(500 char) := 'SP_PI_GENERATE_SP';            -- Should the SP/PI Module populate the MPD_SP table with Scientific Products?
    k_config_sp_pi_do_medicines constant varchar2(500 char) := 'SP_PI_DO_MEDICINES';           -- Should the SP/PI Module run Medicines generation?
    k_config_sp_pi_do_devices constant varchar2(500 char) := 'SP_PI_DO_DEVICES';             -- Should the SP/PI Module run Devices generation?
    k_config_sp_pi_semaphore constant varchar2(500 char) := 'MPD_PI_SP Rebuild state';      -- Is the PI/SP currently rebuilding?

   -- IMPORTED CONSTANTS FOR PERFORMANCE

   -- NAME VARIATION TYPES - N.B. it is important to put these in order of specificity, as some queries ORDER BY this

   -- ^^^^^ LEAST SPECIFIC ^^^^^

   -- Old:

   --k_PI_NVT_UNSPECIFIC_TERM_ID         CONSTANT NUMBER := 2;      k_PI_NVT_UNSPECIFIC_TERM_CODE         CONSTANT VARCHAR2(50 CHAR) := 'UNSPECIFIC';        -- Unspecific term / Quality issue = practically useless
   --k_PI_NVT_SP_SUBSTANCE_ID            CONSTANT NUMBER := 5;      k_PI_NVT_SP_SUBSTANCE_CODE            CONSTANT VARCHAR2(50 CHAR) := 'SPN_SUB';           -- NEW Substance
   --k_PI_NVT_SP_SUBSTANCE_SYNONYM_ID    CONSTANT NUMBER := 6;      k_PI_NVT_SP_SUBSTANCE_SYNONYM_CODE    CONSTANT VARCHAR2(50 CHAR) := 'SPN_SUB_SYN';       -- NEW Substance Synonym as a separate entity (for TMS / MHRA)
   --k_PI_NVT_SP_SUBSTANCE_VARIANT_ID    CONSTANT NUMBER := 7;      k_PI_NVT_SP_SUBSTANCE_VARIANT_CODE    CONSTANT VARCHAR2(50 CHAR) := 'SPN_SUB_VAR';       -- NEW Substance Variant as a separate entity (for TMS / MHRA)
   --k_PI_NVT_SP_SUBSTANCE_VAR_SYN_ID    CONSTANT NUMBER := 8;      k_PI_NVT_SP_SUBSTANCE_VAR_SYN_CODE    CONSTANT VARCHAR2(50 CHAR) := 'SPN_SUB_VAR_SYN';   -- NEW Substance Variant Synonym as a separate entity (for TMS / MHRA)
   --k_PI_NVT_SP_NAME_SCI_ING_GRP_ID     CONSTANT NUMBER := 9;      k_PI_NVT_SP_NAME_SCI_ING_GRP_CODE     CONSTANT VARCHAR2(50 CHAR) := 'SPN_SCI_ING_GRP';   -- A User assigned name for a set of Ingredients only.  E.g. Cocodamol
   --k_PI_NVT_SP_NAME_NPCG_ID            CONSTANT NUMBER := 9;      k_PI_NVT_SP_NAME_NPCG_CODE            CONSTANT VARCHAR2(50 CHAR) := 'SPN_NPCG';          -- Non-Proprietery Combination Generic (set of Ingredients) (for Sentinel / MHRA)
   --k_PI_NVT_SP_NAME_ID                 CONSTANT NUMBER := 10;     k_PI_NVT_SP_NAME_CODE                 CONSTANT VARCHAR2(50 CHAR) := 'SPN_ING';           -- Ingredients
   --k_PI_NVT_SP_NAME_STR_ID             CONSTANT NUMBER := 30;     k_PI_NVT_SP_NAME_STR_CODE             CONSTANT VARCHAR2(50 CHAR) := 'SPN_ING_STR';       -- Ingredients + Strength
   --k_PI_NVT_SP_NAME_PHF_ID             CONSTANT NUMBER := 50;     k_PI_NVT_SP_NAME_PHF_CODE             CONSTANT VARCHAR2(50 CHAR) := 'SPN_ING_PHF';       -- Ingredients + Pharm Form
   --k_PI_NVT_SP_NAME_STR_PHF_ID         CONSTANT NUMBER := 70;     k_PI_NVT_SP_NAME_STR_PHF_CODE         CONSTANT VARCHAR2(50 CHAR) := 'SPN_ING_STR_PHF';   -- Ingredients + Strength + Pharm Form
   --k_PI_NVT_SP_USER_DEFINED_ID         CONSTANT NUMBER := 90;     k_PI_NVT_SP_USER_DEFINED_CODE         CONSTANT VARCHAR2(50 CHAR) := 'SPN_USR';
   --k_PI_NVT_PR_GRP_BRAND_FAMILY_ID     CONSTANT NUMBER := 100;    k_PI_NVT_PR_GRP_BRAND_FAMILY_CODE     CONSTANT VARCHAR2(50 CHAR) := 'GRP_FAMILY';           -- Product Group / Family
   --k_PI_NVT_PR_GRP_PBG_ID              CONSTANT NUMBER := 100;    k_PI_NVT_PR_GRP_PBG_CODE              CONSTANT VARCHAR2(50 CHAR) := 'GRP_PBG';              -- Product Brand Group (for Sentinel / MHRA)

   -- New:

    k_pi_nvt_unknown_id constant number := 0;
    k_pi_nvt_unknown_code constant varchar2(200 char) := 'UNKNOWN';          --Unknown
    k_pi_nvt_unspecific_id constant number := 2;
    k_pi_nvt_unspecific_code constant varchar2(200 char) := 'UNSPECIFIC';          --Unspecific
   
   -- Scientific Product Name Variation Types - Substance sits at the generic end of the spectrum, because there is no Brand, Strength or Pharm form information
    k_pi_nvt_sp_substance_group_id constant number := 3;
    k_pi_nvt_sp_substance_group_code constant varchar2(50 char) := 'SPN_SUB_GRP';       -- Substance Group (to contain Substances, Variants, etc.)
   
   -- PI Product Name Variation Types - types after this point also carry brand information
    k_pi_nvt_pr_grp_who_sdg_id constant number := 95;
    k_pi_nvt_pr_grp_who_sdg_code constant varchar2(50 char) := 'GRP_WHODD';            -- WHO DD Standard Drug Groupings (SDG)

   -- From spreadsheet
    k_pi_nvt_spn_sub_id constant number := 5;
    k_pi_nvt_spn_sub_code constant varchar2(200 char) := 'SPN_SUB';          --Substance
    k_pi_nvt_spn_sub_syn_id constant number := 6;
    k_pi_nvt_spn_sub_syn_code constant varchar2(200 char) := 'SPN_SUB_SYN';          --Substance Synonym
    k_pi_nvt_spn_sub_var_id constant number := 7;
    k_pi_nvt_spn_sub_var_code constant varchar2(200 char) := 'SPN_SUB_VAR';          --Substance Variant
    k_pi_nvt_spn_sub_var_syn_id constant number := 8;
    k_pi_nvt_spn_sub_var_syn_code constant varchar2(200 char) := 'SPN_SUB_VAR_SYN';          --Substance Variant Synonym
    k_pi_nvt_spn_sig_id constant number := 9;
    k_pi_nvt_spn_sig_code constant varchar2(200 char) := 'SPN_SIG';          --Scientific Ingredient Group (SIG)
    k_pi_nvt_spn_ing_id constant number := 10;
    k_pi_nvt_spn_ing_code constant varchar2(200 char) := 'SPN_ING';          --Scientific Product Ingredients
    k_pi_nvt_spn_ing_str_id constant number := 30;
    k_pi_nvt_spn_ing_str_code constant varchar2(200 char) := 'SPN_ING_STR';          --Scientific Product Ingredients + Strength
    k_pi_nvt_spn_ing_phf_id constant number := 50;
    k_pi_nvt_spn_ing_phf_code constant varchar2(200 char) := 'SPN_ING_PHF';          --Scientific Product Ingredients + Pharm Form
    k_pi_nvt_spn_ing_str_phf_id constant number := 70;
    k_pi_nvt_spn_ing_str_phf_code constant varchar2(200 char) := 'SPN_ING_STR_PHF';          --Scientific Product Ingredients + Strength + Pharm Form
    k_pi_nvt_spn_usr_id constant number := 90;
    k_pi_nvt_spn_usr_code constant varchar2(200 char) := 'SPN_USR';          --Scientific Product User Defined
    k_pi_nvt_grp_pgr_id constant number := 100;
    k_pi_nvt_grp_pgr_code constant varchar2(200 char) := 'GRP_PGR';          --Product Group / Family (PGR)
    k_pi_nvt_mp_pn_cnp_id constant number := 110;
    k_pi_nvt_mp_pn_cnp_code constant varchar2(200 char) := 'MP_PN_CNP';          --Medicinal Product + Company Name Part
    k_pi_nvt_mp_pn_tmp_id constant number := 111;
    k_pi_nvt_mp_pn_tmp_code constant varchar2(200 char) := 'MP_PN_TMP';          --Medicinal Product + Trademark Name Part
    k_pi_nvt_mp_pn_inp_id constant number := 112;
    k_pi_nvt_mp_pn_inp_code constant varchar2(200 char) := 'MP_PN_INP';          --Medicinal Product + Invented Name Part
    k_pi_nvt_mp_pn_chn_id constant number := 113;
    k_pi_nvt_mp_pn_chn_code constant varchar2(200 char) := 'MP_PN_CHN';          --Medicinal Product + Child Name Part
    k_pi_nvt_mp_pn_gnp_id constant number := 114;
    k_pi_nvt_mp_pn_gnp_code constant varchar2(200 char) := 'MP_PN_GNP';          --Medicinal Product + Generic Name Part
    k_pi_nvt_mp_pn_snp_id constant number := 115;
    k_pi_nvt_mp_pn_snp_code constant varchar2(200 char) := 'MP_PN_SNP';          --Medicinal Product + Short Name Part
    k_pi_nvt_mp_pn_onp_id constant number := 116;
    k_pi_nvt_mp_pn_onp_code constant varchar2(200 char) := 'MP_PN_ONP';          --Medicinal Product + Other Name Part
    k_pi_nvt_mp_pn_sci_id constant number := 117;
    k_pi_nvt_mp_pn_sci_code constant varchar2(200 char) := 'MP_PN_SCI';          --Medicinal Product + Scientific Name Part
    k_pi_nvt_mp_pn_fmp_id constant number := 118;
    k_pi_nvt_mp_pn_fmp_code constant varchar2(200 char) := 'MP_PN_FMP';          --Medicinal Product + Formulation Part
    k_pi_nvt_mp_pn_dnp_id constant number := 119;
    k_pi_nvt_mp_pn_dnp_code constant varchar2(200 char) := 'MP_PN_DNP';          --Medicinal Product + Device Part
    k_pi_nvt_mp_pn_cnp_tit_id constant number := 120;
    k_pi_nvt_mp_pn_cnp_tit_code constant varchar2(200 char) := 'MP_PN_CNP_TIT';          --Medicinal Product + Company Name Part + Master Title
    k_pi_nvt_mp_pn_cnp_tmp_id constant number := 121;
    k_pi_nvt_mp_pn_cnp_tmp_code constant varchar2(200 char) := 'MP_PN_CNP_TMP';          --Medicinal Product + Company Name Part + Trademark Name Part
    k_pi_nvt_mp_pn_cnp_inp_id constant number := 122;
    k_pi_nvt_mp_pn_cnp_inp_code constant varchar2(200 char) := 'MP_PN_CNP_INP';          --Medicinal Product + Company Name Part + Invented Name Part
    k_pi_nvt_mp_pn_cnp_chn_id constant number := 123;
    k_pi_nvt_mp_pn_cnp_chn_code constant varchar2(200 char) := 'MP_PN_CNP_CHN';          --Medicinal Product + Company Name Part + Child Name Part
    k_pi_nvt_mp_pn_cnp_gnp_id constant number := 124;
    k_pi_nvt_mp_pn_cnp_gnp_code constant varchar2(200 char) := 'MP_PN_CNP_GNP';          --Medicinal Product + Company Name Part + Generic Name Part
    k_pi_nvt_mp_pn_cnp_snp_id constant number := 125;
    k_pi_nvt_mp_pn_cnp_snp_code constant varchar2(200 char) := 'MP_PN_CNP_SNP';          --Medicinal Product + Company Name Part + Short Name Part
    k_pi_nvt_mp_pn_cnp_onp_id constant number := 126;
    k_pi_nvt_mp_pn_cnp_onp_code constant varchar2(200 char) := 'MP_PN_CNP_ONP';          --Medicinal Product + Company Name Part + Other Name Part
    k_pi_nvt_mp_pn_cnp_sci_id constant number := 127;
    k_pi_nvt_mp_pn_cnp_sci_code constant varchar2(200 char) := 'MP_PN_CNP_SCI';          --Medicinal Product + Company Name Part + Scientific Name Part
    k_pi_nvt_mp_pn_cnp_fmp_id constant number := 128;
    k_pi_nvt_mp_pn_cnp_fmp_code constant varchar2(200 char) := 'MP_PN_CNP_FMP';          --Medicinal Product + Company Name Part + Formulation Part
    k_pi_nvt_mp_pn_cnp_dnp_id constant number := 129;
    k_pi_nvt_mp_pn_cnp_dnp_code constant varchar2(200 char) := 'MP_PN_CNP_DNP';          --Medicinal Product + Company Name Part + Device Part
    k_pi_nvt_mp_pn_tit_str_id constant number := 130;
    k_pi_nvt_mp_pn_tit_str_code constant varchar2(200 char) := 'MP_PN_TIT_STR';          --Medicinal Product + Master Title + Strength
    k_pi_nvt_mp_pn_tmp_str_id constant number := 131;
    k_pi_nvt_mp_pn_tmp_str_code constant varchar2(200 char) := 'MP_PN_TMP_STR';          --Medicinal Product + Trademark Name Part + Strength
    k_pi_nvt_mp_pn_inp_str_id constant number := 132;
    k_pi_nvt_mp_pn_inp_str_code constant varchar2(200 char) := 'MP_PN_INP_STR';          --Medicinal Product + Invented Name Part + Strength
    k_pi_nvt_mp_pn_chn_str_id constant number := 133;
    k_pi_nvt_mp_pn_chn_str_code constant varchar2(200 char) := 'MP_PN_CHN_STR';          --Medicinal Product + Child Name Part + Strength
    k_pi_nvt_mp_pn_gnp_str_id constant number := 134;
    k_pi_nvt_mp_pn_gnp_str_code constant varchar2(200 char) := 'MP_PN_GNP_STR';          --Medicinal Product + Generic Name Part + Strength
    k_pi_nvt_mp_pn_snp_str_id constant number := 135;
    k_pi_nvt_mp_pn_snp_str_code constant varchar2(200 char) := 'MP_PN_SNP_STR';          --Medicinal Product + Short Name Part + Strength
    k_pi_nvt_mp_pn_onp_str_id constant number := 136;
    k_pi_nvt_mp_pn_onp_str_code constant varchar2(200 char) := 'MP_PN_ONP_STR';          --Medicinal Product + Other Name Part + Strength
    k_pi_nvt_mp_pn_sci_str_id constant number := 137;
    k_pi_nvt_mp_pn_sci_str_code constant varchar2(200 char) := 'MP_PN_SCI_STR';          --Medicinal Product + Scientific Name Part + Strength
    k_pi_nvt_mp_pn_fmp_str_id constant number := 138;
    k_pi_nvt_mp_pn_fmp_str_code constant varchar2(200 char) := 'MP_PN_FMP_STR';          --Medicinal Product + Formulation Part + Strength
    k_pi_nvt_mp_pn_dnp_str_id constant number := 139;
    k_pi_nvt_mp_pn_dnp_str_code constant varchar2(200 char) := 'MP_PN_DNP_STR';          --Medicinal Product + Device Part + Strength
    k_pi_nvt_mp_pn_cnp_tit_str_id constant number := 140;
    k_pi_nvt_mp_pn_cnp_tit_str_code constant varchar2(200 char) := 'MP_PN_CNP_TIT_STR';          --Medicinal Product + Company Name Part + Master Title + Strength
    k_pi_nvt_mp_pn_cnp_tmp_str_id constant number := 141;
    k_pi_nvt_mp_pn_cnp_tmp_str_code constant varchar2(200 char) := 'MP_PN_CNP_TMP_STR';          --Medicinal Product + Company Name Part + Trademark Name Part + Strength
    k_pi_nvt_mp_pn_cnp_inp_str_id constant number := 142;
    k_pi_nvt_mp_pn_cnp_inp_str_code constant varchar2(200 char) := 'MP_PN_CNP_INP_STR';          --Medicinal Product + Company Name Part + Invented Name Part + Strength
    k_pi_nvt_mp_pn_cnp_chn_str_id constant number := 143;
    k_pi_nvt_mp_pn_cnp_chn_str_code constant varchar2(200 char) := 'MP_PN_CNP_CHN_STR';          --Medicinal Product + Company Name Part + Child Name Part + Strength
    k_pi_nvt_mp_pn_cnp_gnp_str_id constant number := 144;
    k_pi_nvt_mp_pn_cnp_gnp_str_code constant varchar2(200 char) := 'MP_PN_CNP_GNP_STR';          --Medicinal Product + Company Name Part + Generic Name Part + Strength
    k_pi_nvt_mp_pn_cnp_snp_str_id constant number := 145;
    k_pi_nvt_mp_pn_cnp_snp_str_code constant varchar2(200 char) := 'MP_PN_CNP_SNP_STR';          --Medicinal Product + Company Name Part + Short Name Part + Strength
    k_pi_nvt_mp_pn_cnp_onp_str_id constant number := 146;
    k_pi_nvt_mp_pn_cnp_onp_str_code constant varchar2(200 char) := 'MP_PN_CNP_ONP_STR';          --Medicinal Product + Company Name Part + Other Name Part + Strength
    k_pi_nvt_mp_pn_cnp_sci_str_id constant number := 147;
    k_pi_nvt_mp_pn_cnp_sci_str_code constant varchar2(200 char) := 'MP_PN_CNP_SCI_STR';          --Medicinal Product + Company Name Part + Scientific Name Part + Strength
    k_pi_nvt_mp_pn_cnp_fmp_str_id constant number := 148;
    k_pi_nvt_mp_pn_cnp_fmp_str_code constant varchar2(200 char) := 'MP_PN_CNP_FMP_STR';          --Medicinal Product + Company Name Part + Formulation Part + Strength
    k_pi_nvt_mp_pn_cnp_dnp_str_id constant number := 149;
    k_pi_nvt_mp_pn_cnp_dnp_str_code constant varchar2(200 char) := 'MP_PN_CNP_DNP_STR';          --Medicinal Product + Company Name Part + Device Part + Strength
    k_pi_nvt_mp_pn_tit_phf_id constant number := 150;
    k_pi_nvt_mp_pn_tit_phf_code constant varchar2(200 char) := 'MP_PN_TIT_PHF';          --Medicinal Product + Master Title + Pharm Form
    k_pi_nvt_mp_pn_tmp_phf_id constant number := 151;
    k_pi_nvt_mp_pn_tmp_phf_code constant varchar2(200 char) := 'MP_PN_TMP_PHF';          --Medicinal Product + Trademark Name Part + Pharm Form
    k_pi_nvt_mp_pn_inp_phf_id constant number := 152;
    k_pi_nvt_mp_pn_inp_phf_code constant varchar2(200 char) := 'MP_PN_INP_PHF';          --Medicinal Product + Invented Name Part + Pharm Form
    k_pi_nvt_mp_pn_chn_phf_id constant number := 153;
    k_pi_nvt_mp_pn_chn_phf_code constant varchar2(200 char) := 'MP_PN_CHN_PHF';          --Medicinal Product + Child Name Part + Pharm Form
    k_pi_nvt_mp_pn_gnp_phf_id constant number := 154;
    k_pi_nvt_mp_pn_gnp_phf_code constant varchar2(200 char) := 'MP_PN_GNP_PHF';          --Medicinal Product + Generic Name Part + Pharm Form
    k_pi_nvt_mp_pn_snp_phf_id constant number := 155;
    k_pi_nvt_mp_pn_snp_phf_code constant varchar2(200 char) := 'MP_PN_SNP_PHF';          --Medicinal Product + Short Name Part + Pharm Form
    k_pi_nvt_mp_pn_onp_phf_id constant number := 156;
    k_pi_nvt_mp_pn_onp_phf_code constant varchar2(200 char) := 'MP_PN_ONP_PHF';          --Medicinal Product + Other Name Part + Pharm Form
    k_pi_nvt_mp_pn_sci_phf_id constant number := 157;
    k_pi_nvt_mp_pn_sci_phf_code constant varchar2(200 char) := 'MP_PN_SCI_PHF';          --Medicinal Product + Scientific Name Part + Pharm Form
    k_pi_nvt_mp_pn_fmp_phf_id constant number := 158;
    k_pi_nvt_mp_pn_fmp_phf_code constant varchar2(200 char) := 'MP_PN_FMP_PHF';          --Medicinal Product + Formulation Part + Pharm Form
    k_pi_nvt_mp_pn_dnp_phf_id constant number := 159;
    k_pi_nvt_mp_pn_dnp_phf_code constant varchar2(200 char) := 'MP_PN_DNP_PHF';          --Medicinal Product + Device Part + Pharm Form
    k_pi_nvt_mp_pn_cnp_tit_phf_id constant number := 160;
    k_pi_nvt_mp_pn_cnp_tit_phf_code constant varchar2(200 char) := 'MP_PN_CNP_TIT_PHF';          --Medicinal Product + Company Name Part + Master Title + Pharm Form
    k_pi_nvt_mp_pn_cnp_tmp_phf_id constant number := 161;
    k_pi_nvt_mp_pn_cnp_tmp_phf_code constant varchar2(200 char) := 'MP_PN_CNP_TMP_PHF';          --Medicinal Product + Company Name Part + Trademark Name Part + Pharm Form
    k_pi_nvt_mp_pn_cnp_inp_phf_id constant number := 162;
    k_pi_nvt_mp_pn_cnp_inp_phf_code constant varchar2(200 char) := 'MP_PN_CNP_INP_PHF';          --Medicinal Product + Company Name Part + Invented Name Part + Pharm Form
    k_pi_nvt_mp_pn_cnp_chn_phf_id constant number := 163;
    k_pi_nvt_mp_pn_cnp_chn_phf_code constant varchar2(200 char) := 'MP_PN_CNP_CHN_PHF';          --Medicinal Product + Company Name Part + Child Name Part + Pharm Form
    k_pi_nvt_mp_pn_cnp_gnp_phf_id constant number := 164;
    k_pi_nvt_mp_pn_cnp_gnp_phf_code constant varchar2(200 char) := 'MP_PN_CNP_GNP_PHF';          --Medicinal Product + Company Name Part + Generic Name Part + Pharm Form
    k_pi_nvt_mp_pn_cnp_snp_phf_id constant number := 165;
    k_pi_nvt_mp_pn_cnp_snp_phf_code constant varchar2(200 char) := 'MP_PN_CNP_SNP_PHF';          --Medicinal Product + Company Name Part + Short Name Part + Pharm Form
    k_pi_nvt_mp_pn_cnp_onp_phf_id constant number := 166;
    k_pi_nvt_mp_pn_cnp_onp_phf_code constant varchar2(200 char) := 'MP_PN_CNP_ONP_PHF';          --Medicinal Product + Company Name Part + Other Name Part + Pharm Form
    k_pi_nvt_mp_pn_cnp_sci_phf_id constant number := 167;
    k_pi_nvt_mp_pn_cnp_sci_phf_code constant varchar2(200 char) := 'MP_PN_CNP_SCI_PHF';          --Medicinal Product + Company Name Part + Scientific Name Part + Pharm Form
    k_pi_nvt_mp_pn_cnp_fmp_phf_id constant number := 168;
    k_pi_nvt_mp_pn_cnp_fmp_phf_code constant varchar2(200 char) := 'MP_PN_CNP_FMP_PHF';          --Medicinal Product + Company Name Part + Formulation Part + Pharm Form
    k_pi_nvt_mp_pn_cnp_dnp_phf_id constant number := 169;
    k_pi_nvt_mp_pn_cnp_dnp_phf_code constant varchar2(200 char) := 'MP_PN_CNP_DNP_PHF';          --Medicinal Product + Company Name Part + Device Part + Pharm Form
    k_pi_nvt_mp_pn_tit_str_phf_id constant number := 170;
    k_pi_nvt_mp_pn_tit_str_phf_code constant varchar2(200 char) := 'MP_PN_TIT_STR_PHF';          --Medicinal Product + Master Title + Strength + Pharm Form
    k_pi_nvt_mp_pn_tmp_str_phf_id constant number := 171;
    k_pi_nvt_mp_pn_tmp_str_phf_code constant varchar2(200 char) := 'MP_PN_TMP_STR_PHF';          --Medicinal Product + Trademark Name Part + Strength + Pharm Form
    k_pi_nvt_mp_pn_inp_str_phf_id constant number := 172;
    k_pi_nvt_mp_pn_inp_str_phf_code constant varchar2(200 char) := 'MP_PN_INP_STR_PHF';          --Medicinal Product + Invented Name Part + Strength + Pharm Form
    k_pi_nvt_mp_pn_chn_str_phf_id constant number := 173;
    k_pi_nvt_mp_pn_chn_str_phf_code constant varchar2(200 char) := 'MP_PN_CHN_STR_PHF';          --Medicinal Product + Child Name Part + Strength + Pharm Form
    k_pi_nvt_mp_pn_gnp_str_phf_id constant number := 174;
    k_pi_nvt_mp_pn_gnp_str_phf_code constant varchar2(200 char) := 'MP_PN_GNP_STR_PHF';          --Medicinal Product + Generic Name Part + Strength + Pharm Form
    k_pi_nvt_mp_pn_snp_str_phf_id constant number := 175;
    k_pi_nvt_mp_pn_snp_str_phf_code constant varchar2(200 char) := 'MP_PN_SNP_STR_PHF';          --Medicinal Product + Short Name Part + Strength + Pharm Form
    k_pi_nvt_mp_pn_onp_str_phf_id constant number := 176;
    k_pi_nvt_mp_pn_onp_str_phf_code constant varchar2(200 char) := 'MP_PN_ONP_STR_PHF';          --Medicinal Product + Other Name Part + Strength + Pharm Form
    k_pi_nvt_mp_pn_sci_str_phf_id constant number := 177;
    k_pi_nvt_mp_pn_sci_str_phf_code constant varchar2(200 char) := 'MP_PN_SCI_STR_PHF';          --Medicinal Product + Scientific Name Part + Strength + Pharm Form
    k_pi_nvt_mp_pn_fmp_str_phf_id constant number := 178;
    k_pi_nvt_mp_pn_fmp_str_phf_code constant varchar2(200 char) := 'MP_PN_FMP_STR_PHF';          --Medicinal Product + Formulation Part + Strength + Pharm Form
    k_pi_nvt_mp_pn_dnp_str_phf_id constant number := 179;
    k_pi_nvt_mp_pn_dnp_str_phf_code constant varchar2(200 char) := 'MP_PN_DNP_STR_PHF';          --Medicinal Product + Device Part + Strength + Pharm Form
    k_pi_nvt_mp_pn_cnp_tit_str_phf_id constant number := 180;
    k_pi_nvt_mp_pn_cnp_tit_str_phf_code constant varchar2(200 char) := 'MP_PN_CNP_TIT_STR_PHF';          --Medicinal Product + Company Name Part + Master Title + Strength + Pharm Form
    k_pi_nvt_mp_pn_cnp_tmp_str_phf_id constant number := 181;
    k_pi_nvt_mp_pn_cnp_tmp_str_phf_code constant varchar2(200 char) := 'MP_PN_CNP_TMP_STR_PHF';          --Medicinal Product + Company Name Part + Trademark Name Part + Strength + Pharm Form
    k_pi_nvt_mp_pn_cnp_inp_str_phf_id constant number := 182;
    k_pi_nvt_mp_pn_cnp_inp_str_phf_code constant varchar2(200 char) := 'MP_PN_CNP_INP_STR_PHF';          --Medicinal Product + Company Name Part + Invented Name Part + Strength + Pharm Form
    k_pi_nvt_mp_pn_cnp_chn_str_phf_id constant number := 183;
    k_pi_nvt_mp_pn_cnp_chn_str_phf_code constant varchar2(200 char) := 'MP_PN_CNP_CHN_STR_PHF';          --Medicinal Product + Company Name Part + Child Name Part + Strength + Pharm Form
    k_pi_nvt_mp_pn_cnp_gnp_str_phf_id constant number := 184;
    k_pi_nvt_mp_pn_cnp_gnp_str_phf_code constant varchar2(200 char) := 'MP_PN_CNP_GNP_STR_PHF';          --Medicinal Product + Company Name Part + Generic Name Part + Strength + Pharm Form
    k_pi_nvt_mp_pn_cnp_snp_str_phf_id constant number := 185;
    k_pi_nvt_mp_pn_cnp_snp_str_phf_code constant varchar2(200 char) := 'MP_PN_CNP_SNP_STR_PHF';          --Medicinal Product + Company Name Part + Short Name Part + Strength + Pharm Form
    k_pi_nvt_mp_pn_cnp_onp_str_phf_id constant number := 186;
    k_pi_nvt_mp_pn_cnp_onp_str_phf_code constant varchar2(200 char) := 'MP_PN_CNP_ONP_STR_PHF';          --Medicinal Product + Company Name Part + Other Name Part + Strength + Pharm Form
    k_pi_nvt_mp_pn_cnp_sci_str_phf_id constant number := 187;
    k_pi_nvt_mp_pn_cnp_sci_str_phf_code constant varchar2(200 char) := 'MP_PN_CNP_SCI_STR_PHF';          --Medicinal Product + Company Name Part + Scientific Name Part + Strength + Pharm Form
    k_pi_nvt_mp_pn_cnp_fmp_str_phf_id constant number := 188;
    k_pi_nvt_mp_pn_cnp_fmp_str_phf_code constant varchar2(200 char) := 'MP_PN_CNP_FMP_STR_PHF';          --Medicinal Product + Company Name Part + Formulation Part + Strength + Pharm Form
    k_pi_nvt_mp_pn_cnp_dnp_str_phf_id constant number := 189;
    k_pi_nvt_mp_pn_cnp_dnp_str_phf_code constant varchar2(200 char) := 'MP_PN_CNP_DNP_STR_PHF';          --Medicinal Product + Company Name Part + Device Part + Strength + Pharm Form

    k_pi_nvt_lic_auth_num_id constant number := 192;
    k_pi_nvt_lic_auth_num_code constant varchar2(200 char) := 'LIC_AUTH_NUM_CODE';           -- License Authorisation Number
    k_pi_nvt_lic_auth_num_country_id constant number := 193;
    k_pi_nvt_lic_auth_num_country_code constant varchar2(200 char) := 'LIC_AUTH_NUM_COUNTRY';   -- License Authorisation Country + Number
    k_pi_nvt_lic_id constant number := 194;
    k_pi_nvt_lic_code constant varchar2(200 char) := 'LIC';                    -- License 1:1

    k_pi_nvt_mp_mpid_id constant number := 195;
    k_pi_nvt_mp_mpid_code constant varchar2(200 char) := 'MP_MPID';          --Specific Medicinal Product (MPID)
    k_pi_nvt_mp_phpid_id constant number := 197;
    k_pi_nvt_mp_phpid_code constant varchar2(200 char) := 'MP_PHPID';          --Specific Pharmaceutical Product (PhPID)
    k_pi_nvt_prn_usr_id constant number := 199;
    k_pi_nvt_prn_usr_code constant varchar2(200 char) := 'PRN_USR';          --Product Presentation Name User Defined

   -- Devices

    k_pi_nvt_dev_pn_id constant number := 200;
    k_pi_nvt_dev_pn_code constant varchar2(200 char) := 'DEV_PN';          --Device Product
    k_pi_nvt_dev_pn_mfr_id constant number := 201;
    k_pi_nvt_dev_pn_mfr_code constant varchar2(200 char) := 'DEV_PN_MFR';          --Device Product + Manufacturer
    k_pi_nvt_dev_pn_trade_id constant number := 202;
    k_pi_nvt_dev_pn_trade_code constant varchar2(200 char) := 'DEV_PN_TRADE';          --Device Product + Trademark
    k_pi_nvt_dev_pn_trade_mfr_id constant number := 203;
    k_pi_nvt_dev_pn_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TRADE_MFR';          --Device Product + Trademark + Manufacturer
    k_pi_nvt_dev_pn_model_id constant number := 204;
    k_pi_nvt_dev_pn_model_code constant varchar2(200 char) := 'DEV_PN_MODEL';          --Device Product + Model
    k_pi_nvt_dev_pn_model_mfr_id constant number := 205;
    k_pi_nvt_dev_pn_model_mfr_code constant varchar2(200 char) := 'DEV_PN_MODEL_MFR';          --Device Product + Model + Manufacturer
    k_pi_nvt_dev_pn_model_trade_id constant number := 206;
    k_pi_nvt_dev_pn_model_trade_code constant varchar2(200 char) := 'DEV_PN_MODEL_TRADE';          --Device Product + Model + Trademark
    k_pi_nvt_dev_pn_model_trade_mfr_id constant number := 207;
    k_pi_nvt_dev_pn_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_MODEL_TRADE_MFR';          --Device Product + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_type_id constant number := 208;
    k_pi_nvt_dev_pn_type_code constant varchar2(200 char) := 'DEV_PN_TYPE';          --Device Product + Type
    k_pi_nvt_dev_pn_type_mfr_id constant number := 209;
    k_pi_nvt_dev_pn_type_mfr_code constant varchar2(200 char) := 'DEV_PN_TYPE_MFR';          --Device Product + Type + Manufacturer
    k_pi_nvt_dev_pn_type_trade_id constant number := 210;
    k_pi_nvt_dev_pn_type_trade_code constant varchar2(200 char) := 'DEV_PN_TYPE_TRADE';          --Device Product + Type + Trademark
    k_pi_nvt_dev_pn_type_trade_mfr_id constant number := 211;
    k_pi_nvt_dev_pn_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TYPE_TRADE_MFR';          --Device Product + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_type_model_id constant number := 212;
    k_pi_nvt_dev_pn_type_model_code constant varchar2(200 char) := 'DEV_PN_TYPE_MODEL';          --Device Product + Type + Model
    k_pi_nvt_dev_pn_type_model_mfr_id constant number := 213;
    k_pi_nvt_dev_pn_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TYPE_MODEL_MFR';          --Device Product + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_type_model_trade_id constant number := 214;
    k_pi_nvt_dev_pn_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_TYPE_MODEL_TRADE';          --Device Product + Type + Model + Trademark
    k_pi_nvt_dev_pn_type_model_trade_mfr_id constant number := 215;
    k_pi_nvt_dev_pn_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TYPE_MODEL_TRADE_MFR';          --Device Product + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_subtype_id constant number := 216;
    k_pi_nvt_dev_pn_subtype_code constant varchar2(200 char) := 'DEV_PN_SUBTYPE';          --Device Product + Sub Type
    k_pi_nvt_dev_pn_subtype_mfr_id constant number := 217;
    k_pi_nvt_dev_pn_subtype_mfr_code constant varchar2(200 char) := 'DEV_PN_SUBTYPE_MFR';          --Device Product + Sub Type + Manufacturer
    k_pi_nvt_dev_pn_subtype_trade_id constant number := 218;
    k_pi_nvt_dev_pn_subtype_trade_code constant varchar2(200 char) := 'DEV_PN_SUBTYPE_TRADE';          --Device Product + Sub Type + Trademark
    k_pi_nvt_dev_pn_subtype_trade_mfr_id constant number := 219;
    k_pi_nvt_dev_pn_subtype_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_SUBTYPE_TRADE_MFR';          --Device Product + Sub Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_subtype_model_id constant number := 220;
    k_pi_nvt_dev_pn_subtype_model_code constant varchar2(200 char) := 'DEV_PN_SUBTYPE_MODEL';          --Device Product + Sub Type + Model
    k_pi_nvt_dev_pn_subtype_model_mfr_id constant number := 221;
    k_pi_nvt_dev_pn_subtype_model_mfr_code constant varchar2(200 char) := 'DEV_PN_SUBTYPE_MODEL_MFR';          --Device Product + Sub Type + Model + Manufacturer
    k_pi_nvt_dev_pn_subtype_model_trade_id constant number := 222;
    k_pi_nvt_dev_pn_subtype_model_trade_code constant varchar2(200 char) := 'DEV_PN_SUBTYPE_MODEL_TRADE';          --Device Product + Sub Type + Model + Trademark
    k_pi_nvt_dev_pn_subtype_model_trade_mfr_id constant number := 223;
    k_pi_nvt_dev_pn_subtype_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_SUBTYPE_MODEL_TRADE_MFR';          --Device Product + Sub Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_subtype_type_id constant number := 224;
    k_pi_nvt_dev_pn_subtype_type_code constant varchar2(200 char) := 'DEV_PN_SUBTYPE_TYPE';          --Device Product + Sub Type + Type
    k_pi_nvt_dev_pn_subtype_type_mfr_id constant number := 225;
    k_pi_nvt_dev_pn_subtype_type_mfr_code constant varchar2(200 char) := 'DEV_PN_SUBTYPE_TYPE_MFR';          --Device Product + Sub Type + Type + Manufacturer
    k_pi_nvt_dev_pn_subtype_type_trade_id constant number := 226;
    k_pi_nvt_dev_pn_subtype_type_trade_code constant varchar2(200 char) := 'DEV_PN_SUBTYPE_TYPE_TRADE';          --Device Product + Sub Type + Type + Trademark
    k_pi_nvt_dev_pn_subtype_type_trade_mfr_id constant number := 227;
    k_pi_nvt_dev_pn_subtype_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_SUBTYPE_TYPE_TRADE_MFR';          --Device Product + Sub Type + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_subtype_type_model_id constant number := 228;
    k_pi_nvt_dev_pn_subtype_type_model_code constant varchar2(200 char) := 'DEV_PN_SUBTYPE_TYPE_MODEL';          --Device Product + Sub Type + Type + Model
    k_pi_nvt_dev_pn_subtype_type_model_mfr_id constant number := 229;
    k_pi_nvt_dev_pn_subtype_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_SUBTYPE_TYPE_MODEL_MFR';          --Device Product + Sub Type + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_subtype_type_model_trade_id constant number := 230;
    k_pi_nvt_dev_pn_subtype_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_SUBTYPE_TYPE_MODEL_TRADE';          --Device Product + Sub Type + Type + Model + Trademark
    k_pi_nvt_dev_pn_subtype_type_model_trade_mfr_id constant number := 231;
    k_pi_nvt_dev_pn_subtype_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_SUBTYPE_TYPE_MODEL_TRADE_MFR';          --Device Product + Sub Type + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_list_id constant number := 232;
    k_pi_nvt_dev_pn_list_code constant varchar2(200 char) := 'DEV_PN_LIST';          --Device Product + Listing Num
    k_pi_nvt_dev_pn_list_mfr_id constant number := 233;
    k_pi_nvt_dev_pn_list_mfr_code constant varchar2(200 char) := 'DEV_PN_LIST_MFR';          --Device Product + Listing Num + Manufacturer
    k_pi_nvt_dev_pn_list_trade_id constant number := 234;
    k_pi_nvt_dev_pn_list_trade_code constant varchar2(200 char) := 'DEV_PN_LIST_TRADE';          --Device Product + Listing Num + Trademark
    k_pi_nvt_dev_pn_list_trade_mfr_id constant number := 235;
    k_pi_nvt_dev_pn_list_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_LIST_TRADE_MFR';          --Device Product + Listing Num + Trademark + Manufacturer
    k_pi_nvt_dev_pn_list_model_id constant number := 236;
    k_pi_nvt_dev_pn_list_model_code constant varchar2(200 char) := 'DEV_PN_LIST_MODEL';          --Device Product + Listing Num + Model
    k_pi_nvt_dev_pn_list_model_mfr_id constant number := 237;
    k_pi_nvt_dev_pn_list_model_mfr_code constant varchar2(200 char) := 'DEV_PN_LIST_MODEL_MFR';          --Device Product + Listing Num + Model + Manufacturer
    k_pi_nvt_dev_pn_list_model_trade_id constant number := 238;
    k_pi_nvt_dev_pn_list_model_trade_code constant varchar2(200 char) := 'DEV_PN_LIST_MODEL_TRADE';          --Device Product + Listing Num + Model + Trademark
    k_pi_nvt_dev_pn_list_model_trade_mfr_id constant number := 239;
    k_pi_nvt_dev_pn_list_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_LIST_MODEL_TRADE_MFR';          --Device Product + Listing Num + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_list_type_id constant number := 240;
    k_pi_nvt_dev_pn_list_type_code constant varchar2(200 char) := 'DEV_PN_LIST_TYPE';          --Device Product + Listing Num + Type
    k_pi_nvt_dev_pn_list_type_mfr_id constant number := 241;
    k_pi_nvt_dev_pn_list_type_mfr_code constant varchar2(200 char) := 'DEV_PN_LIST_TYPE_MFR';          --Device Product + Listing Num + Type + Manufacturer
    k_pi_nvt_dev_pn_list_type_trade_id constant number := 242;
    k_pi_nvt_dev_pn_list_type_trade_code constant varchar2(200 char) := 'DEV_PN_LIST_TYPE_TRADE';          --Device Product + Listing Num + Type + Trademark
    k_pi_nvt_dev_pn_list_type_trade_mfr_id constant number := 243;
    k_pi_nvt_dev_pn_list_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_LIST_TYPE_TRADE_MFR';          --Device Product + Listing Num + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_list_type_model_id constant number := 244;
    k_pi_nvt_dev_pn_list_type_model_code constant varchar2(200 char) := 'DEV_PN_LIST_TYPE_MODEL';          --Device Product + Listing Num + Type + Model
    k_pi_nvt_dev_pn_list_type_model_mfr_id constant number := 245;
    k_pi_nvt_dev_pn_list_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_LIST_TYPE_MODEL_MFR';          --Device Product + Listing Num + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_list_type_model_trade_id constant number := 246;
    k_pi_nvt_dev_pn_list_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_LIST_TYPE_MODEL_TRADE';          --Device Product + Listing Num + Type + Model + Trademark
    k_pi_nvt_dev_pn_list_type_model_trade_mfr_id constant number := 247;
    k_pi_nvt_dev_pn_list_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_LIST_TYPE_MODEL_TRADE_MFR';          --Device Product + Listing Num + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_list_subtype_id constant number := 248;
    k_pi_nvt_dev_pn_list_subtype_code constant varchar2(200 char) := 'DEV_PN_LIST_SUBTYPE';          --Device Product + Listing Num + Sub Type
    k_pi_nvt_dev_pn_list_subtype_mfr_id constant number := 249;
    k_pi_nvt_dev_pn_list_subtype_mfr_code constant varchar2(200 char) := 'DEV_PN_LIST_SUBTYPE_MFR';          --Device Product + Listing Num + Sub Type + Manufacturer
    k_pi_nvt_dev_pn_list_subtype_trade_id constant number := 250;
    k_pi_nvt_dev_pn_list_subtype_trade_code constant varchar2(200 char) := 'DEV_PN_LIST_SUBTYPE_TRADE';          --Device Product + Listing Num + Sub Type + Trademark
    k_pi_nvt_dev_pn_list_subtype_trade_mfr_id constant number := 251;
    k_pi_nvt_dev_pn_list_subtype_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_LIST_SUBTYPE_TRADE_MFR';          --Device Product + Listing Num + Sub Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_list_subtype_model_id constant number := 252;
    k_pi_nvt_dev_pn_list_subtype_model_code constant varchar2(200 char) := 'DEV_PN_LIST_SUBTYPE_MODEL';          --Device Product + Listing Num + Sub Type + Model
    k_pi_nvt_dev_pn_list_subtype_model_mfr_id constant number := 253;
    k_pi_nvt_dev_pn_list_subtype_model_mfr_code constant varchar2(200 char) := 'DEV_PN_LIST_SUBTYPE_MODEL_MFR';          --Device Product + Listing Num + Sub Type + Model + Manufacturer
    k_pi_nvt_dev_pn_list_subtype_model_trade_id constant number := 254;
    k_pi_nvt_dev_pn_list_subtype_model_trade_code constant varchar2(200 char) := 'DEV_PN_LIST_SUBTYPE_MODEL_TRADE';          --Device Product + Listing Num + Sub Type + Model + Trademark
    k_pi_nvt_dev_pn_list_subtype_model_trade_mfr_id constant number := 255;
    k_pi_nvt_dev_pn_list_subtype_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_LIST_SUBTYPE_MODEL_TRADE_MFR';          --Device Product + Listing Num + Sub Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_list_subtype_type_id constant number := 256;
    k_pi_nvt_dev_pn_list_subtype_type_code constant varchar2(200 char) := 'DEV_PN_LIST_SUBTYPE_TYPE';          --Device Product + Listing Num + Sub Type + Type
    k_pi_nvt_dev_pn_list_subtype_type_mfr_id constant number := 257;
    k_pi_nvt_dev_pn_list_subtype_type_mfr_code constant varchar2(200 char) := 'DEV_PN_LIST_SUBTYPE_TYPE_MFR';          --Device Product + Listing Num + Sub Type + Type + Manufacturer
    k_pi_nvt_dev_pn_list_subtype_type_trade_id constant number := 258;
    k_pi_nvt_dev_pn_list_subtype_type_trade_code constant varchar2(200 char) := 'DEV_PN_LIST_SUBTYPE_TYPE_TRADE';          --Device Product + Listing Num + Sub Type + Type + Trademark
    k_pi_nvt_dev_pn_list_subtype_type_trade_mfr_id constant number := 259;
    k_pi_nvt_dev_pn_list_subtype_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_LIST_SUBTYPE_TYPE_TRADE_MFR';          --Device Product + Listing Num + Sub Type + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_list_subtype_type_model_id constant number := 260;
    k_pi_nvt_dev_pn_list_subtype_type_model_code constant varchar2(200 char) := 'DEV_PN_LIST_SUBTYPE_TYPE_MODEL';          --Device Product + Listing Num + Sub Type + Type + Model
    k_pi_nvt_dev_pn_list_subtype_type_model_mfr_id constant number := 261;
    k_pi_nvt_dev_pn_list_subtype_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_LIST_SUBTYPE_TYPE_MODEL_MFR';          --Device Product + Listing Num + Sub Type + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_list_subtype_type_model_trade_id constant number := 262;
    k_pi_nvt_dev_pn_list_subtype_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_LIST_SUBTYPE_TYPE_MODEL_TRADE';          --Device Product + Listing Num + Sub Type + Type + Model + Trademark
    k_pi_nvt_dev_pn_list_subtype_type_model_trade_mfr_id constant number := 263;
    k_pi_nvt_dev_pn_list_subtype_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_LIST_SUBTYPE_TYPE_MODEL_TRADE_MFR';          --Device Product + Listing Num + Sub Type + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_identifier_id constant number := 264;
    k_pi_nvt_dev_pn_identifier_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER';          --Device Product + Identifier
    k_pi_nvt_dev_pn_identifier_mfr_id constant number := 265;
    k_pi_nvt_dev_pn_identifier_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_MFR';          --Device Product + Identifier + Manufacturer
    k_pi_nvt_dev_pn_identifier_trade_id constant number := 266;
    k_pi_nvt_dev_pn_identifier_trade_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_TRADE';          --Device Product + Identifier + Trademark
    k_pi_nvt_dev_pn_identifier_trade_mfr_id constant number := 267;
    k_pi_nvt_dev_pn_identifier_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_TRADE_MFR';          --Device Product + Identifier + Trademark + Manufacturer
    k_pi_nvt_dev_pn_identifier_model_id constant number := 268;
    k_pi_nvt_dev_pn_identifier_model_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_MODEL';          --Device Product + Identifier + Model
    k_pi_nvt_dev_pn_identifier_model_mfr_id constant number := 269;
    k_pi_nvt_dev_pn_identifier_model_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_MODEL_MFR';          --Device Product + Identifier + Model + Manufacturer
    k_pi_nvt_dev_pn_identifier_model_trade_id constant number := 270;
    k_pi_nvt_dev_pn_identifier_model_trade_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_MODEL_TRADE';          --Device Product + Identifier + Model + Trademark
    k_pi_nvt_dev_pn_identifier_model_trade_mfr_id constant number := 271;
    k_pi_nvt_dev_pn_identifier_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_MODEL_TRADE_MFR';          --Device Product + Identifier + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_identifier_type_id constant number := 272;
    k_pi_nvt_dev_pn_identifier_type_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_TYPE';          --Device Product + Identifier + Type
    k_pi_nvt_dev_pn_identifier_type_mfr_id constant number := 273;
    k_pi_nvt_dev_pn_identifier_type_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_TYPE_MFR';          --Device Product + Identifier + Type + Manufacturer
    k_pi_nvt_dev_pn_identifier_type_trade_id constant number := 274;
    k_pi_nvt_dev_pn_identifier_type_trade_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_TYPE_TRADE';          --Device Product + Identifier + Type + Trademark
    k_pi_nvt_dev_pn_identifier_type_trade_mfr_id constant number := 275;
    k_pi_nvt_dev_pn_identifier_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_TYPE_TRADE_MFR';          --Device Product + Identifier + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_identifier_type_model_id constant number := 276;
    k_pi_nvt_dev_pn_identifier_type_model_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_TYPE_MODEL';          --Device Product + Identifier + Type + Model
    k_pi_nvt_dev_pn_identifier_type_model_mfr_id constant number := 277;
    k_pi_nvt_dev_pn_identifier_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_TYPE_MODEL_MFR';          --Device Product + Identifier + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_identifier_type_model_trade_id constant number := 278;
    k_pi_nvt_dev_pn_identifier_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_TYPE_MODEL_TRADE';          --Device Product + Identifier + Type + Model + Trademark
    k_pi_nvt_dev_pn_identifier_type_model_trade_mfr_id constant number := 279;
    k_pi_nvt_dev_pn_identifier_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_TYPE_MODEL_TRADE_MFR';          --Device Product + Identifier + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_identifier_subtype_id constant number := 280;
    k_pi_nvt_dev_pn_identifier_subtype_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_SUBTYPE';          --Device Product + Identifier + Sub Type
    k_pi_nvt_dev_pn_identifier_subtype_mfr_id constant number := 281;
    k_pi_nvt_dev_pn_identifier_subtype_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_SUBTYPE_MFR';          --Device Product + Identifier + Sub Type + Manufacturer
    k_pi_nvt_dev_pn_identifier_subtype_trade_id constant number := 282;
    k_pi_nvt_dev_pn_identifier_subtype_trade_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_SUBTYPE_TRADE';          --Device Product + Identifier + Sub Type + Trademark
    k_pi_nvt_dev_pn_identifier_subtype_trade_mfr_id constant number := 283;
    k_pi_nvt_dev_pn_identifier_subtype_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_SUBTYPE_TRADE_MFR';          --Device Product + Identifier + Sub Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_identifier_subtype_model_id constant number := 284;
    k_pi_nvt_dev_pn_identifier_subtype_model_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_SUBTYPE_MODEL';          --Device Product + Identifier + Sub Type + Model
    k_pi_nvt_dev_pn_identifier_subtype_model_mfr_id constant number := 285;
    k_pi_nvt_dev_pn_identifier_subtype_model_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_SUBTYPE_MODEL_MFR';          --Device Product + Identifier + Sub Type + Model + Manufacturer
    k_pi_nvt_dev_pn_identifier_subtype_model_trade_id constant number := 286;
    k_pi_nvt_dev_pn_identifier_subtype_model_trade_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_SUBTYPE_MODEL_TRADE';          --Device Product + Identifier + Sub Type + Model + Trademark
    k_pi_nvt_dev_pn_identifier_subtype_model_trade_mfr_id constant number := 287;
    k_pi_nvt_dev_pn_identifier_subtype_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_SUBTYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Identifier + Sub Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_identifier_subtype_type_id constant number := 288;
    k_pi_nvt_dev_pn_identifier_subtype_type_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_SUBTYPE_TYPE';          --Device Product + Identifier + Sub Type + Type
    k_pi_nvt_dev_pn_identifier_subtype_type_mfr_id constant number := 289;
    k_pi_nvt_dev_pn_identifier_subtype_type_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_SUBTYPE_TYPE_MFR';          --Device Product + Identifier + Sub Type + Type + Manufacturer
    k_pi_nvt_dev_pn_identifier_subtype_type_trade_id constant number := 290;
    k_pi_nvt_dev_pn_identifier_subtype_type_trade_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_SUBTYPE_TYPE_TRADE';          --Device Product + Identifier + Sub Type + Type + Trademark
    k_pi_nvt_dev_pn_identifier_subtype_type_trade_mfr_id constant number := 291;
    k_pi_nvt_dev_pn_identifier_subtype_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_SUBTYPE_TYPE_TRADE_MFR';          --Device Product + Identifier + Sub Type + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_identifier_subtype_type_model_id constant number := 292;
    k_pi_nvt_dev_pn_identifier_subtype_type_model_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_SUBTYPE_TYPE_MODEL';          --Device Product + Identifier + Sub Type + Type + Model
    k_pi_nvt_dev_pn_identifier_subtype_type_model_mfr_id constant number := 293;
    k_pi_nvt_dev_pn_identifier_subtype_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_SUBTYPE_TYPE_MODEL_MFR';          --Device Product + Identifier + Sub Type + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_identifier_subtype_type_model_trade_id constant number := 294;
    k_pi_nvt_dev_pn_identifier_subtype_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_SUBTYPE_TYPE_MODEL_TRADE'
    ;          --Device Product + Identifier + Sub Type + Type + Model + Trademark
    k_pi_nvt_dev_pn_identifier_subtype_type_model_trade_mfr_id constant number := 295;
    k_pi_nvt_dev_pn_identifier_subtype_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_SUBTYPE_TYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Identifier + Sub Type + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_identifier_list_id constant number := 296;
    k_pi_nvt_dev_pn_identifier_list_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST';          --Device Product + Identifier + Listing Num
    k_pi_nvt_dev_pn_identifier_list_mfr_id constant number := 297;
    k_pi_nvt_dev_pn_identifier_list_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_MFR';          --Device Product + Identifier + Listing Num + Manufacturer
    k_pi_nvt_dev_pn_identifier_list_trade_id constant number := 298;
    k_pi_nvt_dev_pn_identifier_list_trade_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_TRADE';          --Device Product + Identifier + Listing Num + Trademark
    k_pi_nvt_dev_pn_identifier_list_trade_mfr_id constant number := 299;
    k_pi_nvt_dev_pn_identifier_list_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_TRADE_MFR';          --Device Product + Identifier + Listing Num + Trademark + Manufacturer
    k_pi_nvt_dev_pn_identifier_list_model_id constant number := 300;
    k_pi_nvt_dev_pn_identifier_list_model_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_MODEL';          --Device Product + Identifier + Listing Num + Model
    k_pi_nvt_dev_pn_identifier_list_model_mfr_id constant number := 301;
    k_pi_nvt_dev_pn_identifier_list_model_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_MODEL_MFR';          --Device Product + Identifier + Listing Num + Model + Manufacturer
    k_pi_nvt_dev_pn_identifier_list_model_trade_id constant number := 302;
    k_pi_nvt_dev_pn_identifier_list_model_trade_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_MODEL_TRADE';          --Device Product + Identifier + Listing Num + Model + Trademark
    k_pi_nvt_dev_pn_identifier_list_model_trade_mfr_id constant number := 303;
    k_pi_nvt_dev_pn_identifier_list_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_MODEL_TRADE_MFR';          --Device Product + Identifier + Listing Num + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_identifier_list_type_id constant number := 304;
    k_pi_nvt_dev_pn_identifier_list_type_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_TYPE';          --Device Product + Identifier + Listing Num + Type
    k_pi_nvt_dev_pn_identifier_list_type_mfr_id constant number := 305;
    k_pi_nvt_dev_pn_identifier_list_type_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_TYPE_MFR';          --Device Product + Identifier + Listing Num + Type + Manufacturer
    k_pi_nvt_dev_pn_identifier_list_type_trade_id constant number := 306;
    k_pi_nvt_dev_pn_identifier_list_type_trade_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_TYPE_TRADE';          --Device Product + Identifier + Listing Num + Type + Trademark
    k_pi_nvt_dev_pn_identifier_list_type_trade_mfr_id constant number := 307;
    k_pi_nvt_dev_pn_identifier_list_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_TYPE_TRADE_MFR';          --Device Product + Identifier + Listing Num + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_identifier_list_type_model_id constant number := 308;
    k_pi_nvt_dev_pn_identifier_list_type_model_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_TYPE_MODEL';          --Device Product + Identifier + Listing Num + Type + Model
    k_pi_nvt_dev_pn_identifier_list_type_model_mfr_id constant number := 309;
    k_pi_nvt_dev_pn_identifier_list_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_TYPE_MODEL_MFR';          --Device Product + Identifier + Listing Num + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_identifier_list_type_model_trade_id constant number := 310;
    k_pi_nvt_dev_pn_identifier_list_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_TYPE_MODEL_TRADE';          --Device Product + Identifier + Listing Num + Type + Model + Trademark
    k_pi_nvt_dev_pn_identifier_list_type_model_trade_mfr_id constant number := 311;
    k_pi_nvt_dev_pn_identifier_list_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_TYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Identifier + Listing Num + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_identifier_list_subtype_id constant number := 312;
    k_pi_nvt_dev_pn_identifier_list_subtype_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_SUBTYPE';          --Device Product + Identifier + Listing Num + Sub Type
    k_pi_nvt_dev_pn_identifier_list_subtype_mfr_id constant number := 313;
    k_pi_nvt_dev_pn_identifier_list_subtype_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_SUBTYPE_MFR';          --Device Product + Identifier + Listing Num + Sub Type + Manufacturer
    k_pi_nvt_dev_pn_identifier_list_subtype_trade_id constant number := 314;
    k_pi_nvt_dev_pn_identifier_list_subtype_trade_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_SUBTYPE_TRADE';          --Device Product + Identifier + Listing Num + Sub Type + Trademark
    k_pi_nvt_dev_pn_identifier_list_subtype_trade_mfr_id constant number := 315;
    k_pi_nvt_dev_pn_identifier_list_subtype_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_SUBTYPE_TRADE_MFR';          --Device Product + Identifier + Listing Num + Sub Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_identifier_list_subtype_model_id constant number := 316;
    k_pi_nvt_dev_pn_identifier_list_subtype_model_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_SUBTYPE_MODEL';          --Device Product + Identifier + Listing Num + Sub Type + Model
    k_pi_nvt_dev_pn_identifier_list_subtype_model_mfr_id constant number := 317;
    k_pi_nvt_dev_pn_identifier_list_subtype_model_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_SUBTYPE_MODEL_MFR';          --Device Product + Identifier + Listing Num + Sub Type + Model + Manufacturer
    k_pi_nvt_dev_pn_identifier_list_subtype_model_trade_id constant number := 318;
    k_pi_nvt_dev_pn_identifier_list_subtype_model_trade_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_SUBTYPE_MODEL_TRADE'
    ;          --Device Product + Identifier + Listing Num + Sub Type + Model + Trademark
    k_pi_nvt_dev_pn_identifier_list_subtype_model_trade_mfr_id constant number := 319;
    k_pi_nvt_dev_pn_identifier_list_subtype_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_SUBTYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Identifier + Listing Num + Sub Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_identifier_list_subtype_type_id constant number := 320;
    k_pi_nvt_dev_pn_identifier_list_subtype_type_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_SUBTYPE_TYPE';          --Device Product + Identifier + Listing Num + Sub Type + Type
    k_pi_nvt_dev_pn_identifier_list_subtype_type_mfr_id constant number := 321;
    k_pi_nvt_dev_pn_identifier_list_subtype_type_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_SUBTYPE_TYPE_MFR';          --Device Product + Identifier + Listing Num + Sub Type + Type + Manufacturer
    k_pi_nvt_dev_pn_identifier_list_subtype_type_trade_id constant number := 322;
    k_pi_nvt_dev_pn_identifier_list_subtype_type_trade_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_SUBTYPE_TYPE_TRADE'
    ;          --Device Product + Identifier + Listing Num + Sub Type + Type + Trademark
    k_pi_nvt_dev_pn_identifier_list_subtype_type_trade_mfr_id constant number := 323;
    k_pi_nvt_dev_pn_identifier_list_subtype_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_SUBTYPE_TYPE_TRADE_MFR'
    ;          --Device Product + Identifier + Listing Num + Sub Type + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_identifier_list_subtype_type_model_id constant number := 324;
    k_pi_nvt_dev_pn_identifier_list_subtype_type_model_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_SUBTYPE_TYPE_MODEL'
    ;          --Device Product + Identifier + Listing Num + Sub Type + Type + Model
    k_pi_nvt_dev_pn_identifier_list_subtype_type_model_mfr_id constant number := 325;
    k_pi_nvt_dev_pn_identifier_list_subtype_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_SUBTYPE_TYPE_MODEL_MFR'
    ;          --Device Product + Identifier + Listing Num + Sub Type + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_identifier_list_subtype_type_model_trade_id constant number := 326;
    k_pi_nvt_dev_pn_identifier_list_subtype_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_SUBTYPE_TYPE_MODEL_TRADE'
    ;          --Device Product + Identifier + Listing Num + Sub Type + Type + Model + Trademark
    k_pi_nvt_dev_pn_identifier_list_subtype_type_model_trade_mfr_id constant number := 327;
    k_pi_nvt_dev_pn_identifier_list_subtype_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_IDENTIFIER_LIST_SUBTYPE_TYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Identifier + Listing Num + Sub Type + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_id constant number := 328;
    k_pi_nvt_dev_pn_udi_code constant varchar2(200 char) := 'DEV_PN_UDI';          --Device Product + UDI
    k_pi_nvt_dev_pn_udi_mfr_id constant number := 329;
    k_pi_nvt_dev_pn_udi_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_MFR';          --Device Product + UDI + Manufacturer
    k_pi_nvt_dev_pn_udi_trade_id constant number := 330;
    k_pi_nvt_dev_pn_udi_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_TRADE';          --Device Product + UDI + Trademark
    k_pi_nvt_dev_pn_udi_trade_mfr_id constant number := 331;
    k_pi_nvt_dev_pn_udi_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_TRADE_MFR';          --Device Product + UDI + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_model_id constant number := 332;
    k_pi_nvt_dev_pn_udi_model_code constant varchar2(200 char) := 'DEV_PN_UDI_MODEL';          --Device Product + UDI + Model
    k_pi_nvt_dev_pn_udi_model_mfr_id constant number := 333;
    k_pi_nvt_dev_pn_udi_model_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_MODEL_MFR';          --Device Product + UDI + Model + Manufacturer
    k_pi_nvt_dev_pn_udi_model_trade_id constant number := 334;
    k_pi_nvt_dev_pn_udi_model_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_MODEL_TRADE';          --Device Product + UDI + Model + Trademark
    k_pi_nvt_dev_pn_udi_model_trade_mfr_id constant number := 335;
    k_pi_nvt_dev_pn_udi_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_MODEL_TRADE_MFR';          --Device Product + UDI + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_type_id constant number := 336;
    k_pi_nvt_dev_pn_udi_type_code constant varchar2(200 char) := 'DEV_PN_UDI_TYPE';          --Device Product + UDI + Type
    k_pi_nvt_dev_pn_udi_type_mfr_id constant number := 337;
    k_pi_nvt_dev_pn_udi_type_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_TYPE_MFR';          --Device Product + UDI + Type + Manufacturer
    k_pi_nvt_dev_pn_udi_type_trade_id constant number := 338;
    k_pi_nvt_dev_pn_udi_type_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_TYPE_TRADE';          --Device Product + UDI + Type + Trademark
    k_pi_nvt_dev_pn_udi_type_trade_mfr_id constant number := 339;
    k_pi_nvt_dev_pn_udi_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_TYPE_TRADE_MFR';          --Device Product + UDI + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_type_model_id constant number := 340;
    k_pi_nvt_dev_pn_udi_type_model_code constant varchar2(200 char) := 'DEV_PN_UDI_TYPE_MODEL';          --Device Product + UDI + Type + Model
    k_pi_nvt_dev_pn_udi_type_model_mfr_id constant number := 341;
    k_pi_nvt_dev_pn_udi_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_TYPE_MODEL_MFR';          --Device Product + UDI + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_udi_type_model_trade_id constant number := 342;
    k_pi_nvt_dev_pn_udi_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_TYPE_MODEL_TRADE';          --Device Product + UDI + Type + Model + Trademark
    k_pi_nvt_dev_pn_udi_type_model_trade_mfr_id constant number := 343;
    k_pi_nvt_dev_pn_udi_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_TYPE_MODEL_TRADE_MFR';          --Device Product + UDI + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_subtype_id constant number := 344;
    k_pi_nvt_dev_pn_udi_subtype_code constant varchar2(200 char) := 'DEV_PN_UDI_SUBTYPE';          --Device Product + UDI + Sub Type
    k_pi_nvt_dev_pn_udi_subtype_mfr_id constant number := 345;
    k_pi_nvt_dev_pn_udi_subtype_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_SUBTYPE_MFR';          --Device Product + UDI + Sub Type + Manufacturer
    k_pi_nvt_dev_pn_udi_subtype_trade_id constant number := 346;
    k_pi_nvt_dev_pn_udi_subtype_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_SUBTYPE_TRADE';          --Device Product + UDI + Sub Type + Trademark
    k_pi_nvt_dev_pn_udi_subtype_trade_mfr_id constant number := 347;
    k_pi_nvt_dev_pn_udi_subtype_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_SUBTYPE_TRADE_MFR';          --Device Product + UDI + Sub Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_subtype_model_id constant number := 348;
    k_pi_nvt_dev_pn_udi_subtype_model_code constant varchar2(200 char) := 'DEV_PN_UDI_SUBTYPE_MODEL';          --Device Product + UDI + Sub Type + Model
    k_pi_nvt_dev_pn_udi_subtype_model_mfr_id constant number := 349;
    k_pi_nvt_dev_pn_udi_subtype_model_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_SUBTYPE_MODEL_MFR';          --Device Product + UDI + Sub Type + Model + Manufacturer
    k_pi_nvt_dev_pn_udi_subtype_model_trade_id constant number := 350;
    k_pi_nvt_dev_pn_udi_subtype_model_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_SUBTYPE_MODEL_TRADE';          --Device Product + UDI + Sub Type + Model + Trademark
    k_pi_nvt_dev_pn_udi_subtype_model_trade_mfr_id constant number := 351;
    k_pi_nvt_dev_pn_udi_subtype_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_SUBTYPE_MODEL_TRADE_MFR';          --Device Product + UDI + Sub Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_subtype_type_id constant number := 352;
    k_pi_nvt_dev_pn_udi_subtype_type_code constant varchar2(200 char) := 'DEV_PN_UDI_SUBTYPE_TYPE';          --Device Product + UDI + Sub Type + Type
    k_pi_nvt_dev_pn_udi_subtype_type_mfr_id constant number := 353;
    k_pi_nvt_dev_pn_udi_subtype_type_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_SUBTYPE_TYPE_MFR';          --Device Product + UDI + Sub Type + Type + Manufacturer
    k_pi_nvt_dev_pn_udi_subtype_type_trade_id constant number := 354;
    k_pi_nvt_dev_pn_udi_subtype_type_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_SUBTYPE_TYPE_TRADE';          --Device Product + UDI + Sub Type + Type + Trademark
    k_pi_nvt_dev_pn_udi_subtype_type_trade_mfr_id constant number := 355;
    k_pi_nvt_dev_pn_udi_subtype_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_SUBTYPE_TYPE_TRADE_MFR';          --Device Product + UDI + Sub Type + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_subtype_type_model_id constant number := 356;
    k_pi_nvt_dev_pn_udi_subtype_type_model_code constant varchar2(200 char) := 'DEV_PN_UDI_SUBTYPE_TYPE_MODEL';          --Device Product + UDI + Sub Type + Type + Model
    k_pi_nvt_dev_pn_udi_subtype_type_model_mfr_id constant number := 357;
    k_pi_nvt_dev_pn_udi_subtype_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_SUBTYPE_TYPE_MODEL_MFR';          --Device Product + UDI + Sub Type + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_udi_subtype_type_model_trade_id constant number := 358;
    k_pi_nvt_dev_pn_udi_subtype_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_SUBTYPE_TYPE_MODEL_TRADE';          --Device Product + UDI + Sub Type + Type + Model + Trademark
    k_pi_nvt_dev_pn_udi_subtype_type_model_trade_mfr_id constant number := 359;
    k_pi_nvt_dev_pn_udi_subtype_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_SUBTYPE_TYPE_MODEL_TRADE_MFR';          --Device Product + UDI + Sub Type + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_list_id constant number := 360;
    k_pi_nvt_dev_pn_udi_list_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST';          --Device Product + UDI + Listing Num
    k_pi_nvt_dev_pn_udi_list_mfr_id constant number := 361;
    k_pi_nvt_dev_pn_udi_list_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_MFR';          --Device Product + UDI + Listing Num + Manufacturer
    k_pi_nvt_dev_pn_udi_list_trade_id constant number := 362;
    k_pi_nvt_dev_pn_udi_list_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_TRADE';          --Device Product + UDI + Listing Num + Trademark
    k_pi_nvt_dev_pn_udi_list_trade_mfr_id constant number := 363;
    k_pi_nvt_dev_pn_udi_list_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_TRADE_MFR';          --Device Product + UDI + Listing Num + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_list_model_id constant number := 364;
    k_pi_nvt_dev_pn_udi_list_model_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_MODEL';          --Device Product + UDI + Listing Num + Model
    k_pi_nvt_dev_pn_udi_list_model_mfr_id constant number := 365;
    k_pi_nvt_dev_pn_udi_list_model_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_MODEL_MFR';          --Device Product + UDI + Listing Num + Model + Manufacturer
    k_pi_nvt_dev_pn_udi_list_model_trade_id constant number := 366;
    k_pi_nvt_dev_pn_udi_list_model_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_MODEL_TRADE';          --Device Product + UDI + Listing Num + Model + Trademark
    k_pi_nvt_dev_pn_udi_list_model_trade_mfr_id constant number := 367;
    k_pi_nvt_dev_pn_udi_list_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_MODEL_TRADE_MFR';          --Device Product + UDI + Listing Num + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_list_type_id constant number := 368;
    k_pi_nvt_dev_pn_udi_list_type_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_TYPE';          --Device Product + UDI + Listing Num + Type
    k_pi_nvt_dev_pn_udi_list_type_mfr_id constant number := 369;
    k_pi_nvt_dev_pn_udi_list_type_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_TYPE_MFR';          --Device Product + UDI + Listing Num + Type + Manufacturer
    k_pi_nvt_dev_pn_udi_list_type_trade_id constant number := 370;
    k_pi_nvt_dev_pn_udi_list_type_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_TYPE_TRADE';          --Device Product + UDI + Listing Num + Type + Trademark
    k_pi_nvt_dev_pn_udi_list_type_trade_mfr_id constant number := 371;
    k_pi_nvt_dev_pn_udi_list_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_TYPE_TRADE_MFR';          --Device Product + UDI + Listing Num + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_list_type_model_id constant number := 372;
    k_pi_nvt_dev_pn_udi_list_type_model_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_TYPE_MODEL';          --Device Product + UDI + Listing Num + Type + Model
    k_pi_nvt_dev_pn_udi_list_type_model_mfr_id constant number := 373;
    k_pi_nvt_dev_pn_udi_list_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_TYPE_MODEL_MFR';          --Device Product + UDI + Listing Num + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_udi_list_type_model_trade_id constant number := 374;
    k_pi_nvt_dev_pn_udi_list_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_TYPE_MODEL_TRADE';          --Device Product + UDI + Listing Num + Type + Model + Trademark
    k_pi_nvt_dev_pn_udi_list_type_model_trade_mfr_id constant number := 375;
    k_pi_nvt_dev_pn_udi_list_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_TYPE_MODEL_TRADE_MFR';          --Device Product + UDI + Listing Num + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_list_subtype_id constant number := 376;
    k_pi_nvt_dev_pn_udi_list_subtype_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_SUBTYPE';          --Device Product + UDI + Listing Num + Sub Type
    k_pi_nvt_dev_pn_udi_list_subtype_mfr_id constant number := 377;
    k_pi_nvt_dev_pn_udi_list_subtype_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_SUBTYPE_MFR';          --Device Product + UDI + Listing Num + Sub Type + Manufacturer
    k_pi_nvt_dev_pn_udi_list_subtype_trade_id constant number := 378;
    k_pi_nvt_dev_pn_udi_list_subtype_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_SUBTYPE_TRADE';          --Device Product + UDI + Listing Num + Sub Type + Trademark
    k_pi_nvt_dev_pn_udi_list_subtype_trade_mfr_id constant number := 379;
    k_pi_nvt_dev_pn_udi_list_subtype_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_SUBTYPE_TRADE_MFR';          --Device Product + UDI + Listing Num + Sub Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_list_subtype_model_id constant number := 380;
    k_pi_nvt_dev_pn_udi_list_subtype_model_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_SUBTYPE_MODEL';          --Device Product + UDI + Listing Num + Sub Type + Model
    k_pi_nvt_dev_pn_udi_list_subtype_model_mfr_id constant number := 381;
    k_pi_nvt_dev_pn_udi_list_subtype_model_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_SUBTYPE_MODEL_MFR';          --Device Product + UDI + Listing Num + Sub Type + Model + Manufacturer
    k_pi_nvt_dev_pn_udi_list_subtype_model_trade_id constant number := 382;
    k_pi_nvt_dev_pn_udi_list_subtype_model_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_SUBTYPE_MODEL_TRADE';          --Device Product + UDI + Listing Num + Sub Type + Model + Trademark
    k_pi_nvt_dev_pn_udi_list_subtype_model_trade_mfr_id constant number := 383;
    k_pi_nvt_dev_pn_udi_list_subtype_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_SUBTYPE_MODEL_TRADE_MFR';          --Device Product + UDI + Listing Num + Sub Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_list_subtype_type_id constant number := 384;
    k_pi_nvt_dev_pn_udi_list_subtype_type_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_SUBTYPE_TYPE';          --Device Product + UDI + Listing Num + Sub Type + Type
    k_pi_nvt_dev_pn_udi_list_subtype_type_mfr_id constant number := 385;
    k_pi_nvt_dev_pn_udi_list_subtype_type_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_SUBTYPE_TYPE_MFR';          --Device Product + UDI + Listing Num + Sub Type + Type + Manufacturer
    k_pi_nvt_dev_pn_udi_list_subtype_type_trade_id constant number := 386;
    k_pi_nvt_dev_pn_udi_list_subtype_type_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_SUBTYPE_TYPE_TRADE';          --Device Product + UDI + Listing Num + Sub Type + Type + Trademark
    k_pi_nvt_dev_pn_udi_list_subtype_type_trade_mfr_id constant number := 387;
    k_pi_nvt_dev_pn_udi_list_subtype_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_SUBTYPE_TYPE_TRADE_MFR';          --Device Product + UDI + Listing Num + Sub Type + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_list_subtype_type_model_id constant number := 388;
    k_pi_nvt_dev_pn_udi_list_subtype_type_model_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_SUBTYPE_TYPE_MODEL';          --Device Product + UDI + Listing Num + Sub Type + Type + Model
    k_pi_nvt_dev_pn_udi_list_subtype_type_model_mfr_id constant number := 389;
    k_pi_nvt_dev_pn_udi_list_subtype_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_SUBTYPE_TYPE_MODEL_MFR';          --Device Product + UDI + Listing Num + Sub Type + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_udi_list_subtype_type_model_trade_id constant number := 390;
    k_pi_nvt_dev_pn_udi_list_subtype_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_SUBTYPE_TYPE_MODEL_TRADE';          --Device Product + UDI + Listing Num + Sub Type + Type + Model + Trademark
    k_pi_nvt_dev_pn_udi_list_subtype_type_model_trade_mfr_id constant number := 391;
    k_pi_nvt_dev_pn_udi_list_subtype_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_LIST_SUBTYPE_TYPE_MODEL_TRADE_MFR'
    ;          --Device Product + UDI + Listing Num + Sub Type + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_id constant number := 392;
    k_pi_nvt_dev_pn_udi_identifier_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER';          --Device Product + UDI + Identifier
    k_pi_nvt_dev_pn_udi_identifier_mfr_id constant number := 393;
    k_pi_nvt_dev_pn_udi_identifier_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_MFR';          --Device Product + UDI + Identifier + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_trade_id constant number := 394;
    k_pi_nvt_dev_pn_udi_identifier_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_TRADE';          --Device Product + UDI + Identifier + Trademark
    k_pi_nvt_dev_pn_udi_identifier_trade_mfr_id constant number := 395;
    k_pi_nvt_dev_pn_udi_identifier_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_TRADE_MFR';          --Device Product + UDI + Identifier + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_model_id constant number := 396;
    k_pi_nvt_dev_pn_udi_identifier_model_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_MODEL';          --Device Product + UDI + Identifier + Model
    k_pi_nvt_dev_pn_udi_identifier_model_mfr_id constant number := 397;
    k_pi_nvt_dev_pn_udi_identifier_model_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_MODEL_MFR';          --Device Product + UDI + Identifier + Model + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_model_trade_id constant number := 398;
    k_pi_nvt_dev_pn_udi_identifier_model_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_MODEL_TRADE';          --Device Product + UDI + Identifier + Model + Trademark
    k_pi_nvt_dev_pn_udi_identifier_model_trade_mfr_id constant number := 399;
    k_pi_nvt_dev_pn_udi_identifier_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_MODEL_TRADE_MFR';          --Device Product + UDI + Identifier + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_type_id constant number := 400;
    k_pi_nvt_dev_pn_udi_identifier_type_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_TYPE';          --Device Product + UDI + Identifier + Type
    k_pi_nvt_dev_pn_udi_identifier_type_mfr_id constant number := 401;
    k_pi_nvt_dev_pn_udi_identifier_type_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_TYPE_MFR';          --Device Product + UDI + Identifier + Type + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_type_trade_id constant number := 402;
    k_pi_nvt_dev_pn_udi_identifier_type_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_TYPE_TRADE';          --Device Product + UDI + Identifier + Type + Trademark
    k_pi_nvt_dev_pn_udi_identifier_type_trade_mfr_id constant number := 403;
    k_pi_nvt_dev_pn_udi_identifier_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_TYPE_TRADE_MFR';          --Device Product + UDI + Identifier + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_type_model_id constant number := 404;
    k_pi_nvt_dev_pn_udi_identifier_type_model_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_TYPE_MODEL';          --Device Product + UDI + Identifier + Type + Model
    k_pi_nvt_dev_pn_udi_identifier_type_model_mfr_id constant number := 405;
    k_pi_nvt_dev_pn_udi_identifier_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_TYPE_MODEL_MFR';          --Device Product + UDI + Identifier + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_type_model_trade_id constant number := 406;
    k_pi_nvt_dev_pn_udi_identifier_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_TYPE_MODEL_TRADE';          --Device Product + UDI + Identifier + Type + Model + Trademark
    k_pi_nvt_dev_pn_udi_identifier_type_model_trade_mfr_id constant number := 407;
    k_pi_nvt_dev_pn_udi_identifier_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_TYPE_MODEL_TRADE_MFR'
    ;          --Device Product + UDI + Identifier + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_subtype_id constant number := 408;
    k_pi_nvt_dev_pn_udi_identifier_subtype_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_SUBTYPE';          --Device Product + UDI + Identifier + Sub Type
    k_pi_nvt_dev_pn_udi_identifier_subtype_mfr_id constant number := 409;
    k_pi_nvt_dev_pn_udi_identifier_subtype_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_SUBTYPE_MFR';          --Device Product + UDI + Identifier + Sub Type + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_subtype_trade_id constant number := 410;
    k_pi_nvt_dev_pn_udi_identifier_subtype_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_SUBTYPE_TRADE';          --Device Product + UDI + Identifier + Sub Type + Trademark
    k_pi_nvt_dev_pn_udi_identifier_subtype_trade_mfr_id constant number := 411;
    k_pi_nvt_dev_pn_udi_identifier_subtype_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_SUBTYPE_TRADE_MFR';          --Device Product + UDI + Identifier + Sub Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_subtype_model_id constant number := 412;
    k_pi_nvt_dev_pn_udi_identifier_subtype_model_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_SUBTYPE_MODEL';          --Device Product + UDI + Identifier + Sub Type + Model
    k_pi_nvt_dev_pn_udi_identifier_subtype_model_mfr_id constant number := 413;
    k_pi_nvt_dev_pn_udi_identifier_subtype_model_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_SUBTYPE_MODEL_MFR';          --Device Product + UDI + Identifier + Sub Type + Model + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_subtype_model_trade_id constant number := 414;
    k_pi_nvt_dev_pn_udi_identifier_subtype_model_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_SUBTYPE_MODEL_TRADE'
    ;          --Device Product + UDI + Identifier + Sub Type + Model + Trademark
    k_pi_nvt_dev_pn_udi_identifier_subtype_model_trade_mfr_id constant number := 415;
    k_pi_nvt_dev_pn_udi_identifier_subtype_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_SUBTYPE_MODEL_TRADE_MFR'
    ;          --Device Product + UDI + Identifier + Sub Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_subtype_type_id constant number := 416;
    k_pi_nvt_dev_pn_udi_identifier_subtype_type_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_SUBTYPE_TYPE';          --Device Product + UDI + Identifier + Sub Type + Type
    k_pi_nvt_dev_pn_udi_identifier_subtype_type_mfr_id constant number := 417;
    k_pi_nvt_dev_pn_udi_identifier_subtype_type_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_SUBTYPE_TYPE_MFR';          --Device Product + UDI + Identifier + Sub Type + Type + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_subtype_type_trade_id constant number := 418;
    k_pi_nvt_dev_pn_udi_identifier_subtype_type_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_SUBTYPE_TYPE_TRADE';          --Device Product + UDI + Identifier + Sub Type + Type + Trademark
    k_pi_nvt_dev_pn_udi_identifier_subtype_type_trade_mfr_id constant number := 419;
    k_pi_nvt_dev_pn_udi_identifier_subtype_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_SUBTYPE_TYPE_TRADE_MFR'
    ;          --Device Product + UDI + Identifier + Sub Type + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_subtype_type_model_id constant number := 420;
    k_pi_nvt_dev_pn_udi_identifier_subtype_type_model_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_SUBTYPE_TYPE_MODEL';          --Device Product + UDI + Identifier + Sub Type + Type + Model
    k_pi_nvt_dev_pn_udi_identifier_subtype_type_model_mfr_id constant number := 421;
    k_pi_nvt_dev_pn_udi_identifier_subtype_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_SUBTYPE_TYPE_MODEL_MFR'
    ;          --Device Product + UDI + Identifier + Sub Type + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_subtype_type_model_trade_id constant number := 422;
    k_pi_nvt_dev_pn_udi_identifier_subtype_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_SUBTYPE_TYPE_MODEL_TRADE'
    ;          --Device Product + UDI + Identifier + Sub Type + Type + Model + Trademark
    k_pi_nvt_dev_pn_udi_identifier_subtype_type_model_trade_mfr_id constant number := 423;
    k_pi_nvt_dev_pn_udi_identifier_subtype_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_SUBTYPE_TYPE_MODEL_TRADE_MFR'
    ;          --Device Product + UDI + Identifier + Sub Type + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_list_id constant number := 424;
    k_pi_nvt_dev_pn_udi_identifier_list_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST';          --Device Product + UDI + Identifier + Listing Num
    k_pi_nvt_dev_pn_udi_identifier_list_mfr_id constant number := 425;
    k_pi_nvt_dev_pn_udi_identifier_list_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_MFR';          --Device Product + UDI + Identifier + Listing Num + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_list_trade_id constant number := 426;
    k_pi_nvt_dev_pn_udi_identifier_list_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_TRADE';          --Device Product + UDI + Identifier + Listing Num + Trademark
    k_pi_nvt_dev_pn_udi_identifier_list_trade_mfr_id constant number := 427;
    k_pi_nvt_dev_pn_udi_identifier_list_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_TRADE_MFR';          --Device Product + UDI + Identifier + Listing Num + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_list_model_id constant number := 428;
    k_pi_nvt_dev_pn_udi_identifier_list_model_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_MODEL';          --Device Product + UDI + Identifier + Listing Num + Model
    k_pi_nvt_dev_pn_udi_identifier_list_model_mfr_id constant number := 429;
    k_pi_nvt_dev_pn_udi_identifier_list_model_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_MODEL_MFR';          --Device Product + UDI + Identifier + Listing Num + Model + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_list_model_trade_id constant number := 430;
    k_pi_nvt_dev_pn_udi_identifier_list_model_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_MODEL_TRADE';          --Device Product + UDI + Identifier + Listing Num + Model + Trademark
    k_pi_nvt_dev_pn_udi_identifier_list_model_trade_mfr_id constant number := 431;
    k_pi_nvt_dev_pn_udi_identifier_list_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_MODEL_TRADE_MFR'
    ;          --Device Product + UDI + Identifier + Listing Num + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_list_type_id constant number := 432;
    k_pi_nvt_dev_pn_udi_identifier_list_type_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_TYPE';          --Device Product + UDI + Identifier + Listing Num + Type
    k_pi_nvt_dev_pn_udi_identifier_list_type_mfr_id constant number := 433;
    k_pi_nvt_dev_pn_udi_identifier_list_type_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_TYPE_MFR';          --Device Product + UDI + Identifier + Listing Num + Type + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_list_type_trade_id constant number := 434;
    k_pi_nvt_dev_pn_udi_identifier_list_type_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_TYPE_TRADE';          --Device Product + UDI + Identifier + Listing Num + Type + Trademark
    k_pi_nvt_dev_pn_udi_identifier_list_type_trade_mfr_id constant number := 435;
    k_pi_nvt_dev_pn_udi_identifier_list_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_TYPE_TRADE_MFR'
    ;          --Device Product + UDI + Identifier + Listing Num + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_list_type_model_id constant number := 436;
    k_pi_nvt_dev_pn_udi_identifier_list_type_model_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_TYPE_MODEL';          --Device Product + UDI + Identifier + Listing Num + Type + Model
    k_pi_nvt_dev_pn_udi_identifier_list_type_model_mfr_id constant number := 437;
    k_pi_nvt_dev_pn_udi_identifier_list_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_TYPE_MODEL_MFR'
    ;          --Device Product + UDI + Identifier + Listing Num + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_list_type_model_trade_id constant number := 438;
    k_pi_nvt_dev_pn_udi_identifier_list_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_TYPE_MODEL_TRADE'
    ;          --Device Product + UDI + Identifier + Listing Num + Type + Model + Trademark
    k_pi_nvt_dev_pn_udi_identifier_list_type_model_trade_mfr_id constant number := 439;
    k_pi_nvt_dev_pn_udi_identifier_list_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_TYPE_MODEL_TRADE_MFR'
    ;          --Device Product + UDI + Identifier + Listing Num + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_id constant number := 440;
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_SUBTYPE';          --Device Product + UDI + Identifier + Listing Num + Sub Type
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_mfr_id constant number := 441;
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_SUBTYPE_MFR';          --Device Product + UDI + Identifier + Listing Num + Sub Type + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_trade_id constant number := 442;
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_SUBTYPE_TRADE';          --Device Product + UDI + Identifier + Listing Num + Sub Type + Trademark
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_trade_mfr_id constant number := 443;
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_SUBTYPE_TRADE_MFR'
    ;          --Device Product + UDI + Identifier + Listing Num + Sub Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_model_id constant number := 444;
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_model_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_SUBTYPE_MODEL';          --Device Product + UDI + Identifier + Listing Num + Sub Type + Model
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_model_mfr_id constant number := 445;
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_model_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_SUBTYPE_MODEL_MFR'
    ;          --Device Product + UDI + Identifier + Listing Num + Sub Type + Model + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_model_trade_id constant number := 446;
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_model_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_SUBTYPE_MODEL_TRADE'
    ;          --Device Product + UDI + Identifier + Listing Num + Sub Type + Model + Trademark
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_model_trade_mfr_id constant number := 447;
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_SUBTYPE_MODEL_TRADE_MFR'
    ;          --Device Product + UDI + Identifier + Listing Num + Sub Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_type_id constant number := 448;
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_type_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_SUBTYPE_TYPE';          --Device Product + UDI + Identifier + Listing Num + Sub Type + Type
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_type_mfr_id constant number := 449;
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_type_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_SUBTYPE_TYPE_MFR'
    ;          --Device Product + UDI + Identifier + Listing Num + Sub Type + Type + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_type_trade_id constant number := 450;
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_type_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_SUBTYPE_TYPE_TRADE'
    ;          --Device Product + UDI + Identifier + Listing Num + Sub Type + Type + Trademark
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_type_trade_mfr_id constant number := 451;
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_SUBTYPE_TYPE_TRADE_MFR'
    ;          --Device Product + UDI + Identifier + Listing Num + Sub Type + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_type_model_id constant number := 452;
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_type_model_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_SUBTYPE_TYPE_MODEL'
    ;          --Device Product + UDI + Identifier + Listing Num + Sub Type + Type + Model
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_type_model_mfr_id constant number := 453;
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_SUBTYPE_TYPE_MODEL_MFR'
    ;          --Device Product + UDI + Identifier + Listing Num + Sub Type + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_type_model_trade_id constant number := 454;
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_SUBTYPE_TYPE_MODEL_TRADE'
    ;          --Device Product + UDI + Identifier + Listing Num + Sub Type + Type + Model + Trademark
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_type_model_trade_mfr_id constant number := 455;
    k_pi_nvt_dev_pn_udi_identifier_list_subtype_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_UDI_IDENTIFIER_LIST_SUBTYPE_TYPE_MODEL_TRADE_MFR'
    ;          --Device Product + UDI + Identifier + Listing Num + Sub Type + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_id constant number := 456;
    k_pi_nvt_dev_pn_tit_code constant varchar2(200 char) := 'DEV_PN_TIT';          --Device Product + Master Title
    k_pi_nvt_dev_pn_tit_mfr_id constant number := 457;
    k_pi_nvt_dev_pn_tit_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_MFR';          --Device Product + Master Title + Manufacturer
    k_pi_nvt_dev_pn_tit_trade_id constant number := 458;
    k_pi_nvt_dev_pn_tit_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_TRADE';          --Device Product + Master Title + Trademark
    k_pi_nvt_dev_pn_tit_trade_mfr_id constant number := 459;
    k_pi_nvt_dev_pn_tit_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_TRADE_MFR';          --Device Product + Master Title + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_model_id constant number := 460;
    k_pi_nvt_dev_pn_tit_model_code constant varchar2(200 char) := 'DEV_PN_TIT_MODEL';          --Device Product + Master Title + Model
    k_pi_nvt_dev_pn_tit_model_mfr_id constant number := 461;
    k_pi_nvt_dev_pn_tit_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_MODEL_MFR';          --Device Product + Master Title + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_model_trade_id constant number := 462;
    k_pi_nvt_dev_pn_tit_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_MODEL_TRADE';          --Device Product + Master Title + Model + Trademark
    k_pi_nvt_dev_pn_tit_model_trade_mfr_id constant number := 463;
    k_pi_nvt_dev_pn_tit_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_MODEL_TRADE_MFR';          --Device Product + Master Title + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_type_id constant number := 464;
    k_pi_nvt_dev_pn_tit_type_code constant varchar2(200 char) := 'DEV_PN_TIT_TYPE';          --Device Product + Master Title + Type
    k_pi_nvt_dev_pn_tit_type_mfr_id constant number := 465;
    k_pi_nvt_dev_pn_tit_type_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_TYPE_MFR';          --Device Product + Master Title + Type + Manufacturer
    k_pi_nvt_dev_pn_tit_type_trade_id constant number := 466;
    k_pi_nvt_dev_pn_tit_type_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_TYPE_TRADE';          --Device Product + Master Title + Type + Trademark
    k_pi_nvt_dev_pn_tit_type_trade_mfr_id constant number := 467;
    k_pi_nvt_dev_pn_tit_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_TYPE_TRADE_MFR';          --Device Product + Master Title + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_type_model_id constant number := 468;
    k_pi_nvt_dev_pn_tit_type_model_code constant varchar2(200 char) := 'DEV_PN_TIT_TYPE_MODEL';          --Device Product + Master Title + Type + Model
    k_pi_nvt_dev_pn_tit_type_model_mfr_id constant number := 469;
    k_pi_nvt_dev_pn_tit_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_TYPE_MODEL_MFR';          --Device Product + Master Title + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_type_model_trade_id constant number := 470;
    k_pi_nvt_dev_pn_tit_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_TYPE_MODEL_TRADE';          --Device Product + Master Title + Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_type_model_trade_mfr_id constant number := 471;
    k_pi_nvt_dev_pn_tit_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_TYPE_MODEL_TRADE_MFR';          --Device Product + Master Title + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_subtype_id constant number := 472;
    k_pi_nvt_dev_pn_tit_subtype_code constant varchar2(200 char) := 'DEV_PN_TIT_SUBTYPE';          --Device Product + Master Title + Sub Type
    k_pi_nvt_dev_pn_tit_subtype_mfr_id constant number := 473;
    k_pi_nvt_dev_pn_tit_subtype_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_SUBTYPE_MFR';          --Device Product + Master Title + Sub Type + Manufacturer
    k_pi_nvt_dev_pn_tit_subtype_trade_id constant number := 474;
    k_pi_nvt_dev_pn_tit_subtype_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_SUBTYPE_TRADE';          --Device Product + Master Title + Sub Type + Trademark
    k_pi_nvt_dev_pn_tit_subtype_trade_mfr_id constant number := 475;
    k_pi_nvt_dev_pn_tit_subtype_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_SUBTYPE_TRADE_MFR';          --Device Product + Master Title + Sub Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_subtype_model_id constant number := 476;
    k_pi_nvt_dev_pn_tit_subtype_model_code constant varchar2(200 char) := 'DEV_PN_TIT_SUBTYPE_MODEL';          --Device Product + Master Title + Sub Type + Model
    k_pi_nvt_dev_pn_tit_subtype_model_mfr_id constant number := 477;
    k_pi_nvt_dev_pn_tit_subtype_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_SUBTYPE_MODEL_MFR';          --Device Product + Master Title + Sub Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_subtype_model_trade_id constant number := 478;
    k_pi_nvt_dev_pn_tit_subtype_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_SUBTYPE_MODEL_TRADE';          --Device Product + Master Title + Sub Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_subtype_model_trade_mfr_id constant number := 479;
    k_pi_nvt_dev_pn_tit_subtype_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_SUBTYPE_MODEL_TRADE_MFR';          --Device Product + Master Title + Sub Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_subtype_type_id constant number := 480;
    k_pi_nvt_dev_pn_tit_subtype_type_code constant varchar2(200 char) := 'DEV_PN_TIT_SUBTYPE_TYPE';          --Device Product + Master Title + Sub Type + Type
    k_pi_nvt_dev_pn_tit_subtype_type_mfr_id constant number := 481;
    k_pi_nvt_dev_pn_tit_subtype_type_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_SUBTYPE_TYPE_MFR';          --Device Product + Master Title + Sub Type + Type + Manufacturer
    k_pi_nvt_dev_pn_tit_subtype_type_trade_id constant number := 482;
    k_pi_nvt_dev_pn_tit_subtype_type_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_SUBTYPE_TYPE_TRADE';          --Device Product + Master Title + Sub Type + Type + Trademark
    k_pi_nvt_dev_pn_tit_subtype_type_trade_mfr_id constant number := 483;
    k_pi_nvt_dev_pn_tit_subtype_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_SUBTYPE_TYPE_TRADE_MFR';          --Device Product + Master Title + Sub Type + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_subtype_type_model_id constant number := 484;
    k_pi_nvt_dev_pn_tit_subtype_type_model_code constant varchar2(200 char) := 'DEV_PN_TIT_SUBTYPE_TYPE_MODEL';          --Device Product + Master Title + Sub Type + Type + Model
    k_pi_nvt_dev_pn_tit_subtype_type_model_mfr_id constant number := 485;
    k_pi_nvt_dev_pn_tit_subtype_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_SUBTYPE_TYPE_MODEL_MFR';          --Device Product + Master Title + Sub Type + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_subtype_type_model_trade_id constant number := 486;
    k_pi_nvt_dev_pn_tit_subtype_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_SUBTYPE_TYPE_MODEL_TRADE';          --Device Product + Master Title + Sub Type + Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_subtype_type_model_trade_mfr_id constant number := 487;
    k_pi_nvt_dev_pn_tit_subtype_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_SUBTYPE_TYPE_MODEL_TRADE_MFR';          --Device Product + Master Title + Sub Type + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_list_id constant number := 488;
    k_pi_nvt_dev_pn_tit_list_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST';          --Device Product + Master Title + Listing Num
    k_pi_nvt_dev_pn_tit_list_mfr_id constant number := 489;
    k_pi_nvt_dev_pn_tit_list_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_MFR';          --Device Product + Master Title + Listing Num + Manufacturer
    k_pi_nvt_dev_pn_tit_list_trade_id constant number := 490;
    k_pi_nvt_dev_pn_tit_list_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_TRADE';          --Device Product + Master Title + Listing Num + Trademark
    k_pi_nvt_dev_pn_tit_list_trade_mfr_id constant number := 491;
    k_pi_nvt_dev_pn_tit_list_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_TRADE_MFR';          --Device Product + Master Title + Listing Num + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_list_model_id constant number := 492;
    k_pi_nvt_dev_pn_tit_list_model_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_MODEL';          --Device Product + Master Title + Listing Num + Model
    k_pi_nvt_dev_pn_tit_list_model_mfr_id constant number := 493;
    k_pi_nvt_dev_pn_tit_list_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_MODEL_MFR';          --Device Product + Master Title + Listing Num + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_list_model_trade_id constant number := 494;
    k_pi_nvt_dev_pn_tit_list_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_MODEL_TRADE';          --Device Product + Master Title + Listing Num + Model + Trademark
    k_pi_nvt_dev_pn_tit_list_model_trade_mfr_id constant number := 495;
    k_pi_nvt_dev_pn_tit_list_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_MODEL_TRADE_MFR';          --Device Product + Master Title + Listing Num + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_list_type_id constant number := 496;
    k_pi_nvt_dev_pn_tit_list_type_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_TYPE';          --Device Product + Master Title + Listing Num + Type
    k_pi_nvt_dev_pn_tit_list_type_mfr_id constant number := 497;
    k_pi_nvt_dev_pn_tit_list_type_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_TYPE_MFR';          --Device Product + Master Title + Listing Num + Type + Manufacturer
    k_pi_nvt_dev_pn_tit_list_type_trade_id constant number := 498;
    k_pi_nvt_dev_pn_tit_list_type_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_TYPE_TRADE';          --Device Product + Master Title + Listing Num + Type + Trademark
    k_pi_nvt_dev_pn_tit_list_type_trade_mfr_id constant number := 499;
    k_pi_nvt_dev_pn_tit_list_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_TYPE_TRADE_MFR';          --Device Product + Master Title + Listing Num + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_list_type_model_id constant number := 500;
    k_pi_nvt_dev_pn_tit_list_type_model_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_TYPE_MODEL';          --Device Product + Master Title + Listing Num + Type + Model
    k_pi_nvt_dev_pn_tit_list_type_model_mfr_id constant number := 501;
    k_pi_nvt_dev_pn_tit_list_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_TYPE_MODEL_MFR';          --Device Product + Master Title + Listing Num + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_list_type_model_trade_id constant number := 502;
    k_pi_nvt_dev_pn_tit_list_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_TYPE_MODEL_TRADE';          --Device Product + Master Title + Listing Num + Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_list_type_model_trade_mfr_id constant number := 503;
    k_pi_nvt_dev_pn_tit_list_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_TYPE_MODEL_TRADE_MFR';          --Device Product + Master Title + Listing Num + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_list_subtype_id constant number := 504;
    k_pi_nvt_dev_pn_tit_list_subtype_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_SUBTYPE';          --Device Product + Master Title + Listing Num + Sub Type
    k_pi_nvt_dev_pn_tit_list_subtype_mfr_id constant number := 505;
    k_pi_nvt_dev_pn_tit_list_subtype_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_SUBTYPE_MFR';          --Device Product + Master Title + Listing Num + Sub Type + Manufacturer
    k_pi_nvt_dev_pn_tit_list_subtype_trade_id constant number := 506;
    k_pi_nvt_dev_pn_tit_list_subtype_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_SUBTYPE_TRADE';          --Device Product + Master Title + Listing Num + Sub Type + Trademark
    k_pi_nvt_dev_pn_tit_list_subtype_trade_mfr_id constant number := 507;
    k_pi_nvt_dev_pn_tit_list_subtype_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_SUBTYPE_TRADE_MFR';          --Device Product + Master Title + Listing Num + Sub Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_list_subtype_model_id constant number := 508;
    k_pi_nvt_dev_pn_tit_list_subtype_model_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_SUBTYPE_MODEL';          --Device Product + Master Title + Listing Num + Sub Type + Model
    k_pi_nvt_dev_pn_tit_list_subtype_model_mfr_id constant number := 509;
    k_pi_nvt_dev_pn_tit_list_subtype_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_SUBTYPE_MODEL_MFR';          --Device Product + Master Title + Listing Num + Sub Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_list_subtype_model_trade_id constant number := 510;
    k_pi_nvt_dev_pn_tit_list_subtype_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_SUBTYPE_MODEL_TRADE';          --Device Product + Master Title + Listing Num + Sub Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_list_subtype_model_trade_mfr_id constant number := 511;
    k_pi_nvt_dev_pn_tit_list_subtype_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_SUBTYPE_MODEL_TRADE_MFR';          --Device Product + Master Title + Listing Num + Sub Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_list_subtype_type_id constant number := 512;
    k_pi_nvt_dev_pn_tit_list_subtype_type_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_SUBTYPE_TYPE';          --Device Product + Master Title + Listing Num + Sub Type + Type
    k_pi_nvt_dev_pn_tit_list_subtype_type_mfr_id constant number := 513;
    k_pi_nvt_dev_pn_tit_list_subtype_type_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_SUBTYPE_TYPE_MFR';          --Device Product + Master Title + Listing Num + Sub Type + Type + Manufacturer
    k_pi_nvt_dev_pn_tit_list_subtype_type_trade_id constant number := 514;
    k_pi_nvt_dev_pn_tit_list_subtype_type_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_SUBTYPE_TYPE_TRADE';          --Device Product + Master Title + Listing Num + Sub Type + Type + Trademark
    k_pi_nvt_dev_pn_tit_list_subtype_type_trade_mfr_id constant number := 515;
    k_pi_nvt_dev_pn_tit_list_subtype_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_SUBTYPE_TYPE_TRADE_MFR';          --Device Product + Master Title + Listing Num + Sub Type + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_list_subtype_type_model_id constant number := 516;
    k_pi_nvt_dev_pn_tit_list_subtype_type_model_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_SUBTYPE_TYPE_MODEL';          --Device Product + Master Title + Listing Num + Sub Type + Type + Model
    k_pi_nvt_dev_pn_tit_list_subtype_type_model_mfr_id constant number := 517;
    k_pi_nvt_dev_pn_tit_list_subtype_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_SUBTYPE_TYPE_MODEL_MFR';          --Device Product + Master Title + Listing Num + Sub Type + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_list_subtype_type_model_trade_id constant number := 518;
    k_pi_nvt_dev_pn_tit_list_subtype_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_SUBTYPE_TYPE_MODEL_TRADE';          --Device Product + Master Title + Listing Num + Sub Type + Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_list_subtype_type_model_trade_mfr_id constant number := 519;
    k_pi_nvt_dev_pn_tit_list_subtype_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_LIST_SUBTYPE_TYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Master Title + Listing Num + Sub Type + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_id constant number := 520;
    k_pi_nvt_dev_pn_tit_identifier_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER';          --Device Product + Master Title + Identifier
    k_pi_nvt_dev_pn_tit_identifier_mfr_id constant number := 521;
    k_pi_nvt_dev_pn_tit_identifier_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_MFR';          --Device Product + Master Title + Identifier + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_trade_id constant number := 522;
    k_pi_nvt_dev_pn_tit_identifier_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_TRADE';          --Device Product + Master Title + Identifier + Trademark
    k_pi_nvt_dev_pn_tit_identifier_trade_mfr_id constant number := 523;
    k_pi_nvt_dev_pn_tit_identifier_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_TRADE_MFR';          --Device Product + Master Title + Identifier + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_model_id constant number := 524;
    k_pi_nvt_dev_pn_tit_identifier_model_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_MODEL';          --Device Product + Master Title + Identifier + Model
    k_pi_nvt_dev_pn_tit_identifier_model_mfr_id constant number := 525;
    k_pi_nvt_dev_pn_tit_identifier_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_MODEL_MFR';          --Device Product + Master Title + Identifier + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_model_trade_id constant number := 526;
    k_pi_nvt_dev_pn_tit_identifier_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_MODEL_TRADE';          --Device Product + Master Title + Identifier + Model + Trademark
    k_pi_nvt_dev_pn_tit_identifier_model_trade_mfr_id constant number := 527;
    k_pi_nvt_dev_pn_tit_identifier_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_MODEL_TRADE_MFR';          --Device Product + Master Title + Identifier + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_type_id constant number := 528;
    k_pi_nvt_dev_pn_tit_identifier_type_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_TYPE';          --Device Product + Master Title + Identifier + Type
    k_pi_nvt_dev_pn_tit_identifier_type_mfr_id constant number := 529;
    k_pi_nvt_dev_pn_tit_identifier_type_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_TYPE_MFR';          --Device Product + Master Title + Identifier + Type + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_type_trade_id constant number := 530;
    k_pi_nvt_dev_pn_tit_identifier_type_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_TYPE_TRADE';          --Device Product + Master Title + Identifier + Type + Trademark
    k_pi_nvt_dev_pn_tit_identifier_type_trade_mfr_id constant number := 531;
    k_pi_nvt_dev_pn_tit_identifier_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_TYPE_TRADE_MFR';          --Device Product + Master Title + Identifier + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_type_model_id constant number := 532;
    k_pi_nvt_dev_pn_tit_identifier_type_model_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_TYPE_MODEL';          --Device Product + Master Title + Identifier + Type + Model
    k_pi_nvt_dev_pn_tit_identifier_type_model_mfr_id constant number := 533;
    k_pi_nvt_dev_pn_tit_identifier_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_TYPE_MODEL_MFR';          --Device Product + Master Title + Identifier + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_type_model_trade_id constant number := 534;
    k_pi_nvt_dev_pn_tit_identifier_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_TYPE_MODEL_TRADE';          --Device Product + Master Title + Identifier + Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_identifier_type_model_trade_mfr_id constant number := 535;
    k_pi_nvt_dev_pn_tit_identifier_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_TYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Master Title + Identifier + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_subtype_id constant number := 536;
    k_pi_nvt_dev_pn_tit_identifier_subtype_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_SUBTYPE';          --Device Product + Master Title + Identifier + Sub Type
    k_pi_nvt_dev_pn_tit_identifier_subtype_mfr_id constant number := 537;
    k_pi_nvt_dev_pn_tit_identifier_subtype_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_SUBTYPE_MFR';          --Device Product + Master Title + Identifier + Sub Type + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_subtype_trade_id constant number := 538;
    k_pi_nvt_dev_pn_tit_identifier_subtype_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_SUBTYPE_TRADE';          --Device Product + Master Title + Identifier + Sub Type + Trademark
    k_pi_nvt_dev_pn_tit_identifier_subtype_trade_mfr_id constant number := 539;
    k_pi_nvt_dev_pn_tit_identifier_subtype_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_SUBTYPE_TRADE_MFR';          --Device Product + Master Title + Identifier + Sub Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_subtype_model_id constant number := 540;
    k_pi_nvt_dev_pn_tit_identifier_subtype_model_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_SUBTYPE_MODEL';          --Device Product + Master Title + Identifier + Sub Type + Model
    k_pi_nvt_dev_pn_tit_identifier_subtype_model_mfr_id constant number := 541;
    k_pi_nvt_dev_pn_tit_identifier_subtype_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_SUBTYPE_MODEL_MFR';          --Device Product + Master Title + Identifier + Sub Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_subtype_model_trade_id constant number := 542;
    k_pi_nvt_dev_pn_tit_identifier_subtype_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_SUBTYPE_MODEL_TRADE'
    ;          --Device Product + Master Title + Identifier + Sub Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_identifier_subtype_model_trade_mfr_id constant number := 543;
    k_pi_nvt_dev_pn_tit_identifier_subtype_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_SUBTYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Master Title + Identifier + Sub Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_subtype_type_id constant number := 544;
    k_pi_nvt_dev_pn_tit_identifier_subtype_type_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_SUBTYPE_TYPE';          --Device Product + Master Title + Identifier + Sub Type + Type
    k_pi_nvt_dev_pn_tit_identifier_subtype_type_mfr_id constant number := 545;
    k_pi_nvt_dev_pn_tit_identifier_subtype_type_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_SUBTYPE_TYPE_MFR';          --Device Product + Master Title + Identifier + Sub Type + Type + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_subtype_type_trade_id constant number := 546;
    k_pi_nvt_dev_pn_tit_identifier_subtype_type_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_SUBTYPE_TYPE_TRADE';          --Device Product + Master Title + Identifier + Sub Type + Type + Trademark
    k_pi_nvt_dev_pn_tit_identifier_subtype_type_trade_mfr_id constant number := 547;
    k_pi_nvt_dev_pn_tit_identifier_subtype_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_SUBTYPE_TYPE_TRADE_MFR'
    ;          --Device Product + Master Title + Identifier + Sub Type + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_subtype_type_model_id constant number := 548;
    k_pi_nvt_dev_pn_tit_identifier_subtype_type_model_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_SUBTYPE_TYPE_MODEL';          --Device Product + Master Title + Identifier + Sub Type + Type + Model
    k_pi_nvt_dev_pn_tit_identifier_subtype_type_model_mfr_id constant number := 549;
    k_pi_nvt_dev_pn_tit_identifier_subtype_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_SUBTYPE_TYPE_MODEL_MFR'
    ;          --Device Product + Master Title + Identifier + Sub Type + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_subtype_type_model_trade_id constant number := 550;
    k_pi_nvt_dev_pn_tit_identifier_subtype_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_SUBTYPE_TYPE_MODEL_TRADE'
    ;          --Device Product + Master Title + Identifier + Sub Type + Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_identifier_subtype_type_model_trade_mfr_id constant number := 551;
    k_pi_nvt_dev_pn_tit_identifier_subtype_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_SUBTYPE_TYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Master Title + Identifier + Sub Type + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_list_id constant number := 552;
    k_pi_nvt_dev_pn_tit_identifier_list_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST';          --Device Product + Master Title + Identifier + Listing Num
    k_pi_nvt_dev_pn_tit_identifier_list_mfr_id constant number := 553;
    k_pi_nvt_dev_pn_tit_identifier_list_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_MFR';          --Device Product + Master Title + Identifier + Listing Num + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_list_trade_id constant number := 554;
    k_pi_nvt_dev_pn_tit_identifier_list_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_TRADE';          --Device Product + Master Title + Identifier + Listing Num + Trademark
    k_pi_nvt_dev_pn_tit_identifier_list_trade_mfr_id constant number := 555;
    k_pi_nvt_dev_pn_tit_identifier_list_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_TRADE_MFR';          --Device Product + Master Title + Identifier + Listing Num + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_list_model_id constant number := 556;
    k_pi_nvt_dev_pn_tit_identifier_list_model_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_MODEL';          --Device Product + Master Title + Identifier + Listing Num + Model
    k_pi_nvt_dev_pn_tit_identifier_list_model_mfr_id constant number := 557;
    k_pi_nvt_dev_pn_tit_identifier_list_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_MODEL_MFR';          --Device Product + Master Title + Identifier + Listing Num + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_list_model_trade_id constant number := 558;
    k_pi_nvt_dev_pn_tit_identifier_list_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_MODEL_TRADE';          --Device Product + Master Title + Identifier + Listing Num + Model + Trademark
    k_pi_nvt_dev_pn_tit_identifier_list_model_trade_mfr_id constant number := 559;
    k_pi_nvt_dev_pn_tit_identifier_list_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_MODEL_TRADE_MFR'
    ;          --Device Product + Master Title + Identifier + Listing Num + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_list_type_id constant number := 560;
    k_pi_nvt_dev_pn_tit_identifier_list_type_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_TYPE';          --Device Product + Master Title + Identifier + Listing Num + Type
    k_pi_nvt_dev_pn_tit_identifier_list_type_mfr_id constant number := 561;
    k_pi_nvt_dev_pn_tit_identifier_list_type_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_TYPE_MFR';          --Device Product + Master Title + Identifier + Listing Num + Type + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_list_type_trade_id constant number := 562;
    k_pi_nvt_dev_pn_tit_identifier_list_type_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_TYPE_TRADE';          --Device Product + Master Title + Identifier + Listing Num + Type + Trademark
    k_pi_nvt_dev_pn_tit_identifier_list_type_trade_mfr_id constant number := 563;
    k_pi_nvt_dev_pn_tit_identifier_list_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_TYPE_TRADE_MFR'
    ;          --Device Product + Master Title + Identifier + Listing Num + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_list_type_model_id constant number := 564;
    k_pi_nvt_dev_pn_tit_identifier_list_type_model_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_TYPE_MODEL';          --Device Product + Master Title + Identifier + Listing Num + Type + Model
    k_pi_nvt_dev_pn_tit_identifier_list_type_model_mfr_id constant number := 565;
    k_pi_nvt_dev_pn_tit_identifier_list_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_TYPE_MODEL_MFR'
    ;          --Device Product + Master Title + Identifier + Listing Num + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_list_type_model_trade_id constant number := 566;
    k_pi_nvt_dev_pn_tit_identifier_list_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_TYPE_MODEL_TRADE'
    ;          --Device Product + Master Title + Identifier + Listing Num + Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_identifier_list_type_model_trade_mfr_id constant number := 567;
    k_pi_nvt_dev_pn_tit_identifier_list_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_TYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Master Title + Identifier + Listing Num + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_id constant number := 568;
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_SUBTYPE';          --Device Product + Master Title + Identifier + Listing Num + Sub Type
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_mfr_id constant number := 569;
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_SUBTYPE_MFR';          --Device Product + Master Title + Identifier + Listing Num + Sub Type + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_trade_id constant number := 570;
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_SUBTYPE_TRADE';          --Device Product + Master Title + Identifier + Listing Num + Sub Type + Trademark
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_trade_mfr_id constant number := 571;
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_SUBTYPE_TRADE_MFR'
    ;          --Device Product + Master Title + Identifier + Listing Num + Sub Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_model_id constant number := 572;
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_model_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_SUBTYPE_MODEL';          --Device Product + Master Title + Identifier + Listing Num + Sub Type + Model
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_model_mfr_id constant number := 573;
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_SUBTYPE_MODEL_MFR'
    ;          --Device Product + Master Title + Identifier + Listing Num + Sub Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_model_trade_id constant number := 574;
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_SUBTYPE_MODEL_TRADE'
    ;          --Device Product + Master Title + Identifier + Listing Num + Sub Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_model_trade_mfr_id constant number := 575;
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_SUBTYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Master Title + Identifier + Listing Num + Sub Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_type_id constant number := 576;
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_type_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_SUBTYPE_TYPE';          --Device Product + Master Title + Identifier + Listing Num + Sub Type + Type
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_type_mfr_id constant number := 577;
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_type_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_SUBTYPE_TYPE_MFR'
    ;          --Device Product + Master Title + Identifier + Listing Num + Sub Type + Type + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_type_trade_id constant number := 578;
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_type_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_SUBTYPE_TYPE_TRADE'
    ;          --Device Product + Master Title + Identifier + Listing Num + Sub Type + Type + Trademark
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_type_trade_mfr_id constant number := 579;
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_SUBTYPE_TYPE_TRADE_MFR'
    ;          --Device Product + Master Title + Identifier + Listing Num + Sub Type + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_type_model_id constant number := 580;
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_type_model_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_SUBTYPE_TYPE_MODEL'
    ;          --Device Product + Master Title + Identifier + Listing Num + Sub Type + Type + Model
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_type_model_mfr_id constant number := 581;
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_SUBTYPE_TYPE_MODEL_MFR'
    ;          --Device Product + Master Title + Identifier + Listing Num + Sub Type + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_type_model_trade_id constant number := 582;
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_SUBTYPE_TYPE_MODEL_TRADE'
    ;          --Device Product + Master Title + Identifier + Listing Num + Sub Type + Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_type_model_trade_mfr_id constant number := 583;
    k_pi_nvt_dev_pn_tit_identifier_list_subtype_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_IDENTIFIER_LIST_SUBTYPE_TYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Master Title + Identifier + Listing Num + Sub Type + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_id constant number := 584;
    k_pi_nvt_dev_pn_tit_udi_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI';          --Device Product + Master Title + UDI
    k_pi_nvt_dev_pn_tit_udi_mfr_id constant number := 585;
    k_pi_nvt_dev_pn_tit_udi_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_MFR';          --Device Product + Master Title + UDI + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_trade_id constant number := 586;
    k_pi_nvt_dev_pn_tit_udi_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_TRADE';          --Device Product + Master Title + UDI + Trademark
    k_pi_nvt_dev_pn_tit_udi_trade_mfr_id constant number := 587;
    k_pi_nvt_dev_pn_tit_udi_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_TRADE_MFR';          --Device Product + Master Title + UDI + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_model_id constant number := 588;
    k_pi_nvt_dev_pn_tit_udi_model_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_MODEL';          --Device Product + Master Title + UDI + Model
    k_pi_nvt_dev_pn_tit_udi_model_mfr_id constant number := 589;
    k_pi_nvt_dev_pn_tit_udi_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_MODEL_MFR';          --Device Product + Master Title + UDI + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_model_trade_id constant number := 590;
    k_pi_nvt_dev_pn_tit_udi_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_MODEL_TRADE';          --Device Product + Master Title + UDI + Model + Trademark
    k_pi_nvt_dev_pn_tit_udi_model_trade_mfr_id constant number := 591;
    k_pi_nvt_dev_pn_tit_udi_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_MODEL_TRADE_MFR';          --Device Product + Master Title + UDI + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_type_id constant number := 592;
    k_pi_nvt_dev_pn_tit_udi_type_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_TYPE';          --Device Product + Master Title + UDI + Type
    k_pi_nvt_dev_pn_tit_udi_type_mfr_id constant number := 593;
    k_pi_nvt_dev_pn_tit_udi_type_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_TYPE_MFR';          --Device Product + Master Title + UDI + Type + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_type_trade_id constant number := 594;
    k_pi_nvt_dev_pn_tit_udi_type_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_TYPE_TRADE';          --Device Product + Master Title + UDI + Type + Trademark
    k_pi_nvt_dev_pn_tit_udi_type_trade_mfr_id constant number := 595;
    k_pi_nvt_dev_pn_tit_udi_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_TYPE_TRADE_MFR';          --Device Product + Master Title + UDI + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_type_model_id constant number := 596;
    k_pi_nvt_dev_pn_tit_udi_type_model_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_TYPE_MODEL';          --Device Product + Master Title + UDI + Type + Model
    k_pi_nvt_dev_pn_tit_udi_type_model_mfr_id constant number := 597;
    k_pi_nvt_dev_pn_tit_udi_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_TYPE_MODEL_MFR';          --Device Product + Master Title + UDI + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_type_model_trade_id constant number := 598;
    k_pi_nvt_dev_pn_tit_udi_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_TYPE_MODEL_TRADE';          --Device Product + Master Title + UDI + Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_udi_type_model_trade_mfr_id constant number := 599;
    k_pi_nvt_dev_pn_tit_udi_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_TYPE_MODEL_TRADE_MFR';          --Device Product + Master Title + UDI + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_subtype_id constant number := 600;
    k_pi_nvt_dev_pn_tit_udi_subtype_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_SUBTYPE';          --Device Product + Master Title + UDI + Sub Type
    k_pi_nvt_dev_pn_tit_udi_subtype_mfr_id constant number := 601;
    k_pi_nvt_dev_pn_tit_udi_subtype_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_SUBTYPE_MFR';          --Device Product + Master Title + UDI + Sub Type + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_subtype_trade_id constant number := 602;
    k_pi_nvt_dev_pn_tit_udi_subtype_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_SUBTYPE_TRADE';          --Device Product + Master Title + UDI + Sub Type + Trademark
    k_pi_nvt_dev_pn_tit_udi_subtype_trade_mfr_id constant number := 603;
    k_pi_nvt_dev_pn_tit_udi_subtype_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_SUBTYPE_TRADE_MFR';          --Device Product + Master Title + UDI + Sub Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_subtype_model_id constant number := 604;
    k_pi_nvt_dev_pn_tit_udi_subtype_model_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_SUBTYPE_MODEL';          --Device Product + Master Title + UDI + Sub Type + Model
    k_pi_nvt_dev_pn_tit_udi_subtype_model_mfr_id constant number := 605;
    k_pi_nvt_dev_pn_tit_udi_subtype_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_SUBTYPE_MODEL_MFR';          --Device Product + Master Title + UDI + Sub Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_subtype_model_trade_id constant number := 606;
    k_pi_nvt_dev_pn_tit_udi_subtype_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_SUBTYPE_MODEL_TRADE';          --Device Product + Master Title + UDI + Sub Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_udi_subtype_model_trade_mfr_id constant number := 607;
    k_pi_nvt_dev_pn_tit_udi_subtype_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_SUBTYPE_MODEL_TRADE_MFR';          --Device Product + Master Title + UDI + Sub Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_subtype_type_id constant number := 608;
    k_pi_nvt_dev_pn_tit_udi_subtype_type_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_SUBTYPE_TYPE';          --Device Product + Master Title + UDI + Sub Type + Type
    k_pi_nvt_dev_pn_tit_udi_subtype_type_mfr_id constant number := 609;
    k_pi_nvt_dev_pn_tit_udi_subtype_type_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_SUBTYPE_TYPE_MFR';          --Device Product + Master Title + UDI + Sub Type + Type + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_subtype_type_trade_id constant number := 610;
    k_pi_nvt_dev_pn_tit_udi_subtype_type_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_SUBTYPE_TYPE_TRADE';          --Device Product + Master Title + UDI + Sub Type + Type + Trademark
    k_pi_nvt_dev_pn_tit_udi_subtype_type_trade_mfr_id constant number := 611;
    k_pi_nvt_dev_pn_tit_udi_subtype_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_SUBTYPE_TYPE_TRADE_MFR';          --Device Product + Master Title + UDI + Sub Type + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_subtype_type_model_id constant number := 612;
    k_pi_nvt_dev_pn_tit_udi_subtype_type_model_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_SUBTYPE_TYPE_MODEL';          --Device Product + Master Title + UDI + Sub Type + Type + Model
    k_pi_nvt_dev_pn_tit_udi_subtype_type_model_mfr_id constant number := 613;
    k_pi_nvt_dev_pn_tit_udi_subtype_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_SUBTYPE_TYPE_MODEL_MFR';          --Device Product + Master Title + UDI + Sub Type + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_subtype_type_model_trade_id constant number := 614;
    k_pi_nvt_dev_pn_tit_udi_subtype_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_SUBTYPE_TYPE_MODEL_TRADE';          --Device Product + Master Title + UDI + Sub Type + Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_udi_subtype_type_model_trade_mfr_id constant number := 615;
    k_pi_nvt_dev_pn_tit_udi_subtype_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_SUBTYPE_TYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Master Title + UDI + Sub Type + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_list_id constant number := 616;
    k_pi_nvt_dev_pn_tit_udi_list_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST';          --Device Product + Master Title + UDI + Listing Num
    k_pi_nvt_dev_pn_tit_udi_list_mfr_id constant number := 617;
    k_pi_nvt_dev_pn_tit_udi_list_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_MFR';          --Device Product + Master Title + UDI + Listing Num + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_list_trade_id constant number := 618;
    k_pi_nvt_dev_pn_tit_udi_list_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_TRADE';          --Device Product + Master Title + UDI + Listing Num + Trademark
    k_pi_nvt_dev_pn_tit_udi_list_trade_mfr_id constant number := 619;
    k_pi_nvt_dev_pn_tit_udi_list_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_TRADE_MFR';          --Device Product + Master Title + UDI + Listing Num + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_list_model_id constant number := 620;
    k_pi_nvt_dev_pn_tit_udi_list_model_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_MODEL';          --Device Product + Master Title + UDI + Listing Num + Model
    k_pi_nvt_dev_pn_tit_udi_list_model_mfr_id constant number := 621;
    k_pi_nvt_dev_pn_tit_udi_list_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_MODEL_MFR';          --Device Product + Master Title + UDI + Listing Num + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_list_model_trade_id constant number := 622;
    k_pi_nvt_dev_pn_tit_udi_list_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_MODEL_TRADE';          --Device Product + Master Title + UDI + Listing Num + Model + Trademark
    k_pi_nvt_dev_pn_tit_udi_list_model_trade_mfr_id constant number := 623;
    k_pi_nvt_dev_pn_tit_udi_list_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_MODEL_TRADE_MFR';          --Device Product + Master Title + UDI + Listing Num + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_list_type_id constant number := 624;
    k_pi_nvt_dev_pn_tit_udi_list_type_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_TYPE';          --Device Product + Master Title + UDI + Listing Num + Type
    k_pi_nvt_dev_pn_tit_udi_list_type_mfr_id constant number := 625;
    k_pi_nvt_dev_pn_tit_udi_list_type_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_TYPE_MFR';          --Device Product + Master Title + UDI + Listing Num + Type + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_list_type_trade_id constant number := 626;
    k_pi_nvt_dev_pn_tit_udi_list_type_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_TYPE_TRADE';          --Device Product + Master Title + UDI + Listing Num + Type + Trademark
    k_pi_nvt_dev_pn_tit_udi_list_type_trade_mfr_id constant number := 627;
    k_pi_nvt_dev_pn_tit_udi_list_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_TYPE_TRADE_MFR';          --Device Product + Master Title + UDI + Listing Num + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_list_type_model_id constant number := 628;
    k_pi_nvt_dev_pn_tit_udi_list_type_model_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_TYPE_MODEL';          --Device Product + Master Title + UDI + Listing Num + Type + Model
    k_pi_nvt_dev_pn_tit_udi_list_type_model_mfr_id constant number := 629;
    k_pi_nvt_dev_pn_tit_udi_list_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_TYPE_MODEL_MFR';          --Device Product + Master Title + UDI + Listing Num + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_list_type_model_trade_id constant number := 630;
    k_pi_nvt_dev_pn_tit_udi_list_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_TYPE_MODEL_TRADE';          --Device Product + Master Title + UDI + Listing Num + Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_udi_list_type_model_trade_mfr_id constant number := 631;
    k_pi_nvt_dev_pn_tit_udi_list_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_TYPE_MODEL_TRADE_MFR';          --Device Product + Master Title + UDI + Listing Num + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_list_subtype_id constant number := 632;
    k_pi_nvt_dev_pn_tit_udi_list_subtype_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_SUBTYPE';          --Device Product + Master Title + UDI + Listing Num + Sub Type
    k_pi_nvt_dev_pn_tit_udi_list_subtype_mfr_id constant number := 633;
    k_pi_nvt_dev_pn_tit_udi_list_subtype_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_SUBTYPE_MFR';          --Device Product + Master Title + UDI + Listing Num + Sub Type + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_list_subtype_trade_id constant number := 634;
    k_pi_nvt_dev_pn_tit_udi_list_subtype_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_SUBTYPE_TRADE';          --Device Product + Master Title + UDI + Listing Num + Sub Type + Trademark
    k_pi_nvt_dev_pn_tit_udi_list_subtype_trade_mfr_id constant number := 635;
    k_pi_nvt_dev_pn_tit_udi_list_subtype_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_SUBTYPE_TRADE_MFR';          --Device Product + Master Title + UDI + Listing Num + Sub Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_list_subtype_model_id constant number := 636;
    k_pi_nvt_dev_pn_tit_udi_list_subtype_model_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_SUBTYPE_MODEL';          --Device Product + Master Title + UDI + Listing Num + Sub Type + Model
    k_pi_nvt_dev_pn_tit_udi_list_subtype_model_mfr_id constant number := 637;
    k_pi_nvt_dev_pn_tit_udi_list_subtype_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_SUBTYPE_MODEL_MFR';          --Device Product + Master Title + UDI + Listing Num + Sub Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_list_subtype_model_trade_id constant number := 638;
    k_pi_nvt_dev_pn_tit_udi_list_subtype_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_SUBTYPE_MODEL_TRADE';          --Device Product + Master Title + UDI + Listing Num + Sub Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_udi_list_subtype_model_trade_mfr_id constant number := 639;
    k_pi_nvt_dev_pn_tit_udi_list_subtype_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_SUBTYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Master Title + UDI + Listing Num + Sub Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_list_subtype_type_id constant number := 640;
    k_pi_nvt_dev_pn_tit_udi_list_subtype_type_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_SUBTYPE_TYPE';          --Device Product + Master Title + UDI + Listing Num + Sub Type + Type
    k_pi_nvt_dev_pn_tit_udi_list_subtype_type_mfr_id constant number := 641;
    k_pi_nvt_dev_pn_tit_udi_list_subtype_type_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_SUBTYPE_TYPE_MFR';          --Device Product + Master Title + UDI + Listing Num + Sub Type + Type + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_list_subtype_type_trade_id constant number := 642;
    k_pi_nvt_dev_pn_tit_udi_list_subtype_type_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_SUBTYPE_TYPE_TRADE';          --Device Product + Master Title + UDI + Listing Num + Sub Type + Type + Trademark
    k_pi_nvt_dev_pn_tit_udi_list_subtype_type_trade_mfr_id constant number := 643;
    k_pi_nvt_dev_pn_tit_udi_list_subtype_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_SUBTYPE_TYPE_TRADE_MFR'
    ;          --Device Product + Master Title + UDI + Listing Num + Sub Type + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_list_subtype_type_model_id constant number := 644;
    k_pi_nvt_dev_pn_tit_udi_list_subtype_type_model_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_SUBTYPE_TYPE_MODEL';          --Device Product + Master Title + UDI + Listing Num + Sub Type + Type + Model
    k_pi_nvt_dev_pn_tit_udi_list_subtype_type_model_mfr_id constant number := 645;
    k_pi_nvt_dev_pn_tit_udi_list_subtype_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_SUBTYPE_TYPE_MODEL_MFR'
    ;          --Device Product + Master Title + UDI + Listing Num + Sub Type + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_list_subtype_type_model_trade_id constant number := 646;
    k_pi_nvt_dev_pn_tit_udi_list_subtype_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_SUBTYPE_TYPE_MODEL_TRADE'
    ;          --Device Product + Master Title + UDI + Listing Num + Sub Type + Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_udi_list_subtype_type_model_trade_mfr_id constant number := 647;
    k_pi_nvt_dev_pn_tit_udi_list_subtype_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_LIST_SUBTYPE_TYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Master Title + UDI + Listing Num + Sub Type + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_id constant number := 648;
    k_pi_nvt_dev_pn_tit_udi_identifier_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER';          --Device Product + Master Title + UDI + Identifier
    k_pi_nvt_dev_pn_tit_udi_identifier_mfr_id constant number := 649;
    k_pi_nvt_dev_pn_tit_udi_identifier_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_MFR';          --Device Product + Master Title + UDI + Identifier + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_trade_id constant number := 650;
    k_pi_nvt_dev_pn_tit_udi_identifier_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_TRADE';          --Device Product + Master Title + UDI + Identifier + Trademark
    k_pi_nvt_dev_pn_tit_udi_identifier_trade_mfr_id constant number := 651;
    k_pi_nvt_dev_pn_tit_udi_identifier_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_TRADE_MFR';          --Device Product + Master Title + UDI + Identifier + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_model_id constant number := 652;
    k_pi_nvt_dev_pn_tit_udi_identifier_model_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_MODEL';          --Device Product + Master Title + UDI + Identifier + Model
    k_pi_nvt_dev_pn_tit_udi_identifier_model_mfr_id constant number := 653;
    k_pi_nvt_dev_pn_tit_udi_identifier_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_MODEL_MFR';          --Device Product + Master Title + UDI + Identifier + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_model_trade_id constant number := 654;
    k_pi_nvt_dev_pn_tit_udi_identifier_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_MODEL_TRADE';          --Device Product + Master Title + UDI + Identifier + Model + Trademark
    k_pi_nvt_dev_pn_tit_udi_identifier_model_trade_mfr_id constant number := 655;
    k_pi_nvt_dev_pn_tit_udi_identifier_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_MODEL_TRADE_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_type_id constant number := 656;
    k_pi_nvt_dev_pn_tit_udi_identifier_type_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_TYPE';          --Device Product + Master Title + UDI + Identifier + Type
    k_pi_nvt_dev_pn_tit_udi_identifier_type_mfr_id constant number := 657;
    k_pi_nvt_dev_pn_tit_udi_identifier_type_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_TYPE_MFR';          --Device Product + Master Title + UDI + Identifier + Type + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_type_trade_id constant number := 658;
    k_pi_nvt_dev_pn_tit_udi_identifier_type_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_TYPE_TRADE';          --Device Product + Master Title + UDI + Identifier + Type + Trademark
    k_pi_nvt_dev_pn_tit_udi_identifier_type_trade_mfr_id constant number := 659;
    k_pi_nvt_dev_pn_tit_udi_identifier_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_TYPE_TRADE_MFR';          --Device Product + Master Title + UDI + Identifier + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_type_model_id constant number := 660;
    k_pi_nvt_dev_pn_tit_udi_identifier_type_model_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_TYPE_MODEL';          --Device Product + Master Title + UDI + Identifier + Type + Model
    k_pi_nvt_dev_pn_tit_udi_identifier_type_model_mfr_id constant number := 661;
    k_pi_nvt_dev_pn_tit_udi_identifier_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_TYPE_MODEL_MFR';          --Device Product + Master Title + UDI + Identifier + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_type_model_trade_id constant number := 662;
    k_pi_nvt_dev_pn_tit_udi_identifier_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_TYPE_MODEL_TRADE'
    ;          --Device Product + Master Title + UDI + Identifier + Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_udi_identifier_type_model_trade_mfr_id constant number := 663;
    k_pi_nvt_dev_pn_tit_udi_identifier_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_TYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_id constant number := 664;
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_SUBTYPE';          --Device Product + Master Title + UDI + Identifier + Sub Type
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_mfr_id constant number := 665;
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_SUBTYPE_MFR';          --Device Product + Master Title + UDI + Identifier + Sub Type + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_trade_id constant number := 666;
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_SUBTYPE_TRADE';          --Device Product + Master Title + UDI + Identifier + Sub Type + Trademark
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_trade_mfr_id constant number := 667;
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_SUBTYPE_TRADE_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Sub Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_model_id constant number := 668;
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_model_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_SUBTYPE_MODEL';          --Device Product + Master Title + UDI + Identifier + Sub Type + Model
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_model_mfr_id constant number := 669;
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_SUBTYPE_MODEL_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Sub Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_model_trade_id constant number := 670;
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_SUBTYPE_MODEL_TRADE'
    ;          --Device Product + Master Title + UDI + Identifier + Sub Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_model_trade_mfr_id constant number := 671;
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_SUBTYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Sub Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_type_id constant number := 672;
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_type_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_SUBTYPE_TYPE';          --Device Product + Master Title + UDI + Identifier + Sub Type + Type
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_type_mfr_id constant number := 673;
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_type_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_SUBTYPE_TYPE_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Sub Type + Type + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_type_trade_id constant number := 674;
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_type_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_SUBTYPE_TYPE_TRADE'
    ;          --Device Product + Master Title + UDI + Identifier + Sub Type + Type + Trademark
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_type_trade_mfr_id constant number := 675;
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_SUBTYPE_TYPE_TRADE_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Sub Type + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_type_model_id constant number := 676;
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_type_model_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_SUBTYPE_TYPE_MODEL'
    ;          --Device Product + Master Title + UDI + Identifier + Sub Type + Type + Model
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_type_model_mfr_id constant number := 677;
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_SUBTYPE_TYPE_MODEL_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Sub Type + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_type_model_trade_id constant number := 678;
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_SUBTYPE_TYPE_MODEL_TRADE'
    ;          --Device Product + Master Title + UDI + Identifier + Sub Type + Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_type_model_trade_mfr_id constant number := 679;
    k_pi_nvt_dev_pn_tit_udi_identifier_subtype_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_SUBTYPE_TYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Sub Type + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_list_id constant number := 680;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST';          --Device Product + Master Title + UDI + Identifier + Listing Num
    k_pi_nvt_dev_pn_tit_udi_identifier_list_mfr_id constant number := 681;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_MFR';          --Device Product + Master Title + UDI + Identifier + Listing Num + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_list_trade_id constant number := 682;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_TRADE';          --Device Product + Master Title + UDI + Identifier + Listing Num + Trademark
    k_pi_nvt_dev_pn_tit_udi_identifier_list_trade_mfr_id constant number := 683;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_TRADE_MFR';          --Device Product + Master Title + UDI + Identifier + Listing Num + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_list_model_id constant number := 684;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_model_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_MODEL';          --Device Product + Master Title + UDI + Identifier + Listing Num + Model
    k_pi_nvt_dev_pn_tit_udi_identifier_list_model_mfr_id constant number := 685;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_MODEL_MFR';          --Device Product + Master Title + UDI + Identifier + Listing Num + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_list_model_trade_id constant number := 686;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_MODEL_TRADE'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Model + Trademark
    k_pi_nvt_dev_pn_tit_udi_identifier_list_model_trade_mfr_id constant number := 687;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_MODEL_TRADE_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_list_type_id constant number := 688;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_type_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_TYPE';          --Device Product + Master Title + UDI + Identifier + Listing Num + Type
    k_pi_nvt_dev_pn_tit_udi_identifier_list_type_mfr_id constant number := 689;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_type_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_TYPE_MFR';          --Device Product + Master Title + UDI + Identifier + Listing Num + Type + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_list_type_trade_id constant number := 690;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_type_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_TYPE_TRADE'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Type + Trademark
    k_pi_nvt_dev_pn_tit_udi_identifier_list_type_trade_mfr_id constant number := 691;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_TYPE_TRADE_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_list_type_model_id constant number := 692;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_type_model_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_TYPE_MODEL'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Type + Model
    k_pi_nvt_dev_pn_tit_udi_identifier_list_type_model_mfr_id constant number := 693;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_TYPE_MODEL_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_list_type_model_trade_id constant number := 694;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_TYPE_MODEL_TRADE'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_udi_identifier_list_type_model_trade_mfr_id constant number := 695;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_TYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_id constant number := 696;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_SUBTYPE';          --Device Product + Master Title + UDI + Identifier + Listing Num + Sub Type
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_mfr_id constant number := 697;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_SUBTYPE_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Sub Type + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_trade_id constant number := 698;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_SUBTYPE_TRADE'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Sub Type + Trademark
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_trade_mfr_id constant number := 699;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_SUBTYPE_TRADE_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Sub Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_model_id constant number := 700;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_model_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_SUBTYPE_MODEL'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Sub Type + Model
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_model_mfr_id constant number := 701;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_SUBTYPE_MODEL_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Sub Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_model_trade_id constant number := 702;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_SUBTYPE_MODEL_TRADE'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Sub Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_model_trade_mfr_id constant number := 703;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_SUBTYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Sub Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_type_id constant number := 704;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_type_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_SUBTYPE_TYPE'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Sub Type + Type
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_type_mfr_id constant number := 705;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_type_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_SUBTYPE_TYPE_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Sub Type + Type + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_type_trade_id constant number := 706;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_type_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_SUBTYPE_TYPE_TRADE'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Sub Type + Type + Trademark
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_type_trade_mfr_id constant number := 707;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_type_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_SUBTYPE_TYPE_TRADE_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Sub Type + Type + Trademark + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_type_model_id constant number := 708;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_type_model_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_SUBTYPE_TYPE_MODEL'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Sub Type + Type + Model
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_type_model_mfr_id constant number := 709;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_type_model_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_SUBTYPE_TYPE_MODEL_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Sub Type + Type + Model + Manufacturer
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_type_model_trade_id constant number := 710;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_type_model_trade_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_SUBTYPE_TYPE_MODEL_TRADE'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Sub Type + Type + Model + Trademark
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_type_model_trade_mfr_id constant number := 711;
    k_pi_nvt_dev_pn_tit_udi_identifier_list_subtype_type_model_trade_mfr_code constant varchar2(200 char) := 'DEV_PN_TIT_UDI_IDENTIFIER_LIST_SUBTYPE_TYPE_MODEL_TRADE_MFR'
    ;          --Device Product + Master Title + UDI + Identifier + Listing Num + Sub Type + Type + Model + Trademark + Manufacturer
    k_pi_nvt_dev_usr_defined_id constant number := 1990;
    k_pi_nvt_dev_usr_defined_code constant varchar2(200 char) := 'DEV_USR_DEFINED';          --User-Defined Device
    k_pi_nvt_dev_devid_id constant number := 2000;
    k_pi_nvt_dev_devid_code constant varchar2(200 char) := 'DEV_DEVID';          --Specifc Device (DEVID)

   -- BACKWARDS COMPATIBILITY:
    k_pi_nvt_auth_nums_id constant number := k_pi_nvt_lic_auth_num_id;
    k_pi_nvt_auth_nums_code constant varchar2(200 char) := k_pi_nvt_lic_auth_num_code;             -- Authorisation Number should be specific.  But in the UK this is synonymous with SP and does not really carry Brand information, because the Formulation is authorised by MHRA.
    k_pi_nvt_pr_name_mp_mpid_id constant number := k_pi_nvt_mp_mpid_id;
    k_pi_nvt_pr_name_mp_mpid_code constant varchar2(200 char) := k_pi_nvt_mp_mpid_code;             -- Specific Medicinal Product
    k_pi_nvt_pr_name_mp_pp_phpid_id constant number := k_pi_nvt_mp_phpid_id;
    k_pi_nvt_pr_name_mp_pp_phpid_code constant varchar2(200 char) := k_pi_nvt_mp_phpid_code;            -- Specific Medicinal Pharmaceutical Product
    k_pi_nvt_pr_user_defined_id constant number := k_pi_nvt_prn_usr_id;
    k_pi_nvt_pr_user_defined_code constant varchar2(200 char) := k_pi_nvt_prn_usr_code;
    k_pi_nvt_pr_dev_user_defined_id constant number := k_pi_nvt_dev_usr_defined_id;
    k_pi_nvt_pr_dev_user_defined_code constant varchar2(200 char) := k_pi_nvt_dev_usr_defined_code;
    k_pi_nvt_pr_dev_devid_id constant number := k_pi_nvt_dev_devid_id;
    k_pi_nvt_pr_dev_devid_code constant varchar2(200 char) := k_pi_nvt_dev_devid_code;

   -- vvvvv MOST SPECIFIC vvvvv

   -- Product/Substance Term Types
   -- VW_LK_MPD_TERM_TYPE
    k_tt_unknown_id constant number := mpd_lookups.k_tt_unknown_id;
    k_tt_unknown_txt constant varchar2(20 char) := mpd_lookups.k_tt_unknown_txt;
    k_tt_unknown_code constant varchar2(60 char) := mpd_lookups.k_tt_unknown_code;
    k_tt_development_id constant number := mpd_lookups.k_tt_development_id;
    k_tt_development_txt constant varchar2(20 char) := mpd_lookups.k_tt_development_txt;
    k_tt_development_code constant varchar2(60 char) := mpd_lookups.k_tt_development_code;
    k_tt_proposed_id constant number := mpd_lookups.k_tt_proposed_id;
    k_tt_proposed_txt constant varchar2(20 char) := mpd_lookups.k_tt_proposed_txt;
    k_tt_proposed_code constant varchar2(60 char) := mpd_lookups.k_tt_proposed_code;
    k_tt_standard_id constant number := mpd_lookups.k_tt_standard_id;
    k_tt_standard_txt constant varchar2(20 char) := mpd_lookups.k_tt_standard_txt;
    k_tt_standard_code constant varchar2(60 char) := mpd_lookups.k_tt_standard_code;
    k_tt_user_id constant number := mpd_lookups.k_tt_user_id;
    k_tt_user_txt constant varchar2(20 char) := mpd_lookups.k_tt_user_txt;
    k_tt_user_code constant varchar2(60 char) := mpd_lookups.k_tt_user_code;
    k_tt_global_id constant number := mpd_lookups.k_tt_global_id;
    k_tt_global_txt constant varchar2(20 char) := mpd_lookups.k_tt_global_txt;
    k_tt_global_code constant varchar2(60 char) := mpd_lookups.k_tt_global_code;

   -- Product/Substance Authorisation Types
   -- VW_LK_MPD_TERM_TYPE
    k_at_unknown_id constant number := mpd_lookups.k_at_unknown_id;
    k_at_unknown_txt constant varchar2(20 char) := mpd_lookups.k_at_unknown_txt;
    k_at_unknown_code constant varchar2(60 char) := mpd_lookups.k_at_unknown_code;
    k_at_investigational_id constant number := mpd_lookups.k_at_investigational_id;
    k_at_investigational_txt constant varchar2(20 char) := mpd_lookups.k_at_investigational_txt;
    k_at_investigational_code constant varchar2(60 char) := mpd_lookups.k_at_investigational_code;
    k_at_proposed_id constant number := mpd_lookups.k_at_proposed_id;
    k_at_proposed_txt constant varchar2(20 char) := mpd_lookups.k_at_proposed_txt;
    k_at_proposed_code constant varchar2(60 char) := mpd_lookups.k_at_proposed_code;
    k_at_authorised_id constant number := mpd_lookups.k_at_authorised_id;
    k_at_authorised_txt constant varchar2(20 char) := mpd_lookups.k_at_authorised_txt;
    k_at_authorised_code constant varchar2(60 char) := mpd_lookups.k_at_authorised_code;
    k_at_user_id constant number := mpd_lookups.k_at_user_id;
    k_at_user_txt constant varchar2(20 char) := mpd_lookups.k_at_user_txt;
    k_at_user_code constant varchar2(60 char) := mpd_lookups.k_at_user_code;
    k_at_global_id constant number := mpd_lookups.k_at_global_id;
    k_at_global_txt constant varchar2(20 char) := mpd_lookups.k_at_global_txt;
    k_at_global_code constant varchar2(60 char) := mpd_lookups.k_at_global_code;
   
   -- Product Types
   -- VW_LK_MPD_PRODUCT_TYPE
    k_product_type_unknown_id constant number := mpd_lookups.k_product_type_unknown_id;
    k_product_type_unknown_txt constant varchar2(60 char) := mpd_lookups.k_product_type_unknown_txt;           -- -0   Unknown
    k_product_type_medicine_id constant number := mpd_lookups.k_product_type_medicine_id;
    k_product_type_medicine_txt constant varchar2(60 char) := mpd_lookups.k_product_type_medicine_txt;          --  001 Medicinal product / Drug / Scientific Product / Substance
    k_product_type_herbal_id constant number := mpd_lookups.k_product_type_herbal_id;
    k_product_type_herbal_txt constant varchar2(60 char) := mpd_lookups.k_product_type_herbal_txt;            --  002 Herbal remedy
    k_product_type_vaccine_id constant number := mpd_lookups.k_product_type_vaccine_id;
    k_product_type_vaccine_txt constant varchar2(60 char) := mpd_lookups.k_product_type_vaccine_txt;           --  003 Vaccine
    k_product_type_homeopathic_id constant number := mpd_lookups.k_product_type_homeopathic_id;
    k_product_type_homeopathic_txt constant varchar2(60 char) := mpd_lookups.k_product_type_homeopathic_txt;       --  005 Homeopathic remedy
    k_product_type_dietary_supp_id constant number := mpd_lookups.k_product_type_dietary_supp_id;
    k_product_type_dietary_supp_txt constant varchar2(60 char) := mpd_lookups.k_product_type_dietary_supp_txt;      --  006 Dietary supplement
    k_product_type_radio_id constant number := mpd_lookups.k_product_type_radio_id;
    k_product_type_radio_txt constant varchar2(60 char) := mpd_lookups.k_product_type_radio_txt;             --  007 Radio-pharmaceutical
    k_product_type_blood_prd_id constant number := mpd_lookups.k_product_type_blood_prd_id;
    k_product_type_blood_prd_txt constant varchar2(60 char) := mpd_lookups.k_product_type_blood_prd_txt;         --  008 Blood product
    k_product_type_diag_agent_id constant number := mpd_lookups.k_product_type_diag_agent_id;
    k_product_type_diag_agent_txt constant varchar2(60 char) := mpd_lookups.k_product_type_diag_agent_txt;        --  009 Diagnostic agent
    k_product_type_trad_med_id constant number := mpd_lookups.k_product_type_trad_med_id;
    k_product_type_trad_med_txt constant varchar2(60 char) := mpd_lookups.k_product_type_trad_med_txt;          --  010 Traditional Medicine
    k_product_type_med_with_herbal_id constant number := mpd_lookups.k_product_type_med_with_herbal_id;
    k_product_type_med_with_herbal_txt constant varchar2(60 char) := mpd_lookups.k_product_type_med_with_herbal_txt;   --  011 Medicinal product with herbal
    k_product_type_cosmetic_id constant number := mpd_lookups.k_product_type_cosmetic_id;
    k_product_type_cosmetic_txt constant varchar2(60 char) := mpd_lookups.k_product_type_cosmetic_txt;          --  015 Cosmetic
    k_product_type_device_id constant number := mpd_lookups.k_product_type_device_id;
    k_product_type_device_txt constant varchar2(60 char) := mpd_lookups.k_product_type_device_txt;            --  020 Devices
    k_product_type_med_with_device_id constant number := mpd_lookups.k_product_type_med_with_device_id;
    k_product_type_med_with_device_txt constant varchar2(60 char) := mpd_lookups.k_product_type_med_with_device_txt;   --  021 Combined Medicinal Products + Devices
    k_product_type_counterfeit_id constant number := mpd_lookups.k_product_type_counterfeit_id;
    k_product_type_counterfeit_txt constant varchar2(60 char) := mpd_lookups.k_product_type_counterfeit_txt;       --  040 Counterfeits?
    k_product_type_efag_id constant number := mpd_lookups.k_product_type_efag_id;
    k_product_type_efag_txt constant varchar2(60 char) := mpd_lookups.k_product_type_efag_txt;              --  050 E-Cigarettes

   -- Ingredient Role Types
   -- VW_LK_MPD_INGREDIENT_ROLE                                                                            
    k_irt_unknown_id constant number := mpd_lookups.k_irt_unknown_id;
    k_irt_unknown_code constant varchar2(10 char) := mpd_lookups.k_irt_unknown_code;
    k_irt_active_id constant number := mpd_lookups.k_irt_active_id;
    k_irt_active_code constant varchar2(10 char) := mpd_lookups.k_irt_active_code;
    k_irt_excipient_id constant number := mpd_lookups.k_irt_excipient_id;
    k_irt_excipient_code constant varchar2(10 char) := mpd_lookups.k_irt_excipient_code;
    k_irt_adjuvant_id constant number := mpd_lookups.k_irt_adjuvant_id;
    k_irt_adjuvant_code constant varchar2(10 char) := mpd_lookups.k_irt_adjuvant_code;   

   -- Halo GOM_LV lookup codes
    k_gom_lv_ref_id_uom constant number := mpd_lookups.k_gom_lv_ref_id_uom;
    k_gom_lv_ref_id_con_type constant number := mpd_lookups.k_gom_lv_ref_id_con_type;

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

   -- Helper functions: Code to ID
    function find_sp_by_sci_code (
        p_sci_code in varchar2
    ) return number;

    function get_pnv_type_id (
        p_name_variation_type_code in varchar2
    ) return number;
   
   -- Helper functions: ID to Code
    function get_pi_id (
        p_halo_code in varchar2
    ) return number;

    function get_sp_id (
        p_halo_code in varchar2
    ) return number;

    function get_pi_code (
        p_pi_id in number
    ) return varchar2;

    function get_sp_code (
        p_sp_id in number
    ) return varchar2;

    function get_pi_id_by_name (
        p_product_name_variation in varchar2
    ) return number;

    function get_pnv_type_code (
        p_name_variation_type_id in number
    ) return varchar2;

    function get_pi_id_for_unspecific_term (
        p_unspecific_term_id in number
    ) return number;

   -- *************************************************** HELPERS ***************************************************

    procedure recompile_me;

    procedure init_mpd_name_variation_types;

    procedure init_mpd_name_variation_types_basic;

    procedure init_mpd_name_variation_types_basic_pi_medicines;

    procedure init_mpd_name_variation_types_basic_pi_devices;

    procedure init_mpd_name_variation_types_superuser;

    procedure set_defaults;

    procedure set_defaults_dkma;

    procedure set_defaults_mhra;

    procedure set_defaults_superuser;
   --PROCEDURE BUILD_SINGLE_MANUAL_SP (p_MPD_SP_ID IN NUMBER);
    function get_sp_tab (
        p_mpd_mp_id in number
    ) return typ_number;

    function get_nvt_enabled (
        p_code in varchar2
    ) return boolean;

   -- *************************************************** EVENT DRIVEN ***************************************************

   -- License events
    procedure license_created (
        p_license_id in number
    );

    procedure license_created (
        p_master_id in number,
        p_revision  in number
    );

    procedure license_updated (
        p_license_id in number
    );

    procedure license_updated (
        p_master_id in number,
        p_revision  in number
    );

    procedure license_nullified (
        p_license_id in number
    );

    procedure license_nullified (
        p_master_id in number,
        p_revision  in number
    );

    procedure license_denullified (
        p_license_id in number
    );

    procedure license_denullified (
        p_master_id in number,
        p_revision  in number
    );

    procedure mp_license_linked (
        p_license_master_id in number,
        p_mpd_mp_master_id  in number
    );

    procedure mp_license_unlinked (
        p_license_master_id in number,
        p_mpd_mp_master_id  in number
    );

   -- Product events
    procedure product_created (
        p_product_id in number
    );

    procedure product_updated (
        p_product_id in number
    );

    procedure product_nullified (
        p_product_id in number
    );

    procedure product_denullified (
        p_product_id in number
    );

   -- Substance events
    procedure substance_created (
        p_mpd_substance_id in number
    );

    procedure substance_updated (
        p_mpd_substance_id in number
    );

    procedure substance_nullified (
        p_mpd_substance_id in number
    );

   -- Substance Group events
    procedure substance_grp_created (
        p_sub_grp_id in number
    );

    procedure substance_grp_updated (
        p_sub_grp_id in number
    );

    procedure substance_grp_nullified (
        p_sub_grp_id in number
    );

    procedure substance_grp_linked (
        p_sub_grp_id   in number,
        p_substance_id in number
    );

    procedure substance_grp_unlinked (
        p_sub_grp_id   in number,
        p_substance_id in number
    );

   -- Unspecific Term events
    procedure unspecific_term_created (
        p_unspecific_term_id in number
    );

    procedure unspecific_term_updated (
        p_unspecific_term_id in number
    );

    procedure unspecific_term_nullified (
        p_unspecific_term_id in number
    );

   -- Device events
    procedure device_created (
        p_device_id in number
    );

    procedure device_updated (
        p_device_id in number
    );

    procedure device_nullified (
        p_device_id in number
    );

    procedure device_denullified (
        p_device_id in number
    );

   -- Product/Device combination events
    procedure product_device_comb_created (
        p_product_id in number,
        p_device_id  in number
    );

    procedure product_device_comb_created (
        p_product_master_id in number,
        p_product_revision  in number,
        p_device_master_id  in number,
        p_device_revision   in number
    );

    procedure product_device_comb_updated (
        p_product_id in number,
        p_device_id  in number
    );

    procedure product_device_comb_updated (
        p_product_master_id in number,
        p_product_revision  in number,
        p_device_master_id  in number,
        p_device_revision   in number
    );

    procedure product_device_comb_nullified (
        p_product_id in number,
        p_device_id  in number
    );

    procedure product_device_comb_nullified (
        p_product_master_id in number,
        p_product_revision  in number,
        p_device_master_id  in number,
        p_device_revision   in number
    );

   -- Product Groups (Manual PI)
    procedure product_grp_created (
        p_mp_group_id in number
    );

    procedure product_grp_created (
        p_halo_code in varchar2
    );

    procedure product_grp_updated (
        p_mp_group_id in number
    );

    procedure product_grp_updated (
        p_halo_code in varchar2
    );

    procedure product_grp_nullified (
        p_mp_group_id in number
    );

    procedure product_grp_nullified (
        p_halo_code in varchar2
    );

    procedure product_grp_denullified (
        p_mp_group_id in number
    );

    procedure product_grp_linked (
        p_grp_master_id    in number,
        p_mpd_mp_master_id in number
    );

    procedure product_grp_unlinked (
        p_grp_master_id    in number,
        p_mpd_mp_master_id in number
    );

   -- Helper for mocking up Product Groups
    procedure auto_create_prd_group (
        p_group_name in varchar2
    );

   -- Scientific Ingredient Groups (Manual SP)
    procedure sci_ing_grp_created (
        p_sci_ing_grp_id in number
    );

    procedure sci_ing_grp_created (
        p_master_id in number,
        p_revision  in number
    );

    procedure sci_ing_grp_updated (
        p_sci_ing_grp_id in number
    );

    procedure sci_ing_grp_updated (
        p_master_id in number,
        p_revision  in number
    );

    procedure sci_ing_grp_nullified (
        p_sci_ing_grp_id in number
    );

    procedure sci_ing_grp_nullified (
        p_master_id in number,
        p_revision  in number
    );

    procedure sci_ing_grp_denullified (
        p_sci_ing_grp_id in number
    );

    procedure sci_ing_grp_denullified (
        p_master_id in number,
        p_revision  in number
    );

   -- Fuzzy searching
    procedure get_top_suggestion_fuzzy (
        p_comparison_term   in varchar2,
        p_search_term       in varchar2,
        p_delimiter         in varchar2,
        p_product_type_grp  in number,
        p_coding_scope_type in number,
        p_user_org_id       in number,
        p_out_mpd_pi_id     out number,
        p_out_halo_code     out varchar2,
        p_out_pnv           out varchar2,
        p_out_confidence    out number
    );

    procedure get_top_suggestion_sub_fuzzy (
        p_comparison_term      in varchar2,
        p_search_term          in varchar2,
        p_delimiter            in varchar2,
        p_coding_scope_type    in number,
        p_user_org_id          in number,
        p_out_mpd_substance_id out number,
        p_out_halo_code        out varchar2,
        p_out_sub_pref_name    out varchar2,
        p_out_confidence       out number
    );

   -- For ad-hoc fixes only:
    procedure do_special;

    procedure do_special_background;

end mpd_pi_sp;
/

