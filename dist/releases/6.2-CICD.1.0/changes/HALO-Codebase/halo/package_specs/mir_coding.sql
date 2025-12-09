-- liquibase formatted sql
-- changeset HALO:1764324899802 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\mir_coding.sql
-- sqlcl_snapshot src/database/halo/package_specs/mir_coding.sql:null:9751b2cf2d32f8c282f1d37a935be70e9ff02ec2:create

create or replace package halo.mir_coding is
/******************************************************************************
   NAME:       MIR_CODING
   PURPOSE:    Code incoming MIR Devices
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.5        2024/04/09  lomaxd     15. Eliminated INPUT_KEY.
   2.4        2023/11/13  lomaxd     14. Added missing configuration options.
   2.3        2023/09/26  lomaxd     13. ProHalo version - refactored.
   2.2        2023/08/11  lomaxd     12. Added UNCODE procedures.  Added RECODE_DEVICE_MAPS.
   2.1        2023/08/09  lomaxd     11. Moved SET_DEFAULT_CONFIG, GET_CODING_PREFERENCE, SET_CODING_PREFERENCE,
                                         and all Config switch constants to MIR_CODING_BULK, where they are managed centrally.
   2.0        2023/08/06  lomaxd     10. New set of stages of coding switches.
   1.71       2023/07/27  lomaxd     9. Added Constant to disable GET_TOP_SUGGESTION call.
   1.7        2023/07/17  lomaxd     8. Added GENERATE_INPUT_KEY + GENERATE_ALL_TERMS functions.
   1.6        2023/06/02  lomaxd     7. Added CLEAN_TERM + CLEAN_STRIP_TERM.
   1.5        2023/02/22  lomaxd     6. HLP-3482: Sort GMDN CT Codes, putting those in the MHRA Collection at the top
   1.4        2023/01/19  lomaxd     5. HLP-3271: Added reset coding procedures.
   1.3        2022/10/10  lomaxd     4. Moved bulk logic to separate package MIR_CODING_BULK.
   1.2        2022/07/28  lomaxd     3. Moved MIGRATE_BHSE to MIR_MIGRATION package.
   1.1        2022/07/04  lomaxd     2. Added MIGRATE_BHSE for MHRA.
   1.0        2022/01/21  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'GUI';
    k_package_name constant varchar2(50 char) := 'MIR_CODING';
                                    
   -- MIR Origins                   
    k_origin_device_info constant varchar2(50 char) := 'MIR_DEVICE_INFO';
                                    
   -- Substance Name types          
    k_snt_preferred constant number := 1;
    k_snt_alias constant number := 2;
    k_snt_translation constant number := 3;
    k_snt_misspelling constant number := 4;
                                    
   -- Other                         
    k_intensive_mon_flag_true constant number := 1;
    k_auth_proc_cap constant number := 1;
   
   -- Preferences
    k_lock_once_coded constant boolean := true;

   -- Fuzzy coding prefs
    k_fuzzy_search constant boolean := true;
    k_fuzzy_create_misspellings constant boolean := true;
    k_fuzzy_min_confidence constant number := 0.5;
    k_fuzzy_misspelling_confidence constant number := 0.85;

   -- Scheduled job details
    k_job_name constant varchar2(50 char) := 'JOB_MIR_CODING';
    k_job_str constant varchar2(2000 char) := 'MIR_CODING.DO_ALL;';

   -- Prev set:
   -- Config Keys
--   k_CODING_MIR_UDI_DI_TO_UDI                                   CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_UDI_DI_TO_UDI';                                   -- Stage 1.1: Coding by UDI_DI to UDI
--   k_CODING_MIR_UDI_DI_BASIC_TO_UDI                             CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_UDI_DI_BASIC_TO_UDI';                             -- Stage 1.2: Coding by UDI_DI_BASIC to UDI
--   k_CODING_MIR_UDI_PI_TO_UDI                                   CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_UDI_PI_TO_UDI';                                   -- Stage 1.3: Coding by UDI_PI to UDI
--   k_CODING_MIR_UDI_DI_UNIT_USE_TO_UDI                          CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_UDI_DI_UNIT_USE_TO_UDI';                          -- Stage 1.4: Coding by UDI_DI_UNIT_USE to UDI
--   k_CODING_MIR_CATALOG_REF_NUM_TO_LISTING_NUM                  CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_CATALOG_REF_NUM_TO_LISTING_NUM';                  -- Stage 1.5: Coding by CATALOG_REF_NUM to LISTING_NUM (to specific Device)
--   k_CODING_MIR_MFR_TRADE_MODEL_GMDN_TO_DEVID                   CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_MFR_TRADE_MODEL_GMDN_TO_DEVID';                   -- Stage 2: Coding by Manufacturer + Trademark Name + Model Number + GMDN (to specific Device)
--   k_CODING_MIR_MFR_TRADE_MODEL_TO_PI                           CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_MFR_TRADE_MODEL_TO_PI';                           -- Stage 3: Coding by Manufacturer + Trademark Name + Model Number
--   k_CODING_MIR_MFR_MODEL_GMDN_TO_DEVID                         CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_MFR_MODEL_GMDN_TO_DEVID';                         -- Stage 4: Coding by Manufacturer + Model Number + GMDN (to specific Device)
--   k_CODING_MIR_TRADE_MODEL_TO_PI                               CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_TRADE_MODEL_TO_PI';                               -- Stage 5: Coding by Trademark Name + Model Number
--   k_CODING_MIR_MFR_MODEL_TO_PI                                 CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_MFR_MODEL_TO_PI';                                 -- Stage 6: Coding by Manufacturer Name + Model Number
--   k_CODING_MIR_MODEL_TO_PI                                     CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_MODEL_TO_PI';                                     -- Stage 7: Coding by Model Number
--   k_CODING_MIR_MFR_TRADE_GMDN_TO_DEVID                         CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_MFR_TRADE_GMDN_TO_DEVID';                         -- Stage 8: Coding by Manufacturer + Trademark Name + GMDN (to specific Device)
--   k_CODING_MIR_MFR_TRADE_TO_PI                                 CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_MFR_TRADE_TO_PI';                                 -- Stage 9: Coding by Manufacturer + Trademark Name
--   k_CODING_MIR_TRADE_TO_PI                                     CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_TRADE_TO_PI';                                     -- Stage 10: Coding by Trademark Name
--   k_CODING_MIR_MFR_GMDN_TO_DEVID                               CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_MFR_GMDN_TO_DEVID';                               -- Stage 11: Coding by Manufacturer + GMDN (to specific Device)
--   k_CODING_MIR_MFR_PN_TO_PI                                    CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_MFR_PN_TO_PI';                                    -- Stage 12: Coding Manufacturer + Product Name to most specific Product Name Variation
--   k_CODING_MIR_PN_TO_PI                                        CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_PN_TO_PI';                                        -- Stage 13: Coding Product Name to most specific Product Name Variation
--   k_CODING_MIR_MFR_TRADE_MODEL_CATALOG_TO_PI                   CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_MFR_TRADE_MODEL_CATALOG_TO_PI';                   -- Stage 14: Coding Manufacturer + Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation
--   k_CODING_MIR_TRADE_MODEL_CATALOG_TO_PI                       CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_TRADE_MODEL_CATALOG_TO_PI';                       -- Stage 15: Coding Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation
--   k_CODING_MIR_MFR_TRADE_MODEL_CATALOG_TO_PI_VIA_MISSPELLING   CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_MFR_TRADE_MODEL_CATALOG_TO_PI_VIA_MISSPELLING';   -- Stage 16: Coding Manufacturer + Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation via Misspelling
--   k_CODING_MIR_TRADE_MODEL_CATALOG_TO_PI_VIA_MISSPELLING       CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_TRADE_MODEL_CATALOG_TO_PI_VIA_MISSPELLING';   
--   k_CODING_MIR_COPY_DEVICE_DETAILS_TO_CASE                     CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_COPY_DEVICE_DETAILS_TO_CASE';   
--   k_CODING_MIR_COPY_MFR_DETAILS_TO_CASE                        CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_COPY_MFR_DETAILS_TO_CASE';   

   -- Config Keys

   -- Options
    k_coding_mir_fuzzy_enabled constant varchar2(500 char) := 'CODING_MIR_FUZZY_ENABLED';
    k_coding_mir_copy_device_details_to_case constant varchar2(500 char) := 'CODING_MIR_COPY_DEVICE_DETAILS_TO_CASE';
    k_coding_mir_copy_mfr_details_to_case constant varchar2(500 char) := 'CODING_MIR_COPY_MFR_DETAILS_TO_CASE';

   -- Identifiers to Specific Device 1:1 in the PI
    k_coding_mir_devid_to_halo_code_direct constant varchar2(500 char) := 'CODING_MIR_DEVID_TO_HALO_CODE_DIRECT';
    k_coding_mir_nomenclature_value_to_devid_direct constant varchar2(500 char) := 'CODING_MIR_NOMENCLATURE_VALUE_TO_DEVID_DIRECT';
    k_coding_mir_udi_di_to_udi_direct constant varchar2(500 char) := 'CODING_MIR_UDI_DI_TO_UDI_DIRECT';
    k_coding_mir_udi_di_basic_to_udi_direct constant varchar2(500 char) := 'CODING_MIR_UDI_DI_BASIC_TO_UDI_DIRECT';
    k_coding_mir_udi_pi_to_udi_direct constant varchar2(500 char) := 'CODING_MIR_UDI_PI_TO_UDI_DIRECT';
    k_coding_mir_udi_di_unit_use_to_udi_direct constant varchar2(500 char) := 'CODING_MIR_UDI_DI_UNIT_USE_TO_UDI_DIRECT';
    k_coding_mir_catalog_num_to_catalog_num_direct constant varchar2(500 char) := 'CODING_MIR_CATALOG_NUM_TO_CATALOG_NUM_DIRECT';
    k_coding_mir_model_num_to_model_num_direct constant varchar2(500 char) := 'CODING_MIR_MODEL_NUM_TO_MODEL_NUM_DIRECT';
    k_coding_mir_trademark_to_trademark_direct constant varchar2(500 char) := 'CODING_MIR_TRADEMARK_TO_TRADEMARK_DIRECT';
    k_coding_mir_prd_name_to_prd_name_direct constant varchar2(500 char) := 'CODING_MIR_PRD_NAME_TO_PRD_NAME_DIRECT';

   -- Terms to Specific Device 1:1 in the PI
    v_coding_mir_all_terms_gmdn_to_pi constant varchar2(500 char) := 'CODING_MIR_ALL_TERMS_GMDN_TO_PI';
    k_coding_mir_mfr_trade_model_catalog_prd_name_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_MFR_TRADE_MODEL_CATALOG_PRD_NAME_GMDN_TO_DEVID'
    ;
    k_coding_mir_mfr_trade_model_catalog_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_MFR_TRADE_MODEL_CATALOG_GMDN_TO_DEVID'
    ;
    k_coding_mir_mfr_trade_catalog_prd_name_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_MFR_TRADE_CATALOG_PRD_NAME_GMDN_TO_DEVID'
    ;
    k_coding_mir_mfr_trade_model_prd_name_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_MFR_TRADE_MODEL_PRD_NAME_GMDN_TO_DEVID'
    ;
    k_coding_mir_mfr_trade_catalog_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_MFR_TRADE_CATALOG_GMDN_TO_DEVID';
    k_coding_mir_mfr_trade_model_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_MFR_TRADE_MODEL_GMDN_TO_DEVID';
    k_coding_mir_mfr_trade_prd_name_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_MFR_TRADE_PRD_NAME_GMDN_TO_DEVID';
    k_coding_mir_mfr_model_catalog_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_MFR_MODEL_CATALOG_GMDN_TO_DEVID';
    k_coding_mir_mfr_model_prd_name_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_MFR_MODEL_PRD_NAME_GMDN_TO_DEVID';
    k_coding_mir_mfr_catalog_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_MFR_CATALOG_GMDN_TO_DEVID';
    k_coding_mir_mfr_model_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_MFR_MODEL_GMDN_TO_DEVID';
    k_coding_mir_mfr_trade_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_MFR_TRADE_GMDN_TO_DEVID';
    k_coding_mir_mfr_prd_name_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_MFR_PRD_NAME_GMDN_TO_DEVID';
    k_coding_mir_trade_model_catalog_prd_name_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_TRADE_MODEL_CATALOG_PRD_NAME_GMDN_TO_DEVID'
    ;
    k_coding_mir_trade_model_catalog_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_TRADE_MODEL_CATALOG_GMDN_TO_DEVID';
    k_coding_mir_trade_model_prd_name_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_TRADE_MODEL_PRD_NAME_GMDN_TO_DEVID';
    k_coding_mir_trade_catalog_num_prd_name_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_TRADE_CATALOG_NUM_PRD_NAME_GMDN_TO_DEVID'
    ;
    k_coding_mir_trade_model_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_TRADE_MODEL_GMDN_TO_DEVID';
    k_coding_mir_trade_catalog_num_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_TRADE_CATALOG_NUM_GMDN_TO_DEVID';
    k_coding_mir_trade_prd_name_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_TRADE_PRD_NAME_GMDN_TO_DEVID';
    k_coding_mir_model_prd_name_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_MODEL_PRD_NAME_GMDN_TO_DEVID';
    k_coding_mir_model_catalog_num_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_MODEL_CATALOG_NUM_GMDN_TO_DEVID';
    k_coding_mir_catalog_num_prd_name_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_CATALOG_NUM_PRD_NAME_GMDN_TO_DEVID';
    k_coding_mir_catalog_num_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_CATALOG_NUM_GMDN_TO_DEVID';
    k_coding_mir_model_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_MODEL_GMDN_TO_DEVID';
    k_coding_mir_trade_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_TRADE_GMDN_TO_DEVID';
    k_coding_mir_prd_name_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_PRD_NAME_GMDN_TO_DEVID';
    k_coding_mir_mfr_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_MFR_GMDN_TO_DEVID';
    k_coding_mir_gmdn_to_devid constant varchar2(500 char) := 'CODING_MIR_GMDN_TO_DEVID';

   -- Identifiers to PNVs
    k_coding_mir_devid_to_halo_code constant varchar2(500 char) := 'CODING_MIR_DEVID_TO_HALO_CODE';
    k_coding_mir_nomenclature_value_to_devid constant varchar2(500 char) := 'CODING_MIR_NOMENCLATURE_VALUE_TO_DEVID';
    k_coding_mir_udi_di_to_udi constant varchar2(500 char) := 'CODING_MIR_UDI_DI_TO_UDI';
    k_coding_mir_udi_di_basic_to_udi constant varchar2(500 char) := 'CODING_MIR_UDI_DI_BASIC_TO_UDI';
    k_coding_mir_udi_pi_to_udi constant varchar2(500 char) := 'CODING_MIR_UDI_PI_TO_UDI';
    k_coding_mir_udi_di_unit_use_to_udi constant varchar2(500 char) := 'CODING_MIR_UDI_DI_UNIT_USE_TO_UDI';
   --k_CODING_MIR_CATALOG_REF_NUM_TO_CATALOG_NUM                   CONSTANT VARCHAR2(500 CHAR) := 'CODING_MIR_CATALOG_REF_NUM_TO_CATALOG_NUM';

   -- Terms without GMDN (to PNVs)
    k_coding_mir_all_terms_to_pi constant varchar2(500 char) := 'CODING_MIR_ALL_TERMS_TO_PI';
    k_coding_mir_mfr_trade_model_catalog_prd_name_to_pi constant varchar2(500 char) := 'CODING_MIR_MFR_TRADE_MODEL_CATALOG_PRD_NAME_TO_PI'
    ;
    k_coding_mir_mfr_trade_model_catalog_to_pi constant varchar2(500 char) := 'CODING_MIR_MFR_TRADE_MODEL_CATALOG_TO_PI';
    k_coding_mir_mfr_trade_catalog_prd_name_to_pi constant varchar2(500 char) := 'CODING_MIR_MFR_TRADE_CATALOG_PRD_NAME_TO_PI';
    k_coding_mir_mfr_trade_model_prd_name_to_pi constant varchar2(500 char) := 'CODING_MIR_MFR_TRADE_MODEL_PRD_NAME_TO_PI';
    k_coding_mir_mfr_trade_catalog_num_to_pi constant varchar2(500 char) := 'CODING_MIR_MFR_TRADE_CATALOG_NUM_TO_PI';
    k_coding_mir_mfr_trade_model_to_pi constant varchar2(500 char) := 'CODING_MIR_MFR_TRADE_MODEL_TO_PI';
    k_coding_mir_mfr_trade_prd_name_to_pi constant varchar2(500 char) := 'CODING_MIR_MFR_TRADE_PRD_NAME_TO_PI';
    k_coding_mir_mfr_model_catalog_num_to_pi constant varchar2(500 char) := 'CODING_MIR_MFR_MODEL_CATALOG_NUM_TO_PI';
    k_coding_mir_mfr_model_prd_name_to_pi constant varchar2(500 char) := 'CODING_MIR_MFR_MODEL_PRD_NAME_TO_PI';
    k_coding_mir_mfr_catalog_num_to_pi constant varchar2(500 char) := 'CODING_MIR_MFR_CATALOG_NUM_TO_PI';
    k_coding_mir_mfr_model_to_pi constant varchar2(500 char) := 'CODING_MIR_MFR_MODEL_TO_PI';
    k_coding_mir_mfr_trade_to_pi constant varchar2(500 char) := 'CODING_MIR_MFR_TRADE_TO_PI';
    k_coding_mir_mfr_prd_name_to_pi constant varchar2(500 char) := 'CODING_MIR_MFR_PRD_NAME_TO_PI';
    k_coding_mir_trade_model_catalog_num_prd_name_to_pi constant varchar2(500 char) := 'CODING_MIR_TRADE_MODEL_CATALOG_NUM_PRD_NAME_TO_PI'
    ;
    k_coding_mir_trade_model_catalog_num_to_pi constant varchar2(500 char) := 'CODING_MIR_TRADE_MODEL_CATALOG_NUM_TO_PI';
    k_coding_mir_trade_model_prd_name_to_pi constant varchar2(500 char) := 'CODING_MIR_TRADE_MODEL_PRD_NAME_TO_PI';
    k_coding_mir_trade_model_to_pi constant varchar2(500 char) := 'CODING_MIR_TRADE_MODEL_TO_PI';
    k_coding_mir_trade_catalog_num_prd_name_to_pi constant varchar2(500 char) := 'CODING_MIR_TRADE_CATALOG_NUM_PRD_NAME_TO_PI';
    k_coding_mir_trade_catalog_num_to_pi constant varchar2(500 char) := 'CODING_MIR_TRADE_CATALOG_NUM_TO_PI';
    k_coding_mir_trade_prd_name_to_pi constant varchar2(500 char) := 'CODING_MIR_TRADE_PRD_NAME_TO_PI';
    k_coding_mir_model_catalog_num_to_pi constant varchar2(500 char) := 'CODING_MIR_MODEL_CATALOG_NUM_TO_PI';
    k_coding_mir_catalog_num_prd_name_to_pi constant varchar2(500 char) := 'CODING_MIR_CATALOG_NUM_PRD_NAME_TO_PI';
    k_coding_mir_model_prd_name_to_pi constant varchar2(500 char) := 'CODING_MIR_MODEL_PRD_NAME_TO_PI';
    k_coding_mir_catalog_num_to_pi constant varchar2(500 char) := 'CODING_MIR_CATALOG_NUM_TO_PI';
    k_coding_mir_model_to_pi constant varchar2(500 char) := 'CODING_MIR_MODEL_TO_PI';
    k_coding_mir_trade_to_pi constant varchar2(500 char) := 'CODING_MIR_TRADE_TO_PI';
    k_coding_mir_prd_name_to_pi constant varchar2(500 char) := 'CODING_MIR_PRD_NAME_TO_PI';
    k_coding_mir_mfr_to_pi constant varchar2(500 char) := 'CODING_MIR_MFR_TO_PI';

   -- Via Misspellings
    k_coding_mir_all_terms_via_misspelling constant varchar2(500 char) := 'CODING_MIR_ALL_TERMS_VIA_MISSPELLING';
    k_coding_mir_mfr_trade_model_catalog_to_pi_via_misspelling constant varchar2(500 char) := 'CODING_MIR_MFR_TRADE_MODEL_CATALOG_TO_PI_VIA_MISSPELLING'
    ;
    k_coding_mir_trade_model_catalog_to_pi_via_misspelling constant varchar2(500 char) := 'CODING_MIR_TRADE_MODEL_CATALOG_TO_PI_VIA_MISSPELLING'
    ;

   -- UI settings
    k_coding_ui_p242_show_gmdn_labelled_mode_checkbox constant varchar2(500 char) := 'P242_SHOW_GMDN_LABELLED_MODE_CHECKBOX';
    k_coding_ui_p242_use_gmdn_labelled_mode_default constant varchar2(500 char) := 'P242_USE_GMDN_LABELLED_MODE_DEFAULT';

   -- Helpers
    function get_coding_preference (
        p_key in varchar2
    ) return boolean;

    procedure set_coding_preference (
        p_key   in varchar2,
        p_value in varchar2
    );

    procedure set_defaults;

    procedure set_defaults_dkma;

    procedure set_defaults_mhra;

    function clean_term (
        p_term in varchar2
    ) return varchar2;

    function clean_strip_term (
        p_term in varchar2
    ) return varchar2;

   -- SHARED WITH BULK
    function generate_all_terms (
        p_mfr_org_name_cleaned      in varchar2,
        p_trademark_name            in varchar2,
        p_product_name              in varchar2,
        p_model_num                 in varchar2,
        p_description               in varchar2,
        p_catalog_ref_num           in varchar2,
        p_devid                     in varchar2,
        p_udi_di                    in varchar2,
        p_udi_pi                    in varchar2,
        p_udi_di_basic              in varchar2,
        p_udi_di_unit_use           in varchar2,
        p_nomenclature_system       in varchar2,
        p_nomenclature_system_other in varchar2,
        p_nomenclature_code         in varchar2,
        p_dev_class                 in varchar2
    ) return varchar2;

   -- SHARED WITH BULK
    function get_top_suggestion_device (
        p_term      in varchar2,
        p_delimiter in varchar2
    ) return varchar2;

   -- SINGLE
    function clean_target_org (
        p_org_name in varchar2
    ) return varchar2;

    function generate_dev_map (
        p_devid                     in varchar2,
        p_udi_di                    in varchar2,
        p_udi_pi                    in varchar2,
        p_udi_di_basic              in varchar2,
        p_udi_di_unit_use           in varchar2,
        p_nomenclature_system       in varchar2,
        p_nomenclature_system_other in varchar2,
        p_nomenclature_code         in varchar2,
        p_product_name              in varchar2,
        p_trademark_name            in varchar2,
        p_description               in varchar2,
        p_model_num                 in varchar2,
        p_catalog_ref_num           in varchar2,
        p_dev_class                 in varchar2,
        p_mfr_org_name              in varchar2,
        p_mig_coded_level           in varchar2,
        p_origin                    in varchar2,
        p_first_reported            in date
    ) return number;

    procedure code_map_reported_device (
        p_map_reported_device_id in number
    );

    procedure code_mir (
        p_mir_incident_id in number
    );

    procedure code_mir (
        p_master_id in number,
        p_revision  in number
    );

    procedure reset_mir_coding (
        p_master_id in number,
        p_revision  in number
    );

    function fast_code_by_misspelling (
        p_misspelling  in varchar2,
        p_recode_coded in boolean
    ) return number;

    procedure sort_gmdn_cts (
        p_mir_device_info_id in number
    );

   -- For Events
    procedure uncode_pi (
        p_mpd_pi_id in number
    );

    procedure recode_device_maps (
        p_do_term    in varchar2,
        p_do_pending in number,
        p_do_uncoded in number,
        p_do_coded   in number
    );

    procedure recode_device_maps (
        p_do_term    in varchar2,
        p_do_pending in boolean,
        p_do_uncoded in boolean,
        p_do_coded   in boolean
    );

    procedure code_by_reported_device_term (
        p_term in varchar2
    );

end mir_coding;
/

