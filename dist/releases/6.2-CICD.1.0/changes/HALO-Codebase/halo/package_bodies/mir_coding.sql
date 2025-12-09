-- liquibase formatted sql
-- changeset HALO:1764246274045 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\mir_coding.sql
-- sqlcl_snapshot src/database/halo/package_bodies/mir_coding.sql:null:c4b6e36ce4dc866d5ce26507eb6cff5ee896b1d5:create

create or replace package body halo.mir_coding is
/******************************************************************************
   NAME:       MIR_CODING
   PURPOSE:    Code incoming MIR Devices
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   3.64       2025/10/14  lomaxd     34. HLP-15436: Fix use of LEAST/GREATEST to handle NULLs.
   3.63       2025/10/14  lomaxd     33. Tidied up exception handler for HLP-12859.
   3.62       2025/03/24  Amit Kr.   32. HLP-12859: Added NOT NULL and number should be greater than zero condition into CODE_MIR procedure – (Wrapper with Master_ID + Revision).
   3.61       2024/11/25  lomaxd     31. Renamed NVL3 to NVL3_PS in HALO_DB_UTIL - needed to rename here.
   3.6        2024/04/09  lomaxd     30. Eliminated INPUT_KEY.
   3.5        2023/11/13  lomaxd     29. Consolidated and alphabetically sorted the configuration options.
   3.4        2023/09/26  lomaxd     28. ProHalo version - refactored.
   3.3        2023/08/11  lomaxd     27. Added UNCODE procedures.  Added RECODE_DEVICE_MAPS procedure.
   3.2        2023/08/09  lomaxd     26. Moved SET_DEFAULT_CONFIG, GET_CODING_PREFERENCE, SET_CODING_PREFERENCE,
                                         and all Config switch constants to MIR_CODING_BULK, where they are managed centrally.
   3.1        2023/08/06  lomaxd     25. All new coding stages/combinations.  Major overhaul.
   3.03       2023/08/01  lomaxd     24. Use new Top Suggestion procedure provided by MPD_PI_SP.
   3.02       2023/07/27  lomaxd     23. Added switch to turn off Top Suggestion.
   3.01       2023/07/25  lomaxd     22. Bugfix: Added missing predicate for Map coding on Stage 1.4.
   3.0        2023/07/17  lomaxd     21. Generate All Terms, Input Key and Top Suggestion in GENERATE_DEV_MAP.  Added Stage #18 = All Terms --> Misspelling --> PI.
                                         Added GENERATE_INPUT_KEY + GENERATE_ALL_TERMS functions.
   2.9        2023/07/16  lomaxd     20. Replaced all MERGE statements in CODE_MAP_REPORTED_DEVICE with simple SELECTs to mirror ICSR, in order to work with TBR view.
   2.8        2023/06/02  lomaxd     19. Added missing NULLIFIED_DATE IS NULL filters.  Added missing GET_TOP_SUGGESTION_DEVICE.
   2.71       2023/05/31  lomaxd     18. Tidied fields, added missing overrides.
   2.7        2023/02/22  lomaxd     17. HLP-3482: Sort GMDN CT Codes, putting those in the MHRA Collection at the top
   2.6        2023/02/22  lomaxd     16. HLP-3272: Added copying coded device Manufacturer details back to case.
   2.5        2023/02/16  lomaxd     15. Exclude Devices flagged as Suppress Coding during the 'lower coding' step.
   2.41       2023/01/27  lomaxd     14. Added Copy-to-Case of Device Description from GPM.MASTER_DESCRIPTION for Device record.
   2.4        2023/01/19  lomaxd     13. HLP-3271: Added reset coding procedures.
   2.3        2022/12/21  lomaxd     12. HLP-3231: Fixed specific Device lookup in GPM - was not looking for CURRENT_REVISION=1.
   2.2        2022/12/06  lomaxd     11. Added missing coding by DEVID.
   2.1        2022/12/06  lomaxd     10. Fixed performance issue with COPY_TO_CASE_DEVICE_INFO.
   2.01       2022/12/04  lomaxd     9. Fixed char to number conversion error on GMDN Codes
   2.0        2022/10/10  lomaxd     8. Moved bulk logic to separate package MIR_CODING_BULK.
   1.9        2022/10/06  lomaxd     7. Rewritten according to new requirements from MHRA, incorporating Manufacturer.
   1.8        2022/08/25  lomaxd     6. Fixed coding levels, CODE_MIR vs. CODE_MIR_DEVICE_INFO.  Master_ID + Revision are secondary.  Split out GMDN CT Coding.
   1.7        2022/08/16  lomaxd     5. Fixed bug with missing REPORTED_DEVID, PRODUCT_NAME fields in map generation 
   1.6        2022/08/11  lomaxd     4. Removed MASTER_ID + REVISION from MIR_DEVICE_INFO_GMDN_CTS
   1.5        2022/07/28  lomaxd     3. Moved MIGRATE_BHSE to MIR_MIGRATION package.
   1.4        2022/07/04  lomaxd     5. Added MIGRATE_BHSE for MHRA.
   1.3        2022/06/09  lomaxd     4. Trim NOMENCLATURE_SYSTEM + NOMENCLATURE_SYSTEM_OTHER to 60 CHARs to avoid exception
   1.2        2022/05/13  lomaxd     3. Added GMDN_CT derivation from GMDN code in MIR_DEVICE_INFO.NOMENCLATURE_CODE
   1.1        2022/02/29  lomaxd     2. Added coding of Devices via PI misspellings
   1.0        2022/01/21  lomaxd     1. Created this package
******************************************************************************/

   -- *************************************************** UTILITY CODE ***************************************************

    procedure write_log (
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is
    begin
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                 p_text);
    end write_log;

    procedure log_error (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_error, p_logtext);
    end log_error;

    procedure log_warn (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
    end log_warn;

    procedure log_info (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
    end log_info;

    procedure log_debug (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_debug, p_logtext);
    end log_debug;

   -- *************************************************** HELPER CODE ***************************************************

    procedure add_tag (
        p_master_id in number,
        p_tag_name  in varchar2
    ) is
    begin
        gom_add_keywords(
            p_master_id => p_master_id,
            p_keyword   => p_tag_name,
            p_context   => 'TAG',
            p_update    => 1
        );
    end add_tag;

    procedure remove_tag (
        p_master_id in number,
        p_tag_name  in varchar2
    ) is
    begin
        gom_remove_keywords(
            p_master_id => p_master_id,
            p_keyword   => p_tag_name,
            p_context   => 'TAG'
        );
    end remove_tag;

   -- Real one
    function get_coding_preference (
        p_key in varchar2
    ) return boolean is
        v_value  varchar2(2000 char);
        v_result boolean := true;
    begin
      -- Get Config parameter
        v_value := upper(trim(global_config.get_value(
            p_parameter => 'Coding',
            p_key       => p_key
        )));

      -- String --> Boolean
      -- (defaulting to TRUE)
        if v_value = 'FALSE' then
            v_result := false;
        end if;
        return v_result;
    exception
        when others then
            return v_result;
    end get_coding_preference;

   -- Real one
   -- Used below to initialize default settings with Description etc.
    procedure set_coding_preference (
        p_key         in varchar2,
        p_value       in varchar2,
        p_description in varchar2,
        p_visible     in number
    ) is
    begin
        global_config.set_value(
            p_parameter   => 'Coding',
            p_key         => p_key,
            p_value       => p_value,
            p_description => p_description,
            p_visible     => nvl(p_visible, 1)
        );
    end set_coding_preference;

   -- Real one
   -- Used to override the default preference for a particular client.
    procedure set_coding_preference (
        p_key   in varchar2,
        p_value in varchar2
    ) is
    begin
        global_config.set_value(
            p_parameter => 'Coding',
            p_key       => p_key,
            p_value     => p_value
        );
    end set_coding_preference;

    procedure set_defaults is
    begin
      -- ICSR Coding settings (all)
        log_debug('SET_DEFAULTS', 'Setting global default [MIR Coding] initial configuration...');

      -- UI Settings: MIR Pages
        set_coding_preference(
            p_key         => k_coding_ui_p242_show_gmdn_labelled_mode_checkbox,
            p_value       => 'TRUE',
            p_description => 'Should the GMDN CT Labelled Mode checkbox be shown on P242?  (TRUE/FALSE)',
            p_visible     => 1
        );   -- P242: Show the GMDN CT mode checkbox?  TRUE=Show, FALSE=Hide
        set_coding_preference(
            p_key         => k_coding_ui_p242_use_gmdn_labelled_mode_default,
            p_value       => 'FALSE',
            p_description => 'Should the GMDN CT selector use Labelled Mode by default on P242?  (TRUE/FALSE)',
            p_visible     => 1
        );   -- P242: Use GMDN CT Labelled mode?  TRUE=Labelled, FALSE=Std. Dictionary

      -- MIR Coding Options
      -- Keep list sorted alphabetically
        set_coding_preference(
            p_key         => k_coding_mir_copy_device_details_to_case,
            p_value       => 'FALSE',
            p_description => 'Should Device Incident coding copy the coded Device info Trademark/Name etc. details back to the case Device Info?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );   -- Should we copy the coded Device info Trademark/Name etc. details back to the case Device Info?
        set_coding_preference(
            p_key         => k_coding_mir_copy_mfr_details_to_case,
            p_value       => 'FALSE',
            p_description => 'Should Device Incident coding copy the coded Device Manufacturer details back to the case Reporter Details?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );   -- Should we copy the coded Device Manufacturer details back to the case Reporter Details?
        set_coding_preference(
            p_key         => k_coding_mir_fuzzy_enabled,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding try any Fuzzy matching (master switch) of reported Device details to Products on the PI?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );     

      -- To specific, unique, Device Products

      -- Identifiers to Specific Device 1:1 in the PI
      -- Keep list sorted alphabetically
        set_coding_preference(
            p_key         => k_coding_mir_catalog_num_to_catalog_num_direct,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Catalog Ref. Num [or Catalog Ref. Num Override] directly to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_devid_to_halo_code_direct,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported DevID [Override] directly to a unique Device Product, by HALO_CODE?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_model_num_to_model_num_direct,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Model Number [or Model Number Override] directly to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_nomenclature_value_to_devid_direct,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Device Nomenclature System [Other] + Value directly to a unique Device Product, by DevID?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_prd_name_to_prd_name_direct,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Product Name [or Product Name Override] directly to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_trademark_to_trademark_direct,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Trademark Name [or Trademark Name Override] directly to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_udi_di_basic_to_udi_direct,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported UDI_DI_BASIC directly to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_udi_di_to_udi_direct,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported UDI [or UDI_OVERRIDE] directly to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_udi_di_unit_use_to_udi_direct,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported UDI_DI_UNIT_USE directly to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_udi_pi_to_udi_direct,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported UDI_PI directly to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

      -- Terms with GMDN to Specific Device 1:1 in the PI                                                                           
      -- Keep list sorted alphabetically
        set_coding_preference(
            p_key         => k_coding_mir_catalog_num_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Catalog Ref. Num + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_catalog_num_prd_name_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Catalog Ref. Num + Product Name + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported GMDN Code to a unique Device Product?  (TRUE/FALSE)',
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_catalog_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Catalog Ref. Num + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + GMDN to a specific Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_model_catalog_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Model Number + Catalog Ref. Num + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_model_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Model Number + GMDN to a specific Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_model_prd_name_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Model Number + Product Name + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_prd_name_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Product Name + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_trade_catalog_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Trademark Name + Catalog Ref. Num + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_trade_catalog_prd_name_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Trademark Name + Catalog Ref. Num + Product Name + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_trade_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Trademark Name + GMDN to a specific Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_trade_model_catalog_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Trademark Name + Model Number + Catalog Ref. Num + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_trade_model_catalog_prd_name_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Trademark Name + Model Number + Catalog Ref. Num + Product Name + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_trade_model_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Trademark Name + Model Number + GMDN to a specific Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_trade_model_prd_name_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Trademark Name + Model Number + Product Name + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_trade_prd_name_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Trademark Name + Product Name + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_model_catalog_num_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Model Number + Catalog Ref. Num + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_model_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Model Number + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_model_prd_name_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Model Number + Product Name + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_prd_name_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Product Name + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_trade_catalog_num_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Trademark Name + Catalog Ref. Num + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_trade_catalog_num_prd_name_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Trademark Name + Catalog Ref. Num + Product Name + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_trade_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Trademark Name + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_trade_model_catalog_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Trademark Name + Model Number + Catalog Ref. Num + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_trade_model_catalog_prd_name_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Trademark Name + Model Number + Catalog Ref. Num + Product Name + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_trade_model_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Trademark Name + Model Number + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_trade_model_prd_name_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Trademark Name + Model Number + Product Name + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_trade_prd_name_gmdn_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Trademark Name + Product Name + GMDN Code to a unique Device Product?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

      -- To Product Name Variations (sets, not unique Devices)

      -- Identifiers to PNVs
      -- Keep list sorted alphabetically
        set_coding_preference(
            p_key         => k_coding_mir_devid_to_halo_code,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported DevID [Override] to the PI, by HALO_CODE?  (TRUE/FALSE)  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_nomenclature_value_to_devid,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Device Nomenclature System [Other] + Value to the PI?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_udi_di_to_udi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported UDI_DI [or UDI_OVERRIDE] to the PI??  (TRUE/FALSE)',
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_udi_di_basic_to_udi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported UDI_DI_BASIC to the PI?  (TRUE/FALSE)',
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_udi_pi_to_udi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported UDI_PI to the PI?  (TRUE/FALSE)',
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_udi_di_unit_use_to_udi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported UDI_DI_UNIT_USE to the PI?  (TRUE/FALSE)',
            p_visible     => 1
        );

      -- Terms without GMDN to PNVs
      -- Keep list sorted alphabetically

        set_coding_preference(
            p_key         => k_coding_mir_catalog_num_prd_name_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Catalog Ref. Num + Product Name to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_catalog_num_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Catalog Ref. Num to the Product Index?  (TRUE/FALSE)',
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_catalog_num_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Catalog Ref. Num to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_model_catalog_num_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Model Number + Catalog Ref. Num to the Product Index? (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_model_prd_name_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Model Number + Product Name to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_model_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Model Number to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_prd_name_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Product Name to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer to the Product Index?  (TRUE/FALSE)',
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_trade_catalog_num_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Trademark Name + Catalog Ref. Num to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_trade_catalog_prd_name_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Trademark Name + Catalog Ref. Num + Product Name to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_trade_model_catalog_prd_name_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Trademark Name + Model Number + Catalog Ref. Num + Product Name to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_trade_model_catalog_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Trademark Name + Model Number + Catalog Ref Num to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_trade_model_prd_name_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Trademark Name + Model Number + Product Name to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_trade_model_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Trademark Name + Model Number to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_trade_prd_name_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Trademark Name + Product Name to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_trade_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Manufacturer + Trademark Name to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_model_catalog_num_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Model Number + Catalog Ref. Num to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_model_prd_name_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Model Number + Product Name to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_model_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Model Number to the Product Index?  (TRUE/FALSE)',
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_prd_name_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Product Name to the Product Index?  (TRUE/FALSE)',
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_trade_catalog_num_prd_name_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Trademark Name + Catalog Ref. Num + Product Name to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_trade_catalog_num_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Trademark Name + Catalog Ref. Num to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_trade_model_catalog_num_prd_name_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Trademark Name + Model Number + Catalog Ref. Num + Product Name to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_trade_model_catalog_num_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Trademark Name + Model Num + Catalog Ref Num to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_trade_model_prd_name_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Trademark Name + Model Number + Product Name to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_trade_model_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Trademark Name + Model Number to the Product Index?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_trade_prd_name_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Trademark Name to the Product Index?  (TRUE/FALSE)',
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_trade_to_pi,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match reported Trademark Name to the Product Index?  (TRUE/FALSE)',
            p_visible     => 1
        );

      -- Via Misspellings
      -- Keep list sorted alphabetically
        set_coding_preference(
            p_key         => k_coding_mir_all_terms_via_misspelling,
            p_value       => 'FALSE',
            p_description => 'Should Device Incident coding match all terms to the Product Index, via a Misspelling... ?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_mfr_trade_model_catalog_to_pi_via_misspelling,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match Manufacturer + Trademark Name + Model Num + Catalog Ref Num to the Product Index, via a Misspelling?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        set_coding_preference(
            p_key         => k_coding_mir_trade_model_catalog_to_pi_via_misspelling,
            p_value       => 'TRUE',
            p_description => 'Should Device Incident coding match Trademark Name + Model Num + Catalog Ref Num to the Product Index, via a Misspelling?  (TRUE/FALSE)'
            ,
            p_visible     => 1
        );

        log_info('SET_DEFAULTS', 'Setting global default [MIR Coding] initial configuration...   ...done!');
    end set_defaults;

    procedure set_defaults_dkma is
    begin
      -- Set Generic configuration
        set_defaults;

      -- MIR Coding preferred defaults for DKMA
        log_debug('SET_DEFAULTS_DKMA', 'Setting default [MIR Coding] configuration for DKMA...');
        log_info('SET_DEFAULTS_DKMA', 'Setting default [MIR Coding] configuration for DKMA...   ...done!');
    end set_defaults_dkma;

    procedure set_defaults_mhra is
    begin
      -- Set Generic configuration
        set_defaults;

      -- MIR Coding preferred defaults for MHRA
        log_debug('SET_DEFAULTS_DKMA', 'Setting default [MIR Coding] configuration for MHRA...');
        set_coding_preference(
            p_key   => k_coding_mir_fuzzy_enabled,
            p_value => 'FALSE'
        );
        set_coding_preference(
            p_key   => k_coding_mir_copy_device_details_to_case,
            p_value => 'TRUE'
        );
        set_coding_preference(
            p_key   => k_coding_mir_copy_mfr_details_to_case,
            p_value => 'TRUE'
        );

      -- UI Settings: MIR Pages
        set_coding_preference(
            p_key   => k_coding_ui_p242_show_gmdn_labelled_mode_checkbox,
            p_value => 'FALSE'
        );   -- P242: Show the GMDN CT mode checkbox?  TRUE=Show, FALSE=Hide
        set_coding_preference(
            p_key   => k_coding_ui_p242_use_gmdn_labelled_mode_default,
            p_value => 'TRUE'
        );   -- P242: Use GMDN CT Labelled mode?  TRUE=Labelled, FALSE=Std. Dictionary

        log_info('SET_DEFAULTS_DKMA', 'Setting default [MIR Coding] configuration for MHRA...   ...done!');
    end set_defaults_mhra;

    function clean_target_org (
        p_org_name in varchar2
    ) return varchar2 is
        v_result        varchar2(2000 char);
        v_regexp_search varchar2(2000 char);
    begin

      -- Trim ORGENTITIES_NAME
        v_result := upper(trim(regexp_replace(p_org_name, '\s+', ' ')));

      -- Static cleaning
        v_result := replace(v_result, '.', '');
        v_result := replace(v_result, ',', '');

      -- Remove suffixes in ORGENTITIES_NAME_CLEANED
        for c_tokens in (
            select
                lk_org_name_suffix_token
            from
                vw_lk_org_name_suffix
            order by
                length(lk_org_name_suffix_token) desc
        ) loop
            v_regexp_search := trim(c_tokens.lk_org_name_suffix_token);
            v_regexp_search := halo_db_util.escape_regex_chars(p_expression => v_regexp_search);
            v_regexp_search := '(\W|^)('
                               || v_regexp_search
                               || ')(\W|$)';
            v_result := trim(regexp_replace(v_result, v_regexp_search, ''));
        end loop;

        return v_result;
    end clean_target_org;

    function map_rep_device_coded (
        p_map_reported_device_id in number
    ) return boolean is
        v_count  number := 0;
        v_result boolean := false;
    begin
        select
            count(1)
        into v_count
        from
            map_reported_device m
        where
                map_reported_device_id = p_map_reported_device_id
            and mpd_pi_id is not null;

        if v_count > 0 then
            v_result := true;
        end if;
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('MAP_REP_DEVICE_CODED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end map_rep_device_coded;

    function get_target_pi_from_map (
        p_map_reported_device_id in number
    ) return number is
        v_result number;
    begin
        log_debug('GET_TARGET_PI_FROM_MAP', 'BEGIN p_Map_Reported_Device_ID=' || p_map_reported_device_id);
   
      -- Get PI ID
        select
            m.mpd_pi_id
        into v_result
        from
            map_reported_device m
        where
            m.map_reported_device_id = p_map_reported_device_id;

        return v_result;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_TARGET_PI_FROM_MAP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end get_target_pi_from_map;

    function clean_term (
        p_term in varchar2
    ) return varchar2 is
        v_term varchar2(4000 char) := upper(p_term);
    begin
      -- Strip code portion
        v_term := trim(regexp_replace(v_term, '\s+\(SPECIFIC\s+.*\)$', ''));

      -- Clean multiple spaces
        v_term := trim(regexp_replace(v_term, '\s+', ' '));
        return v_term;
    end clean_term;

    function clean_strip_term (
        p_term in varchar2
    ) return varchar2 is
    begin
        return clean_term(regexp_replace(p_term, '[^0-9a-zA-Z\(\)]+', ' '));
    end clean_strip_term;

   -- *************************************************** COMMON HELPERS for Single and bulk ***************************************************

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
    ) return varchar2 is
        v_result varchar2(4000 char);
        v_tmp    clob;
    begin
      -- Some records become too long.  See:
      --   SELECT
      --      NVL(LENGTH(MFR_ORG_NAME_CLEANED), 0) + NVL(LENGTH(TRADEMARK_NAME), 0) + NVL(LENGTH(PRODUCT_NAME), 0) + NVL(LENGTH(MODEL_NUM), 0) + NVL(LENGTH(DESCRIPTION), 0) +
      --      NVL(LENGTH(CATALOG_REF_NUM), 0) + NVL(LENGTH(DEVID), 0) + NVL(LENGTH(UDI_DI), 0) + NVL(LENGTH(UDI_PI), 0) + NVL(LENGTH(UDI_DI_BASIC), 0) + NVL(LENGTH(UDI_DI_UNIT_USE), 0) +
      --      NVL(LENGTH(NOMENCLATURE_SYSTEM), 0) + NVL(LENGTH(NOMENCLATURE_SYSTEM_OTHER), 0) + NVL(LENGTH(NOMENCLATURE_CODE), 0) + NVL(LENGTH(DEV_CLASS), 0) AS ALL_TERMS_LENGTH,
      --      TGT.*
      --   FROM HALO.MAP_REPORTED_DEVICE TGT
      --   ORDER BY 1 DESC NULLS LAST;

        begin
            v_result := upper(trim(regexp_replace(p_mfr_org_name_cleaned
                                                  || ' '
                                                  || p_trademark_name
                                                  || ' '
                                                  || p_product_name
                                                  || ' '
                                                  || p_model_num
                                                  || ' '
                                                  || p_description
                                                  || ' '
                                                  || p_catalog_ref_num
                                                  || ' '
                                                  || p_devid
                                                  || ' '
                                                  || p_udi_di
                                                  || ' '
                                                  || p_udi_pi
                                                  || ' '
                                                  || p_udi_di_basic
                                                  || ' '
                                                  || p_udi_di_unit_use
                                                  || ' '
                                                  || p_nomenclature_system
                                                  || ' '
                                                  || p_nomenclature_system_other
                                                  || ' '
                                                  || p_nomenclature_code
                                                  || ' '
                                                  || p_dev_class, '\s+', ' ')));
        exception
            when others then
            --LOG_WARN ('GENERATE_ALL_TERMS', 'Error (SQLCODE=' || to_char(SQLCODE) || ') trying to concatenate ALL_TERMS: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            --ORA-01489: result of string concatenation is too long
                if sqlcode = -6502 then
                    dbms_lob.createtemporary(
                        lob_loc => v_tmp,
                        cache   => true,
                        dur     => dbms_lob.call
                    );

                    halo_db_util.clob_append_varchar2(
                        p_clob   => v_tmp,
                        p_suffix => halo_db_util.nvl3_ps(
                            p_expression         => upper(trim(regexp_replace(p_mfr_org_name_cleaned, '\s+', ' '))),
                            p_prefix_if_not_null => null,
                            p_suffix_if_not_null => null
                        )
                    );

                    halo_db_util.clob_append_varchar2(
                        p_clob   => v_tmp,
                        p_suffix => halo_db_util.nvl3_ps(
                            p_expression         => upper(trim(regexp_replace(p_trademark_name, '\s+', ' '))),
                            p_prefix_if_not_null => ' ',
                            p_suffix_if_not_null => null
                        )
                    );

                    halo_db_util.clob_append_varchar2(
                        p_clob   => v_tmp,
                        p_suffix => halo_db_util.nvl3_ps(
                            p_expression         => upper(trim(regexp_replace(p_product_name, '\s+', ' '))),
                            p_prefix_if_not_null => ' ',
                            p_suffix_if_not_null => null
                        )
                    );

                    halo_db_util.clob_append_varchar2(
                        p_clob   => v_tmp,
                        p_suffix => halo_db_util.nvl3_ps(
                            p_expression         => upper(trim(regexp_replace(p_model_num, '\s+', ' '))),
                            p_prefix_if_not_null => ' ',
                            p_suffix_if_not_null => null
                        )
                    );

                    halo_db_util.clob_append_varchar2(
                        p_clob   => v_tmp,
                        p_suffix => halo_db_util.nvl3_ps(
                            p_expression         => upper(trim(regexp_replace(p_description, '\s+', ' '))),
                            p_prefix_if_not_null => ' ',
                            p_suffix_if_not_null => null
                        )
                    );

                    halo_db_util.clob_append_varchar2(
                        p_clob   => v_tmp,
                        p_suffix => halo_db_util.nvl3_ps(
                            p_expression         => upper(trim(regexp_replace(p_catalog_ref_num, '\s+', ' '))),
                            p_prefix_if_not_null => ' ',
                            p_suffix_if_not_null => null
                        )
                    );

                    halo_db_util.clob_append_varchar2(
                        p_clob   => v_tmp,
                        p_suffix => halo_db_util.nvl3_ps(
                            p_expression         => upper(trim(regexp_replace(p_devid, '\s+', ' '))),
                            p_prefix_if_not_null => ' ',
                            p_suffix_if_not_null => null
                        )
                    );

                    halo_db_util.clob_append_varchar2(
                        p_clob   => v_tmp,
                        p_suffix => halo_db_util.nvl3_ps(
                            p_expression         => upper(trim(regexp_replace(p_udi_di, '\s+', ' '))),
                            p_prefix_if_not_null => ' ',
                            p_suffix_if_not_null => null
                        )
                    );

                    halo_db_util.clob_append_varchar2(
                        p_clob   => v_tmp,
                        p_suffix => halo_db_util.nvl3_ps(
                            p_expression         => upper(trim(regexp_replace(p_udi_pi, '\s+', ' '))),
                            p_prefix_if_not_null => ' ',
                            p_suffix_if_not_null => null
                        )
                    );

                    halo_db_util.clob_append_varchar2(
                        p_clob   => v_tmp,
                        p_suffix => halo_db_util.nvl3_ps(
                            p_expression         => upper(trim(regexp_replace(p_udi_di_basic, '\s+', ' '))),
                            p_prefix_if_not_null => ' ',
                            p_suffix_if_not_null => null
                        )
                    );

                    halo_db_util.clob_append_varchar2(
                        p_clob   => v_tmp,
                        p_suffix => halo_db_util.nvl3_ps(
                            p_expression         => upper(trim(regexp_replace(p_udi_di_unit_use, '\s+', ' '))),
                            p_prefix_if_not_null => ' ',
                            p_suffix_if_not_null => null
                        )
                    );

                    halo_db_util.clob_append_varchar2(
                        p_clob   => v_tmp,
                        p_suffix => halo_db_util.nvl3_ps(
                            p_expression         => upper(trim(regexp_replace(p_nomenclature_system, '\s+', ' '))),
                            p_prefix_if_not_null => ' ',
                            p_suffix_if_not_null => null
                        )
                    );

                    halo_db_util.clob_append_varchar2(
                        p_clob   => v_tmp,
                        p_suffix => halo_db_util.nvl3_ps(
                            p_expression         => upper(trim(regexp_replace(p_nomenclature_system_other, '\s+', ' '))),
                            p_prefix_if_not_null => ' ',
                            p_suffix_if_not_null => null
                        )
                    );

                    halo_db_util.clob_append_varchar2(
                        p_clob   => v_tmp,
                        p_suffix => halo_db_util.nvl3_ps(
                            p_expression         => upper(trim(regexp_replace(p_nomenclature_code, '\s+', ' '))),
                            p_prefix_if_not_null => ' ',
                            p_suffix_if_not_null => null
                        )
                    );

                    halo_db_util.clob_append_varchar2(
                        p_clob   => v_tmp,
                        p_suffix => halo_db_util.nvl3_ps(
                            p_expression         => upper(trim(regexp_replace(p_dev_class, '\s+', ' '))),
                            p_prefix_if_not_null => ' ',
                            p_suffix_if_not_null => null
                        )
                    );

                    v_result := halo_db_util.limit_length(
                        p_value  => v_tmp,
                        p_length => 4000
                    );
               --LOG_DEBUG ('GENERATE_ALL_TERMS', 'Successfully built CLOB field by field, length was: ' || HALO_DB_UTIL.FORMAT_NUMBER(DBMS_LOB.GETLENGTH(v_tmp)));
                else
                    log_error('GENERATE_ALL_TERMS',
                              'Unhandled exception (SQLCODE='
                              || to_char(sqlcode)
                              || ') trying to concatenate ALL_TERMS: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());

                    raise;
                end if;
        end;

        return v_result;
    end generate_all_terms;

   -- *************************************************** GMDN ***************************************************

   -- Get GMDN Code from coded Product
    procedure get_dev_prd_gmdn (
        p_mir_device_info_id in number
    ) is
        v_count number;
    begin
        log_debug('GET_DEV_PRD_GMDN', 'Deriving GMDN Code for single coded Device Product...   ');

      -- Get GMDN Code from Coded Product
        merge into mir_device_info tgt
        using (
         -- Select 1 GMDN Code where 1 Map = 1 Device = 1 distinct GMDN Code
            select
                di.mir_device_info_id,
                min(did.device_nomenclature_value) gmdn_code
            from
                     mir_device_info di
                join map_reported_device m on di.map_reported_device_id = m.map_reported_device_id
                join mpd_pi              pi on m.mpd_pi_id = pi.mpd_pi_id
                join mpd_pi_link_device  l on pi.mpd_pi_id = l.mpd_pi_id
                join mpd_device          d on l.mpd_device_id = d.mpd_device_id
                join mpd_device_devid    did on d.mpd_device_id = did.mpd_device_id
            where
                    di.mir_device_info_id = p_mir_device_info_id
                and did.device_nomenclature_code_system = 'GMDN'
                and did.device_nomenclature_value is not null
            group by
                di.mir_device_info_id
            having
                count(distinct did.device_nomenclature_value) = 1
        ) src on ( src.mir_device_info_id = tgt.mir_device_info_id )
        when matched then update
        set tgt.nomenclature_system = 'GMDN',
            tgt.nomenclature_code = src.gmdn_code
        where
            tgt.nomenclature_code is null;

        v_count := sql%rowcount;
        log_info('GET_DEV_PRD_GMDN',
                 'Deriving GMDN Code for single coded Device Product...   '
                 || halo_db_util.format_number(v_count)
                 || ' incident updated!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('GET_DEV_PRD_GMDN',
                      'Unexpected error, exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_dev_prd_gmdn;

   -- *************************************************** GMDN CT ***************************************************

   -- Called by CODE_MIR
    procedure gmdn_to_gmdn_ct_std (
        p_mir_device_info_id in number
    ) is
        v_count number;
    begin
        log_debug('GMDN_TO_GMDN_CT_STD', 'Deriving GMDN CT Codes from the reported GMDN Code (using GMDN standard CTs)...   ');

      -- Look up reported GMDN codes, fetch the CTs and add them to MIR_DEVICE_INFO_GMDN_CTS for the case
        merge into mir_device_info_gmdn_cts tgt
        using (
            select
                di.mir_device_info_id       mir_device_info_id,
                null                        gmdn_ct_id,   -- Only in GMDN_CT_HIERARCHY (probably a PK only; not needed here, consider removing col.)
                upper(trim(x.gmdn_ct_code)) gmdn_ct_code
            from
                     mir_device_info di
         -- N.B. This uses the official link from GMDN to GMDN CT, not the customer Collection (GMDN_X_COLLECTION)
                join gmdn_ct_x_term x on upper(di.nomenclature_code) = to_char(x.gmdn_code)
            where
                ( upper(di.nomenclature_system) = 'GMDN'
                  or upper(di.nomenclature_system_other) = 'GMDN' )
                and di.mir_device_info_id = p_mir_device_info_id
                and x.gmdn_ct_code is not null
                and x.nullified_date is null
            group by
                di.mir_device_info_id,
                upper(trim(x.gmdn_ct_code))
        ) src on ( ( src.mir_device_info_id = tgt.mir_device_info_id )
                   and ( src.gmdn_ct_code = tgt.gmdn_ct_code ) )
        when not matched then
        insert (
            tgt.mir_device_info_gmdn_cts_id,
            tgt.mir_device_info_id,
            tgt.gmdn_ct_id,
            tgt.gmdn_ct_code )
        values
            ( seq_mir_device_info_gmdn_cts_pk.nextval,
              src.mir_device_info_id,
              src.gmdn_ct_id,
              src.gmdn_ct_code );
      -- If exists, no need to update.  We dont have a new value for GMDN_CT_ID
        v_count := sql%rowcount;
        log_info('GMDN_TO_GMDN_CT_STD',
                 'Deriving GMDN CT Codes from the reported GMDN Code (using GMDN standard CTs)...   '
                 || halo_db_util.format_number(v_count)
                 || ' incident updated!');
        commit;
    end gmdn_to_gmdn_ct_std;

    procedure gmdn_to_gmdn_ct_lbl_mod (
        p_mir_device_info_id in number
    ) is
        v_count number;
    begin
        log_debug('GMDN_TO_GMDN_CT_LBL_MOD', 'Deriving GMDN CT Codes from the reported GMDN Code (using Labelling Module CTs)...   ')
        ;
        merge into mir_device_info_gmdn_cts tgt
        using (
            select distinct
                di.mir_device_info_id mir_device_info_id,
                null                  gmdn_ct_id,   -- Only in GMDN_CT_HIERARCHY (probably a PK only; not needed here, consider removing col.)
                nvl(
                    upper(gmdn_ct.master_title),
                    upper(gmdn_ct.master_url)
                )                     gmdn_ct_code
            from
                     mir_device_info di
         -- N.B. We have no way to identify the customer preferred Collection of CTs.
                join gmdn_x_collection  x on di.nomenclature_code = to_char(x.gmdn_code)
                join gom_process_master gmdn_ct on ( ( x.collection_id = gmdn_ct.master_id )
                                                     and ( x.collection_revision = gmdn_ct.revision )
                                                     and ( gmdn_ct.current_revision = 1 )
                                                     and ( gmdn_ct.master_wf_id = 2568 ) )
            where
                    di.mir_device_info_id = p_mir_device_info_id
                and nvl(di.nomenclature_system, di.nomenclature_system_other) = 'GMDN'
                and di.nomenclature_code is not null
                and nvl(gmdn_ct.master_deactivated, 0) = 0
        ) src on ( ( src.mir_device_info_id = tgt.mir_device_info_id )
                   and ( src.gmdn_ct_code = tgt.gmdn_ct_code ) )
        when not matched then
         -- If exists, no need to update.  We dont have a new value for GMDN_CT_ID
        insert (
            tgt.mir_device_info_gmdn_cts_id,
            tgt.mir_device_info_id,
            tgt.gmdn_ct_id,
            tgt.gmdn_ct_code )
        values
            ( seq_mir_device_info_gmdn_cts_pk.nextval,
              src.mir_device_info_id,
              src.gmdn_ct_id,
              src.gmdn_ct_code );

        v_count := sql%rowcount;
        log_info('GMDN_TO_GMDN_CT_LBL_MOD',
                 'Deriving GMDN CT Codes for reported GMDN Code (using Labelling Module CTs)...   '
                 || to_char(v_count)
                 || ' incident updated!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('GMDN_TO_GMDN_CT_LBL_MOD',
                      'Unexpected error, exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end gmdn_to_gmdn_ct_lbl_mod;

   -- HLP-3482: Sort GMDN CT Codes, putting those in the MHRA Collection at the top
    procedure sort_gmdn_cts (
        p_mir_device_info_id in number
    ) is
        v_count number;
    begin
        log_debug('SORT_GMDN_CTS', 'Deriving GMDN CT Codes from the reported GMDN Code (using Labelling Module CTs)...   ');
        merge into mir_device_info_gmdn_cts tgt
        using (
            select
                src2.mir_device_info_gmdn_cts_id,
                row_number()
                over(partition by src2.mir_device_info_id
                     order by
                         is_preferred desc, src2.seq_significance asc, src2.gmdn_ct_code asc
                ) as new_seq_significance
            from
                (
                    select
                        cts.mir_device_info_gmdn_cts_id,
                        cts.mir_device_info_id,
                        cts.gmdn_ct_code,
                        cts.seq_significance,
                        case
                            when (
                  -- N.B. There is no Master Collection of CTs.  Only CTs as Master records.  How do we find them?
                                select
                                    count(1)
                                from
                                    gom_process_master gpm
                                where
                                        gpm.master_wf_id = 2568
                                    and gpm.current_revision = 1
                                    and nvl(gpm.master_deactivated, 0) = 0
                                    and nvl(
                                        upper(gpm.master_title),
                                        upper(gpm.master_url)
                                    ) = upper(cts.gmdn_ct_code)
                  --AND    REGEXP_LIKE (NVL(MASTER_TITLE, MASTER_URL), '^CT\d+$')
                            ) > 0 then
                                1
                            else
                                0
                        end is_preferred
                    from
                        mir_device_info_gmdn_cts cts
                    where
                        cts.mir_device_info_id = p_mir_device_info_id
                ) src2
        ) src on ( src.mir_device_info_gmdn_cts_id = tgt.mir_device_info_gmdn_cts_id )
        when matched then update
        set tgt.seq_significance = src.new_seq_significance,
            tgt.last_modified_date = current_timestamp;

        v_count := sql%rowcount;
        log_info('SORT_GMDN_CTS',
                 'Deriving GMDN CT Codes for reported GMDN Code (using Labelling Module CTs)...   '
                 || halo_db_util.format_number(v_count)
                 || ' incident updated!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('SORT_GMDN_CTS',
                      'Unexpected error, exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end sort_gmdn_cts;

--   FUNCTION GET_TOP_SUGGESTION_DEVICE (p_Term IN VARCHAR2, p_Delimiter IN VARCHAR2) RETURN VARCHAR2 IS
--
--      k_threshold              NUMBER := MIR_CODING_BULK.k_Auto_Suggestion_Threshold;
--      v_Term                   VARCHAR2(4000 CHAR); 
--      v_Smart_Search_Term      VARCHAR2(4000 CHAR);
--      v_Fuzzy_Search_Term      VARCHAR2(4000 CHAR);
--      v_Suggestion             VARCHAR2(4000 CHAR);
--      v_Suggestion_HALO_CODE   VARCHAR2(60 CHAR);
--
--      -- For reference only - do not uncomment
--      --   TYPE TYP_SUGGESTION IS RECORD
--      --   (
--      --      TERM      VARCHAR2(2000 CHAR),
--      --      SIMHASH   NUMBER
--      --   );
--      --
--      --   TYPE TYP_SUGGESTION_TABLE IS TABLE OF TYP_SUGGESTION INDEX BY PLS_INTEGER;
--
--   BEGIN
--      LOG_DEBUG ('GET_TOP_SUGGESTION_DEVICE', 'BEGIN p_Term=' || p_Term || ', p_Delimiter=' || p_Delimiter);
--
--      -- Term
--      v_Term := RTRIM(LTRIM(CLEAN_TERM(p_Term), p_Delimiter), p_Delimiter);         -- Merge subfields into a list of terms
--      LOG_DEBUG ('GET_TOP_SUGGESTION_DEVICE', 'Prepared input: v_Term=' || v_Term);
--
--      -- Build Fuzzy Search term
--      v_Fuzzy_Search_Term := REPLACE(v_Term, p_Delimiter, ',');                 -- Treat separate subfields as separate terms
--      v_Fuzzy_Search_Term := REPLACE(v_Fuzzy_Search_Term, ' ', ',');            -- Treat separate words as independent terms
--      v_Fuzzy_Search_Term := REGEXP_REPLACE(v_Fuzzy_Search_Term, '\,+', ',');   -- Replace multiple consecutive commas
--      LOG_DEBUG ('GET_TOP_SUGGESTION_DEVICE', 'Prepared input: v_Fuzzy_Search_Term=' || v_Fuzzy_Search_Term);
--
--      -- Build Smart Search Term (new)
--      v_Smart_Search_Term  := ACCUM_ORATEXT_SEARCH_TERM (p_Term => v_Term, p_Delimiter => p_Delimiter, p_Combine => TRUE);
--      LOG_DEBUG ('GET_TOP_SUGGESTION_DEVICE', 'Prepared input: v_Smart_Search_Term=' || v_Smart_Search_Term);
--
--
--      -- Single combined search
--      LOG_INFO ('GET_TOP_SUGGESTION_DEVICE', 'Smart search for v_Term=' || v_Term || ', v_Fuzzy_Search_Term=' || v_Fuzzy_Search_Term || ', v_Smart_Search_Term=' || v_Smart_Search_Term);
--      BEGIN
--         SELECT SUGG2.TARGET_NAME, SUGG2.TARGET_CODE
--         INTO   v_Suggestion, v_Suggestion_HALO_CODE
--         FROM
--         (
--            SELECT
--               SUGG1.TARGET_NAME, SUGG1.TARGET_CODE
--            FROM
--            (
--               -- Exact match on PRODUCT_NAME_VARIATION
--               SELECT
--                  100 AS ORACLE_SCORE,
--                  UTL_MATCH.JARO_WINKLER_SIMILARITY(v_Term, NVL(PI.PRODUCT_NAME_VARIATION_DISPLAY, PI.PRODUCT_NAME_VARIATION)) AS JW_SIMILARITY,
--                  UTL_MATCH.EDIT_DISTANCE(v_Term, NVL(PI.PRODUCT_NAME_VARIATION_DISPLAY, PI.PRODUCT_NAME_VARIATION)) EDIT_DIST,
--                  PI.NAME_VARIATION_TYPE_ID AS NVT,
--                  LENGTH(PI.PRODUCT_NAME_VARIATION_DISPLAY) AS PNV_LENGTH,
--                  CASE NVL(PI.PRODUCT_TYPE_ID, 0) WHEN 0 THEN MPD_LOOKUPS.k_PRODUCT_TYPE_DEVICE_ID ELSE PI.PRODUCT_TYPE_ID END AS PRODUCT_TYPE_ID,
--                  NVL(PI.PRODUCT_NAME_VARIATION_DISPLAY, PI.PRODUCT_NAME_VARIATION) AS TARGET_NAME,
--                  PI.HALO_CODE AS TARGET_CODE
--               FROM   MPD_PI PI
--               WHERE  (1=1)
--               AND    (CASE NVL(PI.PRODUCT_TYPE_ID, 0) WHEN 0 THEN MPD_LOOKUPS.k_PRODUCT_TYPE_DEVICE_ID ELSE PI.PRODUCT_TYPE_ID END IN (MPD_LOOKUPS.k_PRODUCT_TYPE_DEVICE_ID, MPD_LOOKUPS.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID))   -- Must ignore 7M WHODD Medicines!
--               AND    NVL(PI.PRODUCT_NAME_VARIATION, PI.PRODUCT_NAME_VARIATION_DISPLAY) = v_Term
--               AND    PI.NULLIFIED_DATE IS NULL
--               AND    NVL(PI.SUPPRESS_CODING_FLAG, 0) = 0
--               AND    NVL(PI.PRODUCT_NAME_VARIATION, PI.PRODUCT_NAME_VARIATION_DISPLAY) IS NOT NULL
--               UNION
--               -- Exact match on PRODUCT_NAME_VARIATION_DISPLAY
--               SELECT
--                  100 AS ORACLE_SCORE,
--                  UTL_MATCH.JARO_WINKLER_SIMILARITY(v_Term, NVL(PI.PRODUCT_NAME_VARIATION_DISPLAY, PI.PRODUCT_NAME_VARIATION)) AS JW_SIMILARITY,
--                  UTL_MATCH.EDIT_DISTANCE(v_Term, NVL(PI.PRODUCT_NAME_VARIATION_DISPLAY, PI.PRODUCT_NAME_VARIATION)) EDIT_DIST,
--                  PI.NAME_VARIATION_TYPE_ID AS NVT,
--                  LENGTH(PI.PRODUCT_NAME_VARIATION_DISPLAY) AS PNV_LENGTH,
--                  CASE NVL(PI.PRODUCT_TYPE_ID, 0) WHEN 0 THEN MPD_LOOKUPS.k_PRODUCT_TYPE_DEVICE_ID ELSE PI.PRODUCT_TYPE_ID END AS PRODUCT_TYPE_ID,
--                  NVL(PI.PRODUCT_NAME_VARIATION_DISPLAY, PI.PRODUCT_NAME_VARIATION) AS TARGET_NAME,
--                  PI.HALO_CODE AS TARGET_CODE
--               FROM   MPD_PI PI
--               WHERE  (1=1)
--               AND    (CASE NVL(PI.PRODUCT_TYPE_ID, 0) WHEN 0 THEN MPD_LOOKUPS.k_PRODUCT_TYPE_DEVICE_ID ELSE PI.PRODUCT_TYPE_ID END IN (MPD_LOOKUPS.k_PRODUCT_TYPE_DEVICE_ID, MPD_LOOKUPS.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID))   -- Must ignore 7M WHODD Medicines!
--               AND    NVL(PI.PRODUCT_NAME_VARIATION_DISPLAY, PI.PRODUCT_NAME_VARIATION) = v_Term
--               AND    PI.NULLIFIED_DATE IS NULL
--               AND    NVL(PI.SUPPRESS_CODING_FLAG, 0) = 0
--               AND    NVL(PI.PRODUCT_NAME_VARIATION_DISPLAY, PI.PRODUCT_NAME_VARIATION) IS NOT NULL
--               UNION
--               -- Smart match
--               SELECT
--                  SCORE(1) AS ORACLE_SCORE,
--                  UTL_MATCH.JARO_WINKLER_SIMILARITY(v_Term, NVL(PI.PRODUCT_NAME_VARIATION_DISPLAY, PI.PRODUCT_NAME_VARIATION)) AS JW_SIMILARITY,
--                  UTL_MATCH.EDIT_DISTANCE(v_Term, NVL(PI.PRODUCT_NAME_VARIATION_DISPLAY, PI.PRODUCT_NAME_VARIATION)) EDIT_DIST,
--                  PI.NAME_VARIATION_TYPE_ID AS NVT,
--                  LENGTH(PI.PRODUCT_NAME_VARIATION_DISPLAY) AS PNV_LENGTH,
--                  CASE NVL(PI.PRODUCT_TYPE_ID, 0) WHEN 0 THEN MPD_LOOKUPS.k_PRODUCT_TYPE_DEVICE_ID ELSE PI.PRODUCT_TYPE_ID END AS PRODUCT_TYPE_ID,
--                  NVL(PI.PRODUCT_NAME_VARIATION_DISPLAY, PI.PRODUCT_NAME_VARIATION) AS TARGET_NAME,
--                  PI.HALO_CODE AS TARGET_CODE
--               FROM   MPD_PI PI
--               WHERE  (1=1)
--               AND    (CASE NVL(PI.PRODUCT_TYPE_ID, 0) WHEN 0 THEN MPD_LOOKUPS.k_PRODUCT_TYPE_DEVICE_ID ELSE PI.PRODUCT_TYPE_ID END IN (MPD_LOOKUPS.k_PRODUCT_TYPE_DEVICE_ID, MPD_LOOKUPS.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID))   -- Must ignore 7M WHODD Medicines!
--               AND    CONTAINS(PI.PRODUCT_NAME_VARIATION, v_Smart_Search_Term, 1) > 0
--               AND    PI.NULLIFIED_DATE IS NULL
--               AND    NVL(PI.SUPPRESS_CODING_FLAG, 0) = 0
--               AND    PI.PRODUCT_NAME_VARIATION IS NOT NULL
--               UNION
--               -- Fuzzy match
--               SELECT
--                  100 AS ORACLE_SCORE,
--                  UTL_MATCH.JARO_WINKLER_SIMILARITY(v_Term, NVL(PI.PRODUCT_NAME_VARIATION_DISPLAY, PI.PRODUCT_NAME_VARIATION)) AS JW_SIMILARITY,
--                  UTL_MATCH.EDIT_DISTANCE(v_Term, NVL(PI.PRODUCT_NAME_VARIATION_DISPLAY, PI.PRODUCT_NAME_VARIATION)) EDIT_DIST,
--                  PI.NAME_VARIATION_TYPE_ID AS NVT,
--                  LENGTH(PI.PRODUCT_NAME_VARIATION_DISPLAY) AS PNV_LENGTH,
--                  CASE NVL(PI.PRODUCT_TYPE_ID, 0) WHEN 0 THEN MPD_LOOKUPS.k_PRODUCT_TYPE_DEVICE_ID ELSE PI.PRODUCT_TYPE_ID END AS PRODUCT_TYPE_ID,
--                  NVL(PI.PRODUCT_NAME_VARIATION_DISPLAY, PI.PRODUCT_NAME_VARIATION) AS TARGET_NAME,                  
--                  PI.HALO_CODE AS TARGET_CODE
--               FROM   MPD_PI PI
--               WHERE (1=1)
--               AND    (CASE NVL(PI.PRODUCT_TYPE_ID, 0) WHEN 0 THEN MPD_LOOKUPS.k_PRODUCT_TYPE_DEVICE_ID ELSE PI.PRODUCT_TYPE_ID END IN (MPD_LOOKUPS.k_PRODUCT_TYPE_DEVICE_ID, MPD_LOOKUPS.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID))   -- Must ignore 7M WHODD Medicines!
--               AND    CONTAINS(PI.PRODUCT_NAME_VARIATION, 'definescore(fuzzy({' || v_Fuzzy_Search_Term || '}, 1, 9, weight),relevance)', 1) > 0
--               AND    PI.NULLIFIED_DATE IS NULL
--               AND    NVL(PI.SUPPRESS_CODING_FLAG, 0) = 0
--               AND    PI.PRODUCT_NAME_VARIATION IS NOT NULL  
--            ) SUGG1
--            WHERE (1=1)
--            AND   UTL_MATCH.EDIT_DISTANCE(v_Term, SUGG1.TARGET_NAME) >= k_threshold
--            ORDER BY
--               CASE PRODUCT_TYPE_ID
--                  WHEN MPD_LOOKUPS.k_PRODUCT_TYPE_DEVICE_ID THEN -2
--                  WHEN MPD_LOOKUPS.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID THEN -1
--                  ELSE PRODUCT_TYPE_ID
--               END,                  -- Prefer Device over Combination over other Product Type ID
--               ORACLE_SCORE DESC,    -- Prefer highest Oracle CONTAINS Score
--               JW_SIMILARITY DESC,   -- Prefer most similar, according to Jaro-Winkler Similarity; proven to be better than Edit-Distance Similarity here
--               EDIT_DIST DESC,       -- Edit distance similarity
--               NVT,                  -- Prefer higher level matches
--               PNV_LENGTH,           -- Prefer shorter matches
--               TARGET_NAME           -- Sort by term
--         ) SUGG2
--         WHERE ROWNUM = 1;
--
--         -- Log result
--         IF v_Suggestion IS NOT NULL THEN
--            LOG_INFO ('GET_TOP_SUGGESTION_DEVICE', 'Found Suggestion=' || v_Suggestion || ' (HALO_CODE=' || v_Suggestion_HALO_CODE || ')');
--         ELSE
--            LOG_WARN ('GET_TOP_SUGGESTION_DEVICE', 'NULL Suggestion for Smart search:  v_Term=' || v_Term || ', v_Fuzzy_Search_Term=' || v_Fuzzy_Search_Term || ', v_Smart_Search_Term=' || v_Smart_Search_Term || ')');
--         END IF;
--
--      EXCEPTION
--         WHEN NO_DATA_FOUND THEN
--            LOG_INFO ('GET_TOP_SUGGESTION_DEVICE', 'No data found for:  v_Term=' || v_Term || ', v_Fuzzy_Search_Term=' || v_Fuzzy_Search_Term || ', v_Smart_Search_Term=' || v_Smart_Search_Term || ')');
--         WHEN TOO_MANY_ROWS THEN
--            LOG_WARN ('GET_TOP_SUGGESTION_DEVICE', 'Multiple exact matches for:  v_Term=' || v_Term || ', v_Fuzzy_Search_Term=' || v_Fuzzy_Search_Term || ', v_Smart_Search_Term=' || v_Smart_Search_Term || ')');
--         WHEN OTHERS THEN
--            LOG_ERROR ('GET_TOP_SUGGESTION_DEVICE', 'Unexpected error searching for exact match for:  v_Term=' || v_Term || ', v_Fuzzy_Search_Term=' || v_Fuzzy_Search_Term || ', v_Smart_Search_Term=' || v_Smart_Search_Term || '): ' ||
--                       SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
--      END;
--
--      -- Return Suggestion, whether found or not!
--      RETURN v_Suggestion;
--
--      LOG_DEBUG ('GET_TOP_SUGGESTION_DEVICE', 'END');
--
--   EXCEPTION
--      WHEN OTHERS THEN
--         -- Log Error
--         LOG_ERROR ('GET_TOP_SUGGESTION_DEVICE', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
--   END GET_TOP_SUGGESTION_DEVICE;

    function get_top_suggestion_device (
        p_term      in varchar2,
        p_delimiter in varchar2
    ) return varchar2 is

      --k_threshold      NUMBER := MIR_CODING_BULK.k_Auto_Suggestion_Threshold;

      -- Session/Report fields
        v_report_org_id             number := sys_context('APEX$SESSION', 'ORGENTITY_ID');   --v('APP_USER'),  -- TODO/CHECK/FIX - Need to get Session User's Org ID, fallback to ICSR Sender Org ID 

      -- Inputs
        v_term                      varchar2(4000 char) := clean_term(p_term);

      -- Outputs
        v_top_suggestion_pix        number;
        v_top_suggestion_halo_code  varchar2(60 char);
        v_top_suggestion            varchar2(4000 char);
        v_top_suggestion_confidence number;
    begin
        log_debug('GET_TOP_SUGGESTION_DEVICE', 'BEGIN p_Term='
                                               || p_term
                                               || ', p_Delimiter='
                                               || p_delimiter);

      -- Delegate to advanced PI/SP searcher
        mpd_pi_sp.get_top_suggestion_fuzzy(
            p_comparison_term   => v_term,
            p_search_term       => v_term,
            p_delimiter         => p_delimiter,
            p_product_type_grp  => 20,
            p_coding_scope_type => 3,
            p_user_org_id       => v_report_org_id,
            p_out_mpd_pi_id     => v_top_suggestion_pix,
            p_out_halo_code     => v_top_suggestion_halo_code,
            p_out_pnv           => v_top_suggestion,
            p_out_confidence    => v_top_suggestion_confidence
        );

      -- Returning a hyphen indicates we have looked for a Suggestion
        return v_top_suggestion;
    exception
        when others then
         -- Log Error
            log_error('GET_TOP_SUGGESTION_DEVICE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_top_suggestion_device;

   -- Wrapper without delimiter
    function get_top_suggestion_device (
        p_term in varchar2
    ) return varchar2 is
    begin
        log_debug('GET_TOP_SUGGESTION_DEVICE', 'BEGIN p_Term=' || p_term);
        return get_top_suggestion_device(
            p_term      => p_term,
            p_delimiter => null
        );
    end get_top_suggestion_device;

   -- *************************************************** MAIN CODE ***************************************************

   -- Depends only on MIR data being present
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
    ) return number is

        v_rows_affected          number;

      -- Map table fields
        v_map_reported_device_id map_reported_device.map_reported_device_id%type;
        v_mfr_org_name_cleaned   map_reported_device.mfr_org_name_cleaned%type;

      -- New key fields
        v_inputs                 varchar2(4000 char);   -- For debug log
        v_all_terms              varchar2(4000 char);   -- For TBR Coding display
        v_top_suggestion         varchar2(4000 char);   -- For TBR
    begin
        v_inputs := 'p_DevID='
                    || p_devid
                    || ', p_UDI_DI='
                    || p_udi_di
                    || ', p_UDI_PI='
                    || p_udi_pi
                    || ', p_UDI_DI_Basic='
                    || p_udi_di_basic
                    || ', p_UDI_DI_Unit_Use='
                    || p_udi_di_unit_use
                    || ', p_Nomenclature_System='
                    || p_nomenclature_system
                    || ', p_Nomenclature_System_Other='
                    || p_nomenclature_system_other
                    || ', p_Nomenclature_Code='
                    || p_nomenclature_code
                    || ', p_Trademark_Name='
                    || p_trademark_name
                    || ', p_Product_Name='
                    || p_product_name
                    || ', p_Description='
                    || p_description
                    || ', p_Model_Num='
                    || p_model_num
                    || ', p_Catalog_Ref_Num='
                    || p_catalog_ref_num
                    || ', p_Dev_Class='
                    || p_dev_class
                    || ', p_Mfr_Org_Name='
                    || p_mfr_org_name
                    || ', p_Mig_Coded_Level='
                    || p_mig_coded_level
                    || ', p_Origin='
                    || p_origin
                    || ', p_FIRST_REPORTED='
                    || to_char(p_first_reported, 'rrrr/mm/dd hh24:mi:ss');

        log_debug('GENERATE_DEV_MAP', 'BEGIN ' || v_inputs);

      -- Clean the incoming Mfr. Org Name
        v_mfr_org_name_cleaned := clean_target_org(p_mfr_org_name);

      -- Generate All Terms for user visibility / TBR
        v_all_terms := generate_all_terms(
            p_mfr_org_name_cleaned      => v_mfr_org_name_cleaned,
            p_trademark_name            => p_trademark_name,
            p_product_name              => p_product_name,
            p_model_num                 => p_model_num,
            p_description               => p_description,
            p_catalog_ref_num           => p_catalog_ref_num,
            p_devid                     => p_devid,
            p_udi_di                    => p_udi_di,
            p_udi_pi                    => p_udi_pi,
            p_udi_di_basic              => p_udi_di_basic,
            p_udi_di_unit_use           => p_udi_di_unit_use,
            p_nomenclature_system       => p_nomenclature_system,
            p_nomenclature_system_other => p_nomenclature_system_other,
            p_nomenclature_code         => p_nomenclature_code,
            p_dev_class                 => p_dev_class
        );

        log_info('GENERATE_DEV_MAP', 'All Terms for combination: ' || v_all_terms);

      -- Check if exists in input Map table
      -- Lookup with separate fields - hash was dodgy for reasons iForgot.
        begin
            select
                tgt.map_reported_device_id
            into v_map_reported_device_id
            from
                map_reported_device tgt
            where
                ( 1 = 1 )
                and ( nvl(v_mfr_org_name_cleaned, '<NULL>') = nvl(tgt.mfr_org_name_cleaned, '<NULL>') )  -- Join on cleaned Mfr. Org Name
                and ( nvl(
                    upper(trim(p_trademark_name)),
                    '<NULL>'
                ) = nvl(tgt.trademark_name, '<NULL>') ) -- Manual Coding selected name
                and ( nvl(
                    upper(trim(p_product_name)),
                    '<NULL>'
                ) = nvl(tgt.product_name, '<NULL>') )
                and ( nvl(
                    upper(trim(p_model_num)),
                    '<NULL>'
                ) = nvl(tgt.model_num, '<NULL>') )
                and ( nvl(
                    upper(trim(p_description)),
                    '<NULL>'
                ) = nvl(tgt.description, '<NULL>') )
                and ( nvl(
                    upper(trim(p_catalog_ref_num)),
                    '<NULL>'
                ) = nvl(tgt.catalog_ref_num, '<NULL>') )
                and ( nvl(
                    upper(trim(p_devid)),
                    '<NULL>'
                ) = nvl(tgt.devid, '<NULL>') )  -- Manual Coding selected code
                and ( nvl(
                    upper(trim(p_udi_di)),
                    '<NULL>'
                ) = nvl(tgt.udi_di, '<NULL>') )
                and ( nvl(
                    upper(trim(p_udi_pi)),
                    '<NULL>'
                ) = nvl(tgt.udi_pi, '<NULL>') )
                and ( nvl(
                    upper(trim(p_udi_di_basic)),
                    '<NULL>'
                ) = nvl(tgt.udi_di_basic, '<NULL>') )
                and ( nvl(
                    upper(trim(p_udi_di_unit_use)),
                    '<NULL>'
                ) = nvl(tgt.udi_di_unit_use, '<NULL>') )
                and ( nvl(
                    upper(trim(p_nomenclature_system)),
                    '<NULL>'
                ) = nvl(tgt.nomenclature_system, '<NULL>') )
                and ( nvl(
                    upper(trim(p_nomenclature_system_other)),
                    '<NULL>'
                ) = nvl(tgt.nomenclature_system_other, '<NULL>') )
                and ( nvl(
                    upper(trim(p_nomenclature_code)),
                    '<NULL>'
                ) = nvl(tgt.nomenclature_code, '<NULL>') )
                and ( nvl(
                    upper(trim(p_dev_class)),
                    '<NULL>'
                ) = nvl(tgt.dev_class, '<NULL>') )
                and ( nvl(
                    upper(trim(p_mig_coded_level)),
                    '<NULL>'
                ) = nvl(tgt.mig_coded_level, '<NULL>') )
                and ( nvl(
                    upper(trim(p_origin)),
                    '<NULL>'
                ) = nvl(tgt.origin, '<NULL>') );

        exception
            when no_data_found then
                log_debug('GENERATE_DEV_MAP', 'No existing Device Map record found for input combination: ' || v_inputs);
        end;

      -- Generate Top Suggestion
        if k_fuzzy_search then
            v_top_suggestion := get_top_suggestion_device(
                p_term      => v_mfr_org_name_cleaned
                          || '|'
                          || p_trademark_name
                          || '|'
                          || p_product_name
                          || '|'
                          || p_model_num
                          || '|'
                          || p_description
                          || '|'
                          || p_catalog_ref_num
                          || '|'
                          || p_devid
                          || '|'
                          || p_udi_di
                          || '|'
                          || p_udi_pi
                          || '|'
                          || p_udi_di_basic
                          || '|'
                          || p_udi_di_unit_use,
                p_delimiter => '|'
            );   -- Keep subfields as consecutive words.  Combining of subfields delegated.
            log_info('GENERATE_DEV_MAP', 'Top Suggestion for combination: ' || v_top_suggestion);
        else
            v_top_suggestion := null;
            log_debug('GENERATE_DEV_MAP', 'Top Suggestion search is turned off.');
        end if;
      
      -- If it doesn't exist, create the Map record
        if v_map_reported_device_id is null then

         -- Insert new map
            log_debug('GENERATE_DEV_MAP', 'Creating Device Map record for combination: ' || v_inputs);
            v_map_reported_device_id := seq_map_reported_device_pk.nextval;
            insert into map_reported_device tgt (
                tgt.map_reported_device_id,
                tgt.mfr_org_name,
                tgt.mfr_org_name_cleaned,
                tgt.trademark_name,
                tgt.product_name,
                tgt.model_num,
                tgt.description,
                tgt.catalog_ref_num,
                tgt.devid,
                tgt.udi_di,
                tgt.udi_pi,
                tgt.udi_di_basic,
                tgt.udi_di_unit_use,
                tgt.nomenclature_system,
                tgt.nomenclature_system_other,
                tgt.nomenclature_code,
                tgt.dev_class,
                tgt.mig_coded_level,
                tgt.origin,
                tgt.count_instances,
                tgt.count_incidents,
                tgt.first_reported,
                tgt.created_date,
                tgt.top_suggestion,
                tgt.all_terms
            ) values ( v_map_reported_device_id,
                       upper(trim(p_mfr_org_name)),
                       v_mfr_org_name_cleaned,
                       upper(trim(p_trademark_name)),
                       upper(trim(p_product_name)),
                       upper(trim(p_model_num)),
                       upper(trim(p_description)),
                       upper(trim(p_catalog_ref_num)),
                       upper(trim(p_devid)),
                       upper(trim(p_udi_di)),
                       upper(trim(p_udi_pi)),
                       upper(trim(p_udi_di_basic)),
                       upper(trim(p_udi_di_unit_use)),
                       upper(trim(p_nomenclature_system)),
                       upper(trim(p_nomenclature_system_other)),
                       upper(trim(p_nomenclature_code)),
                       upper(trim(p_dev_class)),
                       upper(trim(p_mig_coded_level)),
                       upper(trim(p_origin)),
                       1,
                       1,
                       upper(trim(p_first_reported)),
                       current_timestamp,
                       nvl(v_top_suggestion, '-'),
                       v_all_terms );

            log_info('GENERATE_DEV_MAP', 'Created Device Map record for combination, v_Map_Reported_Device_ID=' || v_map_reported_device_id
            );
        else

         -- Update existing map
            log_debug('GENERATE_DEV_MAP', 'Found existing Device Map record found (v_Map_Reported_Device_ID='
                                          || v_map_reported_device_id
                                          || ') for input combination: '
                                          || v_inputs);
            update map_reported_device tgt
            set
                tgt.count_instances = tgt.count_instances + 1,
                tgt.count_incidents = tgt.count_incidents + 1,
                tgt.first_reported = halo_db_util.least_date_ignore_null(tgt.first_reported, p_first_reported),
                tgt.top_suggestion = nvl(v_top_suggestion, '-'),   -- Top Suggestion as a hyphen indicates we have looked for a Suggestion
                tgt.all_terms = v_all_terms
            where
                tgt.map_reported_device_id = v_map_reported_device_id;

            v_rows_affected := sql%rowcount;
            log_info('GENERATE_DEV_MAP',
                     'Updated '
                     || to_char(v_rows_affected)
                     || ' Device Map record(s) for combination, v_Map_Reported_Device_ID='
                     || v_map_reported_device_id);

        end if;

        return v_map_reported_device_id;
    exception
        when others then
         -- Log Error
            log_error('GENERATE_DEV_MAP',
                      'Unexpected error, inputs: '
                      || v_map_reported_device_id
                      || ', exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end generate_dev_map;

   -- ********* DEVICE CODING NOTES TO KEEP HERE *********
   --
   -- Stage 1.1: Coding by UDI_DI to UDI
   -- Stage 1.2: Coding by UDI_DI_BASIC to UDI
   -- Stage 1.3: Coding by UDI_PI to UDI
   -- Stage 1.4: Coding by UDI_DI_UNIT_USE to UDI
   -- Stage 1.5: Coding by CATALOG_REF_NUM to LISTING_NUM (to specific Device)
   -- Stage 2: Coding by Manufacturer + Trademark Name + Model Number + GMDN (to specific Device)
   -- Stage 3: Coding by Manufacturer + Trademark Name + Model Number
   -- Stage 4: Coding by Manufacturer + Model Number + GMDN (to specific Device)
   -- Stage 5: Coding by Trademark Name + Model Number
   -- Stage 6: Coding by Manufacturer Name + Model Number
   -- Stage 7: Coding by Model Number
   -- Stage 8: Coding by Manufacturer + Trademark Name + GMDN (to specific Device)
   -- Stage 9: Coding by Manufacturer + Trademark Name
   -- Stage 10: Coding by Trademark Name
   -- Stage 11: Coding by Manufacturer + GMDN (to specific Device)
   -- Stage 12: Coding Manufacturer + Product Name to most specific Product Name Variation
   -- Stage 13: Coding Product Name to most specific Product Name Variation
   -- Stage 14: Coding Manufacturer + Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation
   -- Stage 15: Coding Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation
   -- Stage 16: Coding Manufacturer + Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation via Misspelling
   -- Stage 17: Coding Trademark Name + Model Num + Catalog Ref Num to most specific Product Name Variation via Misspelling

   -- MIR XSD                                                                                         MIR DB TABLES                                                                            
   --   <xsd:element name="udiDI" type="string50T" minOccurs="0" maxOccurs="1"/>                        = MIR_DEVICE_INFO.UDI_OVERRIDE? / UDI_DI                        Unique Device Identifier.  Model/Variation/Version
   --   <xsd:element name="udiPI" type="string50T" minOccurs="0" maxOccurs="1"/>                        = MIR_DEVICE_INFO.UDI_OVERRIDE? / UDI_PI                        Unique Production Identifier.  serial number, lot number, software identification, manufacturing and/or expiry date.
   --   <xsd:element name="udiDIBasic" type="string50T" minOccurs="0" maxOccurs="1"/>                   = MIR_DEVICE_INFO.UDI_OVERRIDE? / UDI_DI_BASIC                  High level grouping for devices with:  Same intended purpose, Same manufacturer, Same attributes, Essential characteristics        
   --   <xsd:element name="udiDIUnitUse" type="string50T" minOccurs="0" maxOccurs="1"/>                 = MIR_DEVICE_INFO.UDI_OVERRIDE? / UDI_DI_UNIT_USE                   
   --   <xsd:element name="nomenclatureSystem" type="nomenclatureSystemT" minOccurs="0" maxOccurs="1"/> = MIR_DEVICE_INFO.NOMENCLATURE_SYSTEM                               
   --   <xsd:element name="nomenclatureSystemOther" type="string50T" minOccurs="0"/>                    = MIR_DEVICE_INFO.NOMENCLATURE_SYSTEM_OTHER                         
   --   <xsd:element name="nomenclatureCode" type="string50T" minOccurs="0" maxOccurs="1"/>             = MIR_DEVICE_INFO.NOMENCLATURE_CODE                                 
   --   <xsd:element name="nomenclatureCollectiveTerm" type="string200T" minOccurs="0" maxOccurs="1"/>  = MIR_DEVICE_INFO.NOMENCLATURE_CT                                   
   --   <xsd:element name="brandName" type="string300T" minOccurs="0" maxOccurs="1"/>                   = MIR_DEVICE_INFO.TRADEMARK_NAME_OVERRIDE / TRADEMARK_NAME          
   --   <xsd:element name="deviceDescription" type="string4000T" minOccurs="0" maxOccurs="1"/>          = MIR_DEVICE_INFO.DEV_DESCRIPTION_OVERRIDE / DEV_DESCRIPTION        
   --   <xsd:element name="modelNum" type="string300T" minOccurs="0"/>                                  = MIR_DEVICE_INFO.MODEL_NUM_OVERRIDE / MODEL_NUM                    
   --   <xsd:element name="catalogNum" type="string50T" minOccurs="0"/>                                 = MIR_DEVICE_INFO.CATALOG_REF_NUM_OVERRIDE / CATALOG_REF_NUM        
   --   <xsd:element name="serialNum" type="string1000T" minOccurs="0"/>                                = MIR_DEVICE_INFO.SERIAL_NUM                                        
   --   <xsd:element name="batchNum" type="string1000T" minOccurs="0"/>                                 = MIR_DEVICE_INFO.LOT_BATCH_NUM                                     
   --   <xsd:element name="productName" type="string200T" minOccurs="0" maxOccurs="unbounded"/>         = MIR_DEVICE_INFO.PRODUCT_NAME_OVERRIDE / PRODUCT_NAME              

   -- -- Devices
   -- k_PI_NVT_PR_DEV_GENERIC_NAME_ID     CONSTANT NUMBER := 200;    k_PI_NVT_PR_DEV_GENERIC_NAME_CODE     CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_GN';
   -- k_PI_NVT_PR_DEV_FULL_NAME_ID        CONSTANT NUMBER := 210;    k_PI_NVT_PR_DEV_FULL_NAME_CODE        CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_NAM';
   -- k_PI_NVT_PR_DEV_MFR_FULL_NAME_ID    CONSTANT NUMBER := 215;    k_PI_NVT_PR_DEV_MFR_FULL_NAME_CODE    CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MFR_NAM';
   -- k_PI_NVT_PR_DEV_TRADE_ID            CONSTANT NUMBER := 220;    k_PI_NVT_PR_DEV_TRADE_CODE            CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_TRADE';
   -- k_PI_NVT_PR_DEV_MFR_TRADE_ID        CONSTANT NUMBER := 225;    k_PI_NVT_PR_DEV_MFR_TRADE_CODE        CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MFR_TRADE';
   -- k_PI_NVT_PR_DEV_MODEL_ID            CONSTANT NUMBER := 230;    k_PI_NVT_PR_DEV_MODEL_CODE            CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MODEL';
   -- k_PI_NVT_PR_DEV_MFR_MODEL_ID        CONSTANT NUMBER := 235;    k_PI_NVT_PR_DEV_MFR_MODEL_CODE        CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MFR_MODEL';
   -- k_PI_NVT_PR_DEV_TRADE_MODEL_ID      CONSTANT NUMBER := 240;    k_PI_NVT_PR_DEV_TRADE_MODEL_CODE      CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_TRADE_MODEL';
   -- k_PI_NVT_PR_DEV_MFR_TRADE_MODEL_ID  CONSTANT NUMBER := 245;    k_PI_NVT_PR_DEV_MFR_TRADE_MODEL_CODE  CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MFR_TRADE_MODEL';
   -- k_PI_NVT_PR_DEV_LISTING_ID          CONSTANT NUMBER := 250;    k_PI_NVT_PR_DEV_LISTING_CODE          CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_LISTING';
   -- k_PI_NVT_PR_DEV_MFR_LISTING_ID      CONSTANT NUMBER := 255;    k_PI_NVT_PR_DEV_MFR_LISTING_CODE      CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MFR_LISTING';
   -- k_PI_NVT_PR_DEV_UDI_ID              CONSTANT NUMBER := 260;    k_PI_NVT_PR_DEV_UDI_CODE              CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_UDI';
   -- k_PI_NVT_PR_DEV_MFR_UDI_ID          CONSTANT NUMBER := 265;    k_PI_NVT_PR_DEV_MFR_UDI_CODE          CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MFR_UDI';
   -- k_PI_NVT_PR_DEV_TRADE_UDI_ID        CONSTANT NUMBER := 270;    k_PI_NVT_PR_DEV_TRADE_UDI_CODE        CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_TRADE_UDI';
   -- k_PI_NVT_PR_DEV_MFR_TRADE_UDI_ID    CONSTANT NUMBER := 275;    k_PI_NVT_PR_DEV_MFR_TRADE_UDI_CODE    CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MFR_TRADE_UDI';
   -- k_PI_NVT_PR_DEV_DEVID_ID            CONSTANT NUMBER := 280;    k_PI_NVT_PR_DEV_DEVID_CODE            CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_DEVID';
   -- k_PI_NVT_PR_DEV_USER_DEFINED_ID     CONSTANT NUMBER := 290;    k_PI_NVT_PR_DEV_USER_DEFINED_CODE     CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_USR';

   -- Also called by TBR in App GUI
    procedure code_map_reported_device (
        p_map_reported_device_id in number
    ) is

      -- Configuration switches

--    Prev set:
--      v_CODING_MIR_CATALOG_REF_NUM_TO_CATALOG_NUM                  BOOLEAN;
--      v_CODING_MIR_PN_TO_PI                                        BOOLEAN;
--      v_CODING_MIR_TRADE_MODEL_CATALOG_TO_PI                       BOOLEAN;

      -- Options
        v_coding_mir_fuzzy_enabled                                  boolean;
        v_coding_mir_copy_device_details_to_case                    boolean;
        v_coding_mir_copy_mfr_details_to_case                       boolean;

      -- Identifiers to Specific Device 1:1 in the PI
        v_coding_mir_devid_to_halo_code_direct                      boolean;
        v_coding_mir_nomenclature_value_to_devid_direct             boolean;
        v_coding_mir_udi_di_to_udi_direct                           boolean;
        v_coding_mir_udi_di_basic_to_udi_direct                     boolean;
        v_coding_mir_udi_pi_to_udi_direct                           boolean;
        v_coding_mir_udi_di_unit_use_to_udi_direct                  boolean;
        v_coding_mir_catalog_num_to_catalog_num_direct              boolean;
        v_coding_mir_model_num_to_model_num_direct                  boolean;
        v_coding_mir_prd_name_to_prd_name_direct                    boolean;

      -- Identifiers to PI NVs
        v_coding_mir_devid_to_halo_code                             boolean;
        v_coding_mir_nomenclature_value_to_devid                    boolean;
        v_coding_mir_udi_di_to_udi                                  boolean;
        v_coding_mir_udi_di_basic_to_udi                            boolean;
        v_coding_mir_udi_pi_to_udi                                  boolean;
        v_coding_mir_udi_di_unit_use_to_udi                         boolean;
      --v_CODING_MIR_CATALOG_REF_NUM_TO_Catalog Num_NUM

      -- Terms to Specific Device 1:1 in the PI
        v_coding_mir_all_terms_gmdn_to_pi                           boolean;
        v_coding_mir_mfr_trade_model_catalog_prd_name_gmdn_to_devid boolean;
        v_coding_mir_mfr_trade_model_catalog_gmdn_to_devid          boolean;
        v_coding_mir_mfr_trade_catalog_prd_name_gmdn_to_devid       boolean;
        v_coding_mir_mfr_trade_model_prd_name_gmdn_to_devid         boolean;
        v_coding_mir_mfr_trade_catalog_gmdn_to_devid                boolean;
        v_coding_mir_mfr_trade_model_gmdn_to_devid                  boolean;
        v_coding_mir_mfr_trade_prd_name_gmdn_to_devid               boolean;
        v_coding_mir_mfr_model_catalog_gmdn_to_devid                boolean;
        v_coding_mir_mfr_model_prd_name_gmdn_to_devid               boolean;
        v_coding_mir_mfr_catalog_gmdn_to_devid                      boolean;
        v_coding_mir_mfr_model_gmdn_to_devid                        boolean;
        v_coding_mir_mfr_trade_gmdn_to_devid                        boolean;
        v_coding_mir_mfr_prd_name_gmdn_to_devid                     boolean;
        v_coding_mir_trade_model_catalog_prd_name_gmdn_to_devid     boolean;
        v_coding_mir_trade_model_catalog_gmdn_to_devid              boolean;
        v_coding_mir_trade_model_prd_name_gmdn_to_devid             boolean;
        v_coding_mir_trade_catalog_num_prd_name_gmdn_to_devid       boolean;
        v_coding_mir_trade_model_gmdn_to_devid                      boolean;
        v_coding_mir_trade_catalog_num_gmdn_to_devid                boolean;
        v_coding_mir_trade_prd_name_gmdn_to_devid                   boolean;
        v_coding_mir_model_prd_name_gmdn_to_devid                   boolean;
        v_coding_mir_model_catalog_num_gmdn_to_devid                boolean;
        v_coding_mir_catalog_num_prd_name_gmdn_to_devid             boolean;
        v_coding_mir_catalog_num_gmdn_to_devid                      boolean;
        v_coding_mir_model_gmdn_to_devid                            boolean;
        v_coding_mir_trade_gmdn_to_devid                            boolean;
        v_coding_mir_prd_name_gmdn_to_devid                         boolean;
        v_coding_mir_mfr_gmdn_to_devid                              boolean;
        v_coding_mir_gmdn_to_devid                                  boolean;

      -- Without GMDN (to PI PNV)
        v_coding_mir_all_terms_to_pi                                boolean;
        v_coding_mir_mfr_trade_model_catalog_prd_name_to_pi         boolean;
        v_coding_mir_mfr_trade_model_catalog_to_pi                  boolean;
        v_coding_mir_mfr_trade_catalog_prd_name_to_pi               boolean;
        v_coding_mir_mfr_trade_model_prd_name_to_pi                 boolean;
        v_coding_mir_mfr_trade_catalog_num_to_pi                    boolean;
        v_coding_mir_mfr_trade_model_to_pi                          boolean;
        v_coding_mir_mfr_trade_prd_name_to_pi                       boolean;
        v_coding_mir_mfr_model_catalog_num_to_pi                    boolean;
        v_coding_mir_mfr_model_prd_name_to_pi                       boolean;
        v_coding_mir_mfr_catalog_num_to_pi                          boolean;
        v_coding_mir_mfr_model_to_pi                                boolean;
        v_coding_mir_mfr_trade_to_pi                                boolean;
        v_coding_mir_mfr_prd_name_to_pi                             boolean;
        v_coding_mir_trade_model_catalog_num_prd_name_to_pi         boolean;
        v_coding_mir_trade_model_catalog_num_to_pi                  boolean;
        v_coding_mir_trade_model_prd_name_to_pi                     boolean;
        v_coding_mir_trade_model_to_pi                              boolean;
        v_coding_mir_trade_catalog_num_prd_name_to_pi               boolean;
        v_coding_mir_trade_catalog_num_to_pi                        boolean;
        v_coding_mir_trade_prd_name_to_pi                           boolean;
        v_coding_mir_model_catalog_num_to_pi                        boolean;
        v_coding_mir_catalog_num_prd_name_to_pi                     boolean;
        v_coding_mir_model_prd_name_to_pi                           boolean;
        v_coding_mir_catalog_num_to_pi                              boolean;
        v_coding_mir_model_to_pi                                    boolean;
        v_coding_mir_trade_to_pi                                    boolean;
        v_coding_mir_prd_name_to_pi                                 boolean;
        v_coding_mir_mfr_to_pi                                      boolean;

      -- Via Misspellings
        v_coding_mir_all_terms_via_misspelling                      boolean;
        v_coding_mir_mfr_trade_model_catalog_to_pi_via_misspelling  boolean;
        v_coding_mir_trade_model_catalog_to_pi_via_misspelling      boolean;

      -- Session/Report fields
        v_report_org_id                                             number := sys_context('APEX$SESSION', 'ORGENTITY_ID');   --v('APP_USER'),  -- TODO/CHECK/FIX - Need to get Session User's Org ID, fallback to ICSR Sender Org ID 
        v_report_user_id                                            varchar2(200 char) := sys_context('APEX$SESSION', 'APP_USER');       --v('APP_USER'),  -- TODO/CHECK/FIX - Need to get Session User ID

      -- Input for Report
      --v_First_Reported_Date     MAP_REPORTED_TERM.FIRST_REPORTED%TYPE;      
      --v_Report_Type             NUMBER;
      --v_Coding_Scope            NUMBER;

      -- Input (map table) fields for Device Product
        v_mfr_org_name_cleaned                                      map_reported_device.mfr_org_name_cleaned%type;
        v_trademark_name                                            map_reported_device.trademark_name%type;
        v_product_name                                              map_reported_device.product_name%type;
        v_description                                               map_reported_device.description%type;
        v_devid                                                     map_reported_device.devid%type;
        v_dev_class                                                 map_reported_device.dev_class%type;
        v_model_num                                                 map_reported_device.model_num%type;
        v_catalog_ref_num                                           map_reported_device.catalog_ref_num%type;
        v_udi_di                                                    map_reported_device.udi_di%type;
        v_udi_pi                                                    map_reported_device.udi_pi%type;
        v_udi_di_basic                                              map_reported_device.udi_di_basic%type;
        v_udi_di_unit_use                                           map_reported_device.udi_di_unit_use%type;
        v_nomenclature_system                                       map_reported_device.nomenclature_system%type;
        v_nomenclature_system_other                                 map_reported_device.nomenclature_system_other%type;
        v_nomenclature_code                                         map_reported_device.nomenclature_code%type;

      -- New key fields
        v_all_terms                                                 varchar2(4000 char);   -- For TBR Coding display

      -- Fuzzy searching
        v_top_suggestion_pix                                        number;
        v_top_suggestion_halo_code                                  varchar2(60 char);
        v_top_suggestion                                            varchar2(4000 char);
        v_top_suggestion_confidence                                 number;

      -- Result fields
        v_coded_stage                                               number := null;
        v_result_pix                                                number := null;
        v_result_halo_code                                          varchar2(60 char);
        v_count                                                     number;
    begin
        log_debug('CODE_MAP_REPORTED_DEVICE', 'BEGIN');

      -- Load config

      -- Options
        v_coding_mir_fuzzy_enabled := get_coding_preference(p_key => mir_coding.k_coding_mir_fuzzy_enabled);                                    -- Should we try any Fuzzy matching?
        v_coding_mir_copy_device_details_to_case := get_coding_preference(p_key => mir_coding.k_coding_mir_copy_device_details_to_case
        );                      -- Should Device Product details be copied back into the MIR case?
        v_coding_mir_copy_mfr_details_to_case := get_coding_preference(p_key => mir_coding.k_coding_mir_copy_mfr_details_to_case);                         -- Should Device Manufacturer details be copied back into the MIR case?

      -- Identifiers to Specific Device 1:1 in the PI
        v_coding_mir_devid_to_halo_code_direct := get_coding_preference(p_key => mir_coding.k_coding_mir_devid_to_halo_code_direct);                           -- Stage 1.11: Direct Coding by DevID[OVERRIDE] directly to specific Device (HALO_CODE) (NEW*)
        v_coding_mir_nomenclature_value_to_devid_direct := get_coding_preference(p_key => mir_coding.k_coding_mir_nomenclature_value_to_devid_direct
        );                  -- Stage 1.12: Direct Coding by DEVICE_NOMENCLATURE_CODE_SYSTEM[_OTHER] + DEVICE_NOMENCLATURE_VALUE directly to specific Device (Public DeVID) (NEW*)
        v_coding_mir_udi_di_to_udi_direct := get_coding_preference(p_key => mir_coding.k_coding_mir_udi_di_to_udi_direct);                                -- Stage 1.13: Direct Coding by UDI_DI to UDI (to specific Device in the PI) (NEW*)
        v_coding_mir_udi_di_basic_to_udi_direct := get_coding_preference(p_key => mir_coding.k_coding_mir_udi_di_basic_to_udi_direct)
        ;                          -- Stage 1.14: Direct Coding by UDI_DI_BASIC to UDI (to specific Device in the PI) (NEW*)
        v_coding_mir_udi_pi_to_udi_direct := get_coding_preference(p_key => mir_coding.k_coding_mir_udi_pi_to_udi_direct);                                -- Stage 1.15: Direct Coding by UDI_PI to UDI (to specific Device in the PI) (NEW*)
        v_coding_mir_udi_di_unit_use_to_udi_direct := get_coding_preference(p_key => mir_coding.k_coding_mir_udi_di_unit_use_to_udi_direct
        );                       -- Stage 1.16: Direct Coding by UDI_DI_UNIT_USE to UDI (to specific Device in the PI) (NEW*)
      --v_CODING_MIR_CATALOG_REF_NUM_TO_Catalog Num_NUM_DIRECT        := GET_CODING_PREFERENCE (p_Key => MIR_CODING.k_CODING_MIR_CATALOG_REF_NUM_TO_Catalog Num_NUM_DIRECT);       -- Stage 1.5: Direct Coding by CATALOG_REF_NUM to Catalog Num_NUM (to specific Device in the PI)  (DEL*/MOVE*)
                                                                                                                                                                          
      -- Identifiers to PI NVs                                                                                                                                            
        v_coding_mir_devid_to_halo_code := get_coding_preference(p_key => mir_coding.k_coding_mir_devid_to_halo_code);                                  -- Stage 1.21: Direct Coding by DevID[OVERRIDE] directly to specific Device (HALO_CODE) (NEW*)
        v_coding_mir_nomenclature_value_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_nomenclature_value_to_devid
        );                         -- Stage 1.22: Direct Coding by DEVICE_NOMENCLATURE_CODE_SYSTEM[_OTHER] + DEVICE_NOMENCLATURE_VALUE directly to specific Device (Public DeVID) (NEW*)
        v_coding_mir_udi_di_to_udi := get_coding_preference(p_key => mir_coding.k_coding_mir_udi_di_to_udi);                                       -- Stage 1.23: Direct Coding by UDI_DI to UDI (to specific Device in the PI)
        v_coding_mir_udi_di_basic_to_udi := get_coding_preference(p_key => mir_coding.k_coding_mir_udi_di_basic_to_udi);                                 -- Stage 1.24: Direct Coding by UDI_DI_BASIC to UDI (to specific Device in the PI)
        v_coding_mir_udi_pi_to_udi := get_coding_preference(p_key => mir_coding.k_coding_mir_udi_pi_to_udi);                                       -- Stage 1.25: Direct Coding by UDI_PI to UDI (to specific Device in the PI)
        v_coding_mir_udi_di_unit_use_to_udi := get_coding_preference(p_key => mir_coding.k_coding_mir_udi_di_unit_use_to_udi);                              -- Stage 1.26: Direct Coding by UDI_DI_UNIT_USE to UDI (to specific Device in the PI)
      --v_CODING_MIR_CATALOG_REF_NUM_TO_Catalog Num_NUM               := GET_CODING_PREFERENCE (p_Key => MIR_CODING.k_CODING_MIR_CATALOG_REF_NUM_TO_Catalog Num_NUM);              -- Stage 1.27: Direct Coding by CATALOG_REF_NUM to Catalog Num_NUM (to specific Device in the PI)  (DEL*/MOVE*)

      -- Terms to Specific Device 1:1 in the PI
        v_coding_mir_mfr_trade_model_catalog_prd_name_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_trade_model_catalog_prd_name_gmdn_to_devid
        );   -- Stage 2.01: Coding by Manufacturer + Trademark + Model + Catalog Num + Prd Name + GMDN (to specific Device) (NEW*)
        v_coding_mir_mfr_trade_model_catalog_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_trade_model_catalog_gmdn_to_devid
        );            -- Stage 2.02: Coding by Manufacturer + Trademark + Model + Catalog Num + GMDN (to specific Device) (NEW*)
        v_coding_mir_mfr_trade_catalog_prd_name_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_trade_catalog_prd_name_gmdn_to_devid
        );         -- Stage 2.03: Coding by Manufacturer + Trademark + Catalog Num + Prd Name + GMDN (to specific Device) (NEW*)
        v_coding_mir_mfr_trade_model_prd_name_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_trade_model_prd_name_gmdn_to_devid
        );           -- Stage 2.04: Coding by Manufacturer + Trademark + Model + Prd Name + GMDN (to specific Device) (NEW*)
        v_coding_mir_mfr_trade_catalog_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_trade_catalog_gmdn_to_devid
        );                  -- Stage 2.05: Coding by Manufacturer + Trademark + Catalog Num + GMDN (to specific Device) (NEW*)
        v_coding_mir_mfr_trade_model_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_trade_model_gmdn_to_devid
        );                    -- Stage 2.06: Coding by Manufacturer + Trademark + GMDN (to specific Device)
        v_coding_mir_mfr_trade_prd_name_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_trade_prd_name_gmdn_to_devid
        );                 -- Stage 2.07: Coding by Manufacturer + Trademark + Model + GMDN (to specific Device) (NEW*)
        v_coding_mir_mfr_model_catalog_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_model_catalog_gmdn_to_devid
        );                  -- Stage 2.08: Coding by Manufacturer + Model + Catalog Num + GMDN (to specific Device) (NEW*)
        v_coding_mir_mfr_model_prd_name_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_model_prd_name_gmdn_to_devid
        );                 -- Stage 2.09: Coding by Manufacturer + Model + Prd Name + GMDN (to specific Device) (NEW*)
        v_coding_mir_mfr_catalog_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_catalog_gmdn_to_devid);                        -- Stage 2.10: Coding by Manufacturer + Catalog Num + GMDN (to specific Device) (NEW*)
        v_coding_mir_mfr_model_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_model_gmdn_to_devid);                          -- Stage 2.11: Coding by Manufacturer + Model + GMDN (to specific Device)
        v_coding_mir_mfr_trade_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_trade_gmdn_to_devid);                          -- Stage 2.12: Coding by Manufacturer + GMDN (to specific Device)
        v_coding_mir_mfr_prd_name_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_prd_name_gmdn_to_devid)
        ;                       -- Stage 2.13: Coding by Manufacturer + Prd Name + GMDN (to specific Device) (NEW*)
        v_coding_mir_trade_model_catalog_prd_name_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_trade_model_catalog_prd_name_gmdn_to_devid
        );       -- Stage 2.14: Coding by Trademark + Model + Catalog Num + Prd Name + GMDN (to specific Device) (NEW*)
        v_coding_mir_trade_model_catalog_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_trade_model_catalog_gmdn_to_devid
        );                -- Stage 2.15: Coding by Trademark + Model + Catalog Num + GMDN (to specific Device) (NEW*)
        v_coding_mir_trade_model_prd_name_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_trade_model_prd_name_gmdn_to_devid
        );               -- Stage 2.16: Coding by Trademark + Model + Prd Name + GMDN (to specific Device) (NEW*)
        v_coding_mir_trade_catalog_num_prd_name_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_trade_catalog_num_prd_name_gmdn_to_devid
        );         -- Stage 2.17: Coding by Trademark + Catalog Num + Prd Name + GMDN (to specific Device) (NEW*)
        v_coding_mir_trade_model_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_trade_model_gmdn_to_devid);                        -- Stage 2.18: Coding by Trademark + Model + GMDN (to specific Device) (NEW*)
        v_coding_mir_trade_catalog_num_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_trade_catalog_num_gmdn_to_devid
        );                  -- Stage 2.19: Coding by Trademark + Catalog Num + GMDN (to specific Device) (NEW*)
        v_coding_mir_trade_prd_name_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_trade_prd_name_gmdn_to_devid
        );                     -- Stage 2.20: Coding by Trademark + Prd Name + GMDN (to specific Device) (NEW*)
        v_coding_mir_model_prd_name_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_model_prd_name_gmdn_to_devid
        );                     -- Stage 2.21: Coding by Model + Prd Name + GMDN (to specific Device) (NEW*)
        v_coding_mir_model_catalog_num_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_model_catalog_num_gmdn_to_devid
        );                  -- Stage 2.22: Coding by Model + Catalog Num + GMDN (to specific Device) (NEW*)
        v_coding_mir_catalog_num_prd_name_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_catalog_num_prd_name_gmdn_to_devid
        );               -- Stage 2.23: Coding by Catalog Num + Prd Name + GMDN (to specific Device) (NEW*)
        v_coding_mir_catalog_num_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_catalog_num_gmdn_to_devid);                        -- Stage 2.24: Coding by Catalog Num + GMDN (to specific Device) (NEW*)
        v_coding_mir_model_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_model_gmdn_to_devid);                              -- Stage 2.25: Coding by Model + GMDN (to specific Device) (NEW*)
        v_coding_mir_trade_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_trade_gmdn_to_devid);                              -- Stage 2.26: Coding by Trademark + GMDN (to specific Device) (NEW*)
        v_coding_mir_prd_name_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_prd_name_gmdn_to_devid);                           -- Stage 2.27: Coding by Prd Name + GMDN (to specific Device) (NEW*)
        v_coding_mir_mfr_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_gmdn_to_devid);                                -- Stage 2.28: Coding by Manufacturer + GMDN (to specific Device)
        v_coding_mir_gmdn_to_devid := get_coding_preference(p_key => mir_coding.k_coding_mir_gmdn_to_devid);                                    -- Stage 2.29: Coding by GMDN (to specific Device) (NEW*)

      -- Without GMDN (to PI PNV)
        v_coding_mir_all_terms_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_all_terms_to_pi);                                  -- Stage 3: Coding by All Terms (NEW*)
        v_coding_mir_mfr_trade_model_catalog_prd_name_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_trade_model_catalog_prd_name_to_pi
        );           -- Stage 3.01: Coding by Manufacturer + Trademark + Model + Catalog Num + Prd Name (NEW*)
        v_coding_mir_mfr_trade_model_catalog_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_trade_model_catalog_to_pi
        );                    -- Stage 3.02: Coding by Manufacturer + Trademark + Model + Catalog Num
        v_coding_mir_mfr_trade_catalog_prd_name_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_trade_catalog_prd_name_to_pi
        );                 -- Stage 3.03: Coding by Manufacturer + Trademark + Catalog Num + Prd Name (NEW*)
        v_coding_mir_mfr_trade_model_prd_name_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_trade_model_prd_name_to_pi
        );                   -- Stage 3.04: Coding by Manufacturer + Trademark + Model + Prd Name (NEW*)
        v_coding_mir_mfr_trade_catalog_num_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_trade_catalog_num_to_pi
        );                      -- Stage 3.05: Coding by Manufacturer + Trademark + Catalog Num (NEW*)
        v_coding_mir_mfr_trade_model_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_trade_model_to_pi);                            -- Stage 3.06: Coding by Manufacturer + Trademark + Model
        v_coding_mir_mfr_trade_prd_name_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_trade_prd_name_to_pi);                         -- Stage 3.07: Coding by Manufacturer + Trademark + Prd Name (NEW*)
        v_coding_mir_mfr_model_catalog_num_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_model_catalog_num_to_pi
        );                      -- Stage 3.08: Coding by Manufacturer + Model + Catalog Num (NEW*)
        v_coding_mir_mfr_model_prd_name_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_model_prd_name_to_pi);                         -- Stage 3.09: Coding by Manufacturer + Model + Prd Name (NEW*)
        v_coding_mir_mfr_catalog_num_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_catalog_num_to_pi);                            -- Stage 3.10: Coding by Manufacturer + Catalog Num (NEW*)
        v_coding_mir_mfr_model_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_model_to_pi);                                  -- Stage 3.11: Coding by Manufacturer + Model Name
        v_coding_mir_mfr_trade_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_trade_to_pi);                                  -- Stage 3.12: Coding by Manufacturer + Trademark
        v_coding_mir_mfr_prd_name_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_prd_name_to_pi);                               -- Stage 3.13: Coding by Manufacturer + Prd Name (NEW*)
        v_coding_mir_trade_model_catalog_num_prd_name_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_trade_model_catalog_num_prd_name_to_pi
        );           -- Stage 3.14: Coding by Trademark + Model + Catalog Num + Prd Name (NEW*)
        v_coding_mir_trade_model_catalog_num_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_trade_model_catalog_num_to_pi
        );                    -- Stage 3.15: Coding by Trademark + Model + Catalog Num
        v_coding_mir_trade_model_prd_name_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_trade_model_prd_name_to_pi)
        ;                       -- Stage 3.16: Coding by Trademark + Model + Prd Name (NEW*)
        v_coding_mir_trade_model_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_trade_model_to_pi);                                -- Stage 3.17: Coding by Trademark + Model
        v_coding_mir_trade_catalog_num_prd_name_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_trade_catalog_num_prd_name_to_pi
        );                 -- Stage 3.18: Coding by Trademark + Catalog Num + Prd Name (NEW*)
        v_coding_mir_trade_catalog_num_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_trade_catalog_num_to_pi);                          -- Stage 3.19: Coding by Trademark + Catalog Num (NEW*)
        v_coding_mir_trade_prd_name_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_trade_prd_name_to_pi);                             -- Stage 3.20: Coding by Trademark + Prd Name (NEW*)
        v_coding_mir_model_catalog_num_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_model_catalog_num_to_pi);                          -- Stage 3.21: Coding by Model + Catalog Num (NEW*)
        v_coding_mir_catalog_num_prd_name_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_catalog_num_prd_name_to_pi)
        ;                       -- Stage 3.22: Coding by Catalog Num + Prd Name (NEW*)
        v_coding_mir_model_prd_name_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_model_prd_name_to_pi);                             -- Stage 3.23: Coding by Model + Prd Name (NEW*)
        v_coding_mir_catalog_num_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_catalog_num_to_pi);                                -- Stage 3.24: Coding by Catalog Num (NEW*)
        v_coding_mir_model_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_model_to_pi);                                      -- Stage 3.25: Coding by Model
        v_coding_mir_trade_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_trade_to_pi);                                      -- Stage 3.26: Coding by Trademark
        v_coding_mir_prd_name_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_prd_name_to_pi);                                   -- Stage 3.27: Coding by Prd Name
        v_coding_mir_mfr_to_pi := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_to_pi);                                        -- Stage 3.28: Coding by Manufacturer (NEW*)

      -- Via Misspellings
        v_coding_mir_all_terms_via_misspelling := get_coding_preference(p_key => mir_coding.k_coding_mir_all_terms_via_misspelling);                        -- Stage 4.1: Coding by Manufacturer + Trademark + Model + Catalog Num + Prd Name + GMDN (to specific Device) (NEW*)
        v_coding_mir_mfr_trade_model_catalog_to_pi_via_misspelling := get_coding_preference(p_key => mir_coding.k_coding_mir_mfr_trade_model_catalog_to_pi_via_misspelling
        );    -- Stage 4.21: Coding by Manufacturer + Trademark + Model + Catalog Num + Prd Name + GMDN (to specific Device)
        v_coding_mir_trade_model_catalog_to_pi_via_misspelling := get_coding_preference(p_key => mir_coding.k_coding_mir_trade_model_catalog_to_pi_via_misspelling
        );        -- Stage 4.22: Coding by Manufacturer + Trademark + Model + Catalog Num + Prd Name + GMDN (to specific Device)

      -- Get Input fields for coding
        select
            mfr_org_name_cleaned,
            trademark_name,
            product_name,
            description,
            devid,
            dev_class,
            model_num,
            catalog_ref_num,
            udi_di,
            udi_pi,
            udi_di_basic,
            udi_di_unit_use,
            nomenclature_system,
            nomenclature_system_other,
            nomenclature_code,
            all_terms,
            top_suggestion
        into
            v_mfr_org_name_cleaned,
            v_trademark_name,
            v_product_name,
            v_description,
            v_devid,
            v_dev_class,
            v_model_num,
            v_catalog_ref_num,
            v_udi_di,
            v_udi_pi,
            v_udi_di_basic,
            v_udi_di_unit_use,
            v_nomenclature_system,
            v_nomenclature_system_other,
            v_nomenclature_code,
            v_all_terms,
            v_top_suggestion
        from
            map_reported_device m
        where
            m.map_reported_device_id = p_map_reported_device_id;   -- Single

      -- Log start
        log_debug('CODE_MAP_REPORTED_DEVICE', 'BEGIN Reported Device map input fields:  ALL_TERMS="'
                                              || v_all_terms
                                              || '"');
        log_debug('CODE_MAP_REPORTED_DEVICE', 'BEGIN Reported Device map input fields:  TOP_SUGGESTION="'
                                              || v_top_suggestion
                                              || '"');

      -- Uncode the map first
        log_debug('CODE_MAP_REPORTED_DEVICE',
                  'Uncoding Map '
                  || to_char(p_map_reported_device_id)
                  || '...');
        update map_reported_device tgt
        set
            tgt.mpd_pi_id = null
        where
            tgt.map_reported_device_id = p_map_reported_device_id;   -- Single
        commit;

		-- *********** DIRECT TO MPD_DEVICE --> MPD_PI (Specific Device) ***********

      --   These direct stages mean that they look up the Device Product directly in the MPD_DEVICE table first.
      --   If they match exactly 1 distinct Device Product, then this unique product is looked up in the PI as the 1:1 Specific Device NVT.

      --   Stage 1.11: Coding by DevID[OVERRIDE] directly to specific Device (HALO_CODE)
      --   Stage 1.12: Coding by DEVICE_NOMENCLATURE_CODE_SYSTEM[_OTHER] + DEVICE_NOMENCLATURE_VALUE directly to specific Device (Public DeVID)
      --   Stage 1.13: Coding by UDI_DI to UDI direct (to specific Device)
      --   Stage 1.14: Coding by UDI_DI_BASIC to UDI direct (to specific Device)
      --   Stage 1.15: Coding by UDI_PI to UDI direct (to specific Device)
      --   Stage 1.16: Coding by UDI_DI_UNIT_USE to UDI direct (to specific Device)      
      
      -- Stage 1.11: Coding by DevID[OVERRIDE] directly to specific Device (HALO_CODE)
        if
            v_result_pix is null
            and v_coding_mir_devid_to_halo_code_direct
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #1.11/19: Coding by [HALO_CODE] DevID (to specific Device)...');
            begin
                select /*+ ORDERED */
                    max(pi.mpd_pi_id) mpd_pi_id,
                    1.11              coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_device         d on m.devid = d.halo_code
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi on ( ( d.halo_code = pi.halo_code )
                                        and ( pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                        and ( pi.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and nvl(pi.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 1.12: Coding by DEVICE_NOMENCLATURE_CODE_SYSTEM[_OTHER] + DEVICE_NOMENCLATURE_VALUE directly to specific Device (Public DeVID)
        if
            v_result_pix is null
            and v_coding_mir_nomenclature_value_to_devid_direct
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #1.12/19: Coding by DEVICE_NOMENCLATURE_CODE_SYSTEM + DEVICE_NOMENCLATURE_VALUE directly to specific Device (public DeVID) (to specific Device)...'
            );
            begin
                select /*+ ORDERED */
                    max(pi.mpd_pi_id) mpd_pi_id,
                    1.12              coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_device_devid   did on ( ( nvl(m.nomenclature_system, m.nomenclature_system_other) = upper(did.device_nomenclature_code_system
                    ) )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join mpd_device         d on did.mpd_device_id = d.mpd_device_id
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi on ( ( d.halo_code = pi.halo_code )
                                        and ( pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                        and ( pi.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and nvl(pi.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 1.13: Coding by UDI_DI [or UDI_OVERRIDE] to UDI direct (to specific Device)
        if
            v_result_pix is null
            and v_coding_mir_udi_di_to_udi_direct
        then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #1.13: Coding by UDI_DI to UDI direct (to specific Device)...');
            begin
                select /*+ ORDERED */
                    max(pi.mpd_pi_id) mpd_pi_id,
                    1.13              coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_device         d on m.udi_di = d.udi
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi on ( ( d.halo_code = pi.halo_code )
                                        and ( pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                        and ( pi.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.udi_di is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 1.14: Coding by UDI_DI_BASIC to UDI direct (to specific Device)
        if
            v_result_pix is null
            and v_coding_mir_udi_di_basic_to_udi_direct
        then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #1.14: Coding by UDI_DI_BASIC to UDI direct (to specific Device)...');
            begin
                select /*+ ORDERED */
                    max(pi.mpd_pi_id) mpd_pi_id,
                    1.14              coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_device         d on m.udi_di_basic = d.udi
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi on ( ( d.halo_code = pi.halo_code )
                                        and ( pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                        and ( pi.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.udi_di_basic is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 1.15: Coding by UDI_PI to UDI direct (to specific Device)
        if
            v_result_pix is null
            and v_coding_mir_udi_pi_to_udi_direct
        then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #1.15: Coding by UDI_PI to UDI direct (to specific Device)...');
            begin
                select /*+ ORDERED */
                   --M.MAP_REPORTED_DEVICE_ID,
                    max(pi.mpd_pi_id) mpd_pi_id,
                    1.15              coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_device         d on m.udi_pi = d.udi
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi on ( ( d.halo_code = pi.halo_code )
                                        and ( pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                        and ( pi.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.udi_pi is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 1.16: Coding by UDI_DI_UNIT_USE to UDI direct (to specific Device)
        if
            v_result_pix is null
            and v_coding_mir_udi_di_unit_use_to_udi_direct
        then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #1.16: Coding by UDI_DI_UNIT_USE to UDI direct (to specific Device)...');
            begin
                select /*+ ORDERED */
                   --M.MAP_REPORTED_DEVICE_ID,
                    max(pi.mpd_pi_id) mpd_pi_id,
                    1.16              coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_device         d on m.udi_di_unit_use = d.udi
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi on ( ( d.halo_code = pi.halo_code )
                                        and ( pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                        and ( pi.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.udi_di_unit_use is not null
                    and pi.nullified_date is null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 1.17: Coding by CATALOG_REF_NUM [or CATALOG_REF_NUM_OVERRIDE] to LISTING_NUM direct (to specific Device)
        if
            v_result_pix is null
            and v_coding_mir_catalog_num_to_catalog_num_direct
        then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #1.17: Coding by CATALOG_REF_NUM to CATALOG_REF_NUM direct (to specific Device)...'
            );
            begin
                select /*+ ORDERED */
                   --M.MAP_REPORTED_DEVICE_ID,
                    max(pi.mpd_pi_id) mpd_pi_id,
                    1.17              coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_device         d on m.catalog_ref_num = d.listing_num
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi on ( ( d.halo_code = pi.halo_code )
                                        and ( pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                        and ( pi.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.catalog_ref_num is not null
                    and pi.nullified_date is null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 1.18: Coding by MODEL_NUM [or MODEL_NUM_OVERRIDE] to MODEL_NUM direct (to specific Device)
        if
            v_result_pix is null
            and v_coding_mir_model_num_to_model_num_direct
        then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #1.18: Coding by MODEL_NUM to MODEL_NUM direct (to specific Device)...');
            begin
                select /*+ ORDERED */
                   --M.MAP_REPORTED_DEVICE_ID,
                    max(pi.mpd_pi_id) mpd_pi_id,
                    1.18              coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_device         d on m.model_num = d.model_num
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi on ( ( d.halo_code = pi.halo_code )
                                        and ( pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                        and ( pi.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.model_num is not null
                    and pi.nullified_date is null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 1.19: Coding by TRADEMARK_NAME [or TRADEMARK_NAME_OVERRIDE] to TRADEMARK_NAME direct (to specific Device)
        if
            v_result_pix is null
            and v_coding_mir_model_num_to_model_num_direct
        then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #1.19: Coding by TRADEMARK_NAME to TRADEMARK_NAME direct (to specific Device)...'
            );
            begin
                select /*+ ORDERED */
                   --M.MAP_REPORTED_DEVICE_ID,
                    max(pi.mpd_pi_id) mpd_pi_id,
                    1.19              coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_device         d on m.trademark_name = d.trademark_name
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi on ( ( d.halo_code = pi.halo_code )
                                        and ( pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                        and ( pi.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.trademark_name is not null
                    and pi.nullified_date is null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 1.20: Coding by PRODUCT_NAME [or PRODUCT_NAME_OVERRIDE] to PRODUCT_NAME direct (to specific Device)
        if
            v_result_pix is null
            and v_coding_mir_prd_name_to_prd_name_direct
        then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #1.20: Coding by PRODUCT_NAME to PRODUCT_NAME direct (to specific Device)...'
            );
            begin
                select /*+ ORDERED */
                   --M.MAP_REPORTED_DEVICE_ID,
                    max(pi.mpd_pi_id) mpd_pi_id,
                    1.20              coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join gom_process_master gpm on ( ( m.product_name = gpm.master_title )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_device         d on ( ( d.master_id = gpm.master_id )
                                           and ( d.revision = gpm.revision ) )
                    join mpd_pi             pi on ( ( d.halo_code = pi.halo_code )
                                        and ( pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                        and ( pi.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.product_name is not null
                    and pi.nullified_date is null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

		-- *********** IDENTIFIERS AS PRODUCT NAME VARIATIONS ***********

      -- Stage 1.22: Coding by DevID to DEVICE_NOMENCLATURE_CODE_SYSTEM + DEVICE_NOMENCLATURE_VALUE (public DevID)
		-- Stage 1.23: Coding by UDI_DI to UDI
		-- Stage 1.24: Coding by UDI_DI_BASIC to UDI
		-- Stage 1.25: Coding by UDI_PI to UDI
		-- Stage 1.26: Coding by UDI_DI_UNIT_USE to UDI

      --   k_PI_NVT_PR_DEV_DEVID_ID            CONSTANT NUMBER := 280;    k_PI_NVT_PR_DEV_DEVID_CODE            CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_DEVID';
      --   k_PI_NVT_PR_DEV_MFR_TRADE_UDI_ID    CONSTANT NUMBER := 275;    k_PI_NVT_PR_DEV_MFR_TRADE_UDI_CODE    CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MFR_TRADE_UDI';
      --   k_PI_NVT_PR_DEV_MFR_UDI_ID          CONSTANT NUMBER := 265;    k_PI_NVT_PR_DEV_MFR_UDI_CODE          CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MFR_UDI';
      --   k_PI_NVT_PR_DEV_MFR_Catalog Num_ID      CONSTANT NUMBER := 255;    k_PI_NVT_PR_DEV_MFR_Catalog Num_CODE      CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_MFR_Catalog Num';
      --   k_PI_NVT_PR_DEV_TRADE_UDI_ID        CONSTANT NUMBER := 270;    k_PI_NVT_PR_DEV_TRADE_UDI_CODE        CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_TRADE_UDI';
      --   k_PI_NVT_PR_DEV_UDI_ID              CONSTANT NUMBER := 260;    k_PI_NVT_PR_DEV_UDI_CODE              CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_UDI';
      --   k_PI_NVT_PR_DEV_Catalog Num_ID          CONSTANT NUMBER := 250;    k_PI_NVT_PR_DEV_Catalog Num_CODE          CONSTANT VARCHAR2(50 CHAR) := 'PRN_DEV_Catalog Num';

      -- Stage 1.21: Coding by DevID[OVERRIDE]
        if
            v_result_pix is null
            and v_coding_mir_devid_to_halo_code
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #1.21: Coding by [HALO_CODE] to the PI...');
            begin
                select /*+ ORDERED */
                    max(pi.mpd_pi_id) mpd_pi_id,
                    1.21              coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi pi on ( ( m.devid = pi.halo_code )
                                        and ( pi.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.devid is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 1.22: Coding by DEVICE_NOMENCLATURE_CODE_SYSTEM[_OTHER] + DEVICE_NOMENCLATURE_VALUE to Public DevID on the PI
        if
            v_result_pix is null
            and v_coding_mir_nomenclature_value_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #1.22/19: Coding by DEVICE_NOMENCLATURE_CODE_SYSTEM + DEVICE_NOMENCLATURE_VALUE to Public DeVID on the PI...'
            );
            begin
                select /*+ ORDERED */
                    max(pi.mpd_pi_id) mpd_pi_id,
                    1.22              coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi pi on ( ( m.devid = pi.product_name_variation_display )
                                        and ( pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                        and ( pi.nullified_date is null ) )  -- DL: CHECK IF THIS WILL MATCH.  THINK IT NEEDS TO GO THROUGH MPD_DEVICE_DEVID.
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.devid is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 1.23: Coding by UDI_DI to UDI on the PI
        if
            v_result_pix is null
            and v_coding_mir_udi_di_to_udi
        then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #1.23: Coding by UDI_DI to UDI...');
            begin
                select /*+ ORDERED */
                    max(pi.mpd_pi_id) mpd_pi_id,
                    1.23              coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi pi on ( ( m.udi_di = pi.product_name_variation_display )
                                        and ( pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_dev_pn_udi_id )
                                        and ( pi.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.udi_di is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 1.24: Coding by UDI_DI_BASIC to UDI on the PI
        if
            v_result_pix is null
            and v_coding_mir_udi_di_basic_to_udi
        then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #1.24: Coding by UDI_DI_BASIC to UDI...');
            begin
                select /*+ ORDERED */
                    max(pi.mpd_pi_id) mpd_pi_id,
                    1.24              coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi pi on ( ( m.udi_di_basic = pi.product_name_variation_display )
                                        and ( pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_dev_pn_udi_id )
                                        and ( pi.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.udi_di_basic is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 1.25: Coding by UDI_PI to UDI
        if
            v_result_pix is null
            and v_coding_mir_udi_pi_to_udi
        then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #1.25: Coding by UDI_PI to UDI...');
            begin
                select /*+ ORDERED */
                   --M.MAP_REPORTED_DEVICE_ID,
                    max(pi.mpd_pi_id) mpd_pi_id,
                    1.25              coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi pi on ( ( m.udi_pi = pi.product_name_variation_display )
                                        and ( pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_dev_pn_udi_id )
                                        and ( pi.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.udi_pi is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- Stage 1.26: Coding by UDI_DI_UNIT_USE to UDI
        if
            v_result_pix is null
            and v_coding_mir_udi_di_unit_use_to_udi
        then
            log_debug('CODE_MAP_REPORTED_DEVICE', 'Stage #1.16: Coding by UDI_DI_UNIT_USE to UDI direct (to specific Device)...');
            begin
                select /*+ ORDERED */
                   --M.MAP_REPORTED_DEVICE_ID,
                    max(pi.mpd_pi_id) mpd_pi_id,
                    1.26              coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi pi on ( ( m.udi_di_unit_use = pi.product_name_variation_display )
                                        and ( pi.name_variation_type_id = mpd_pi_sp.k_pi_nvt_dev_pn_udi_id )
                                        and ( pi.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.udi_di_unit_use is not null
                    and pi.nullified_date is null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- TODO: Stage 2.1: Coding by DevID to DEVICE_NOMENCLATURE_CODE_SYSTEM + DEVICE_NOMENCLATURE_VALUE (public DevID)

      -- TODO: Combinations with UDI fields? 
      -- TODO: Manufacturer + Trade + UDI (to PI k_PI_NVT_PR_DEV_MFR_TRADE_UDI_ID)
      -- TODO: Manufacturer + UDI (to PI k_PI_NVT_PR_DEV_MFR_UDI_ID)
      -- TODO: Trade + UDI (to PI k_PI_NVT_PR_DEV_TRADE_UDI_ID)
      -- These are: Trade + UDI (to PI k_PI_NVT_DEV_PN_UDI_ID)

      -- ************ TERMS WITH GMDN (to specific Device in PI) ************

      --   01 Manufacturer + Trademark + Model + GMDN
      --   02 Manufacturer + Model + GMDN
      --   03 Manufacturer + Trademark + GMDN
      --   04 Manufacturer + GMDN
      --   05 Trademark + Model + GMDN
      --   06 Model + GMDN
      --   07 Trademark + GMDN
      --   08 GMDN

      -- 60 Stage 3: Coding ALL_TERMS + GMDN (to specific Device in PI)
      -- (ALL_TERMS = Manufacturer + Trademark + Model + Catalog Num)
        if
            v_result_pix is null
            and v_coding_mir_all_terms_gmdn_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3/19: Coding by All Terms + GMDN (to specific Device...');
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3                  coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.all_terms = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.trademark_name is not null
                    and m.model_num is not null
                    and m.catalog_ref_num is not null
                    and m.product_name is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 01 Stage 3.01: Coding by Manufacturer + Trade + Model + Catalog Num + Product name + GMDN (to specific Device in PI)
      -- The Full Daddy.  The Full Monty.  All the fields!
        if
            v_result_pix is null
            and v_coding_mir_mfr_trade_model_catalog_prd_name_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.01/19: Coding by Manufacturer + Trademark + Model + Catalog Num + Product Name + GMDN (to specific Device...'
            );
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.01               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.mfr_org_name_cleaned
                                          || ' '
                                          || m.trademark_name
                                          || ' '
                                          || m.model_num
                                          || ' '
                                          || m.catalog_ref_num
                                          || ' '
                                          || m.product_name = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.mfr_org_name_cleaned is not null
                    and m.trademark_name is not null
                    and m.model_num is not null
                    and m.catalog_ref_num is not null
                    and m.product_name is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 02 Stage 3.02: Coding by Manufacturer + Trade + Model + Catalog Num + GMDN (to specific Device in PI)
      -- Abstract Product Name
        if
            v_result_pix is null
            and v_coding_mir_mfr_trade_model_catalog_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.02/19: Coding by Manufacturer + Trademark + Model + Catalog Num + GMDN (to specific Device...'
            );
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.02               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.mfr_org_name_cleaned
                                          || ' '
                                          || m.trademark_name
                                          || ' '
                                          || m.model_num
                                          || ' '
                                          || m.catalog_ref_num = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.mfr_org_name_cleaned is not null
                    and m.trademark_name is not null
                    and m.model_num is not null
                    and m.catalog_ref_num is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 03 Stage 3.03: Coding by Manufacturer + Trade + Catalog Num + Product Name + GMDN (to specific Device in PI)
      -- Abstract Model
        if
            v_result_pix is null
            and v_coding_mir_mfr_trade_catalog_prd_name_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.03/19: Coding by Manufacturer + Trademark + Catalog Num + Product Name + GMDN (to specific Device...'
            );
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.03               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.mfr_org_name_cleaned
                                          || ' '
                                          || m.trademark_name
                                          || ' '
                                          || m.catalog_ref_num
                                          || ' '
                                          || m.product_name = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.mfr_org_name_cleaned is not null
                    and m.trademark_name is not null
                    and m.catalog_ref_num is not null
                    and m.product_name is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 04 Stage 3.04: Coding by Manufacturer + Trade + Model + Product Name + GMDN (to specific Device in PI)
      -- Abstract Catalog Num
        if
            v_result_pix is null
            and v_coding_mir_mfr_trade_model_prd_name_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.04/19: Coding by Manufacturer + Trademark + Model + Product Name + GMDN (to specific Device...'
            );
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.04               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.mfr_org_name_cleaned
                                          || ' '
                                          || m.trademark_name
                                          || ' '
                                          || m.model_num
                                          || ' '
                                          || m.product_name = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.mfr_org_name_cleaned is not null
                    and m.trademark_name is not null
                    and m.model_num is not null
                    and m.product_name is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 05 Stage 3.05: Coding by Manufacturer + Trade + Catalog Num + GMDN (to specific Device in PI)
      -- Abstract Model + Product Name
        if
            v_result_pix is null
            and v_coding_mir_mfr_trade_catalog_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.05/19: Coding by Manufacturer + Trademark + Catalog Num + GMDN (to specific Device...'
            );
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.05               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.mfr_org_name_cleaned
                                          || ' '
                                          || m.trademark_name
                                          || ' '
                                          || m.catalog_ref_num = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.mfr_org_name_cleaned is not null
                    and m.trademark_name is not null
                    and m.catalog_ref_num is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 06 Stage 3.06: Coding by Manufacturer + Trade + Model + GMDN (to specific Device in PI)
      -- Abstract Catalog Num + Product Name
        if
            v_result_pix is null
            and v_coding_mir_mfr_trade_model_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.06/19: Coding by Manufacturer + Trademark + Model + GMDN (to specific Device...'
            );
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.06               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.mfr_org_name_cleaned
                                          || ' '
                                          || m.trademark_name
                                          || ' '
                                          || m.model_num = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.mfr_org_name_cleaned is not null
                    and m.trademark_name is not null
                    and m.model_num is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 07 Stage 3.07: Coding by Manufacturer + Trade + Product + GMDN (to specific Device in PI)
      -- Abstract Model + Catalog Num
        if
            v_result_pix is null
            and v_coding_mir_mfr_trade_prd_name_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.07/19: Coding by Manufacturer + Trademark + Product Name + GMDN (to specific Device...'
            );
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.07               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.mfr_org_name_cleaned
                                          || ' '
                                          || m.trademark_name
                                          || ' '
                                          || m.product_name = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.mfr_org_name_cleaned is not null
                    and m.trademark_name is not null
                    and m.product_name is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 08 Stage 3.08: Coding by Manufacturer + Model + Catalog Num + GMDN (to specific Device in PI)
      -- Abstract Trademark + Product Name
        if
            v_result_pix is null
            and v_coding_mir_mfr_model_catalog_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.08/19: Coding by Manufacturer + Model + Catalog Num + GMDN (to specific Device...'
            );
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.08               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.mfr_org_name_cleaned
                                          || ' '
                                          || m.model_num
                                          || ' '
                                          || m.catalog_ref_num = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.mfr_org_name_cleaned is not null
                    and m.model_num is not null
                    and m.catalog_ref_num is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 09 Stage 3.09: Coding by Manufacturer + Model + Product Name + GMDN (to specific Device in PI)
      -- Abstract Trademark + Catalog Num
        if
            v_result_pix is null
            and v_coding_mir_mfr_model_prd_name_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.09/19: Coding by Manufacturer + Model + Product Name + GMDN (to specific Device...'
            );
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.09               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.mfr_org_name_cleaned
                                          || ' '
                                          || m.model_num
                                          || ' '
                                          || m.product_name = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.mfr_org_name_cleaned is not null
                    and m.model_num is not null
                    and m.product_name is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 10 Stage 3.10: Coding by Manufacturer + Catalog Num + GMDN (to specific Device)
      -- Abstract Trademark + Product Name + Model
        if
            v_result_pix is null
            and v_coding_mir_mfr_catalog_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.10/19: Coding by Manufacturer + Catalog Num + GMDN (to specific Device)...'
            );
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.10               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.mfr_org_name_cleaned
                                          || ' '
                                          || m.catalog_ref_num = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.mfr_org_name_cleaned is not null
                    and m.catalog_ref_num is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 11 Stage 3.2: Coding by Manufacturer + Model + GMDN (to specific Device)
      -- Abstract Trademark + Product Name + Catalolg Num
        if
            v_result_pix is null
            and v_coding_mir_mfr_model_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.11/19: Coding by Manufacturer + Model + GMDN (to specific Device)...');
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.11               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.mfr_org_name_cleaned
                                          || ' '
                                          || m.model_num = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.mfr_org_name_cleaned is not null
                    and m.model_num is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 12 Stage 3.3: Coding by Manufacturer + Trademark + GMDN --> PI
      -- Abstract Model + Product Name + Catalog Num
        if
            v_result_pix is null
            and v_coding_mir_mfr_trade_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.12/19: Coding by Manufacturer + Trademark + GMDN (to specific Device)...')
            ;
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.12               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.mfr_org_name_cleaned
                                          || ' '
                                          || m.trademark_name = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.mfr_org_name_cleaned is not null
                    and m.trademark_name is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 13 Stage 3.3: Coding by Manufacturer + Product Name + GMDN --> PI
      -- Abstract Trademark + Model + Catalog Num
        if
            v_result_pix is null
            and v_coding_mir_mfr_prd_name_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.13/19: Coding by Manufacturer + Product Name + GMDN (to specific Device)...'
            );
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.13               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.mfr_org_name_cleaned
                                          || ' '
                                          || m.product_name = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.mfr_org_name_cleaned is not null
                    and m.product_name is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- MANUFACTURER DROPPED FROM HERE, UNTIL 28

      -- 14 Stage 3.5: Coding by Trade + Model + Catalog Num + Product Name + GMDN (to specific Device in PI)
      -- Full Daddy minus Manufacturer.
        if
            v_result_pix is null
            and v_coding_mir_trade_model_catalog_prd_name_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.14/19: Coding by Trademark + Model + Catalog Num + Product Name + GMDN (to specific Device)...'
            );
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.14               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.trademark_name
                                          || ' '
                                          || m.model_num
                                          || ' '
                                          || m.catalog_ref_num
                                          || ' '
                                          || m.product_name = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.trademark_name is not null
                    and m.model_num is not null
                    and m.catalog_ref_num is not null
                    and m.product_name is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 15 Stage 3.5: Coding by Trade + Model + Catalog + GMDN (to specific Device in PI)
      -- Abstract Manufacturer + Product Name
        if
            v_result_pix is null
            and v_coding_mir_trade_model_catalog_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.15/19: Coding by Trademark + Model + Catalog Num + GMDN (to specific Device)...'
            );
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.15               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.trademark_name
                                          || ' '
                                          || m.model_num
                                          || ' '
                                          || m.catalog_ref_num = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.trademark_name is not null
                    and m.model_num is not null
                    and m.catalog_ref_num is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 16 Stage 3.5: Coding by Trade + Model + Product Name + GMDN (to specific Device in PI)
      -- Abstract Manufacturer + Catalog Num
        if
            v_result_pix is null
            and v_coding_mir_trade_model_prd_name_gmdn_to_devid
        then   -- DL: FIX!
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.16/19: Coding by Trademark + Model + Product Name + GMDN (to specific Device)...'
            );
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.16               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.trademark_name
                                          || ' '
                                          || m.model_num
                                          || ' '
                                          || m.product_name = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.trademark_name is not null
                    and m.model_num is not null
                    and m.product_name is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 17 Stage 3.5: Coding by Trade + Catalog Num + Product Name + GMDN (to specific Device in PI)
      -- Abstract Manufacturer + Model
        if
            v_result_pix is null
            and v_coding_mir_trade_catalog_num_prd_name_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.17/19: Coding by Trademark + Catalog Num + Product Name + GMDN (to specific Device)...'
            );
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.17               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.trademark_name
                                          || ' '
                                          || m.catalog_ref_num
                                          || ' '
                                          || m.product_name = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.trademark_name is not null
                    and m.catalog_ref_num is not null
                    and m.product_name is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 18 Stage 3.5: Coding by Trade + Model + GMDN (to specific Device in PI)
      -- Abstract Manufacturer + Catalog Num + Product Name
        if
            v_result_pix is null
            and v_coding_mir_trade_model_gmdn_to_devid
        then   -- DL: FIX!
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.18/19: Coding by Trademark + Model + GMDN (to specific Device)...');
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.18               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.trademark_name
                                          || ' '
                                          || m.model_num = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.trademark_name is not null
                    and m.model_num is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 19 Stage 3.5: Coding by Trade + Catalog Num + GMDN (to specific Device in PI)
      -- Abstract Manufacturer + Model + Product Name
        if
            v_result_pix is null
            and v_coding_mir_trade_catalog_num_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.19/19: Coding by Trademark + Catalog Num + GMDN (to specific Device)...');
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.19               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.trademark_name
                                          || ' '
                                          || m.catalog_ref_num = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.trademark_name is not null
                    and m.catalog_ref_num is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 20 Stage 3.5: Coding by Trade + Product Name + GMDN (to specific Device in PI)
      -- Abstract Manufacturer + Model + Catalog Num
        if
            v_result_pix is null
            and v_coding_mir_trade_prd_name_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.20/19: Coding by Trademark + Product Name + GMDN (to specific Device)...')
            ;
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.20               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.trademark_name
                                          || ' '
                                          || m.product_name = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.trademark_name is not null
                    and m.product_name is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 21 Stage 3.5: Coding by Model + Product Name + GMDN (to specific Device in PI)
      -- Abstract Manufacturer + Trademark + Catalog Num
        if
            v_result_pix is null
            and v_coding_mir_model_prd_name_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.21/19: Coding by Model + Product Name + GMDN (to specific Device)...');
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.21               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.model_num
                                          || ' '
                                          || m.product_name = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.model_num is not null
                    and m.product_name is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 22 Stage 3.5: Coding by Model + Catalog Num + GMDN (to specific Device in PI)
      -- Abstract Manufacturer + Trademark + Product Name
        if
            v_result_pix is null
            and v_coding_mir_model_catalog_num_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.22/19: Coding by Model + Catalog Num + GMDN (to specific Device)...');
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.22               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.model_num
                                          || ' '
                                          || m.catalog_ref_num = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.model_num is not null
                    and m.catalog_ref_num is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 23 Stage 3.5: Coding by Catalog Num + Product Name + GMDN (to specific Device in PI)
      -- Abstract Manufacturer + Trademark + Model
        if
            v_result_pix is null
            and v_coding_mir_catalog_num_prd_name_gmdn_to_devid
        then   -- DL: FIX!
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.23/19: Coding by Catalog Num + Product Name + GMDN (to specific Device)...'
            );
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.23               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.catalog_ref_num
                                          || ' '
                                          || m.product_name = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.catalog_ref_num is not null
                    and m.product_name is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 24 Stage 3.5: Coding by Catalog Num + GMDN (to specific Device in PI)
      -- Abstract Manufacturer + Trademark + Model + Product Name
        if
            v_result_pix is null
            and v_coding_mir_catalog_num_gmdn_to_devid
        then   -- DL: FIX!
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.24/19: Coding by Catalog Num + GMDN (to specific Device)...');
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.24               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.catalog_ref_num = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.catalog_ref_num is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 25 Stage 3.5: Coding by Model + GMDN (to specific Device in PI)
      -- Abstract Manufacturer + Trademark + Product Name + Catalog Num
        if
            v_result_pix is null
            and v_coding_mir_model_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.25/19: Coding by Model + GMDN (to specific Device)...');
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.25               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.model_num = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.model_num is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 26 Stage 3.5: Coding by Trademark + GMDN (to specific Device in PI)
      -- Abstract Manufacturer + Model + Catalog Num + Product Name
        if
            v_result_pix is null
            and v_coding_mir_trade_gmdn_to_devid
        then   -- DL: FIX!
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.26/19: Coding by Trademark + GMDN (to specific Device)...');
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.26               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.trademark_name = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.trademark_name is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 27 Stage 3.5: Coding by Product Name + GMDN (to specific Device in PI)
      -- Abstract Manufacturer + Trademark + Model + Catalog Num
        if
            v_result_pix is null
            and v_coding_mir_prd_name_gmdn_to_devid
        then   -- DL: FIX!
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.27/19: Coding by Product Name + GMDN (to specific Device)...');
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.27               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.product_name = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.product_name is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 28 Stage 3.4: Coding by Manufacturer + GMDN --> PI
      -- Correct to include Manufacturer for this step only
      -- Abstract Trademark Model + Catalog Num + Product Name
        if
            v_result_pix is null
            and v_coding_mir_mfr_gmdn_to_devid
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.28/19: Coding by Manufacturer + GMDN (to specific Device)...');
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.28               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
                    join mpd_pi             pi on ( ( m.mfr_org_name_cleaned = pi.product_name_variation )
                                        and ( pi.nullified_date is null ) )  -- DL: TODO - ELIMINATE!
                    join mpd_pi_link_device l on ( ( m.mpd_pi_id = l.mpd_pi_id )
                                                   and ( l.nullified_date is null ) )
                    join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                    join mpd_device_devid   did on ( ( d.mpd_device_id = did.mpd_device_id )
                                                   and ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                                                   , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and m.mfr_org_name_cleaned is not null
                    and did.device_nomenclature_value is not null
                    and nvl(pi.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

      -- 29 Stage 3.8: Coding by GMDN only (to specific Device in PI)
      -- Abstract Manufacturer + Trademark + Model + Catalog Num + Product Name
        if
            v_result_pix is null
            and v_coding_mir_gmdn_to_devid
        then   -- DL: FIX!
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #3.29/19: Coding by GMDN only (to specific Device...');
            begin
                select /*+ ORDERED */
                    max(pi2.mpd_pi_id) mpd_pi_id,
                    3.29               coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                         map_reported_device m
            --JOIN   MPD_PI PI ON ((M.TRADEMARK_NAME = PI.PRODUCT_NAME_VARIATION) AND (PI.NULLIFIED_DATE IS NULL))  -- DL: FIX - ELIMINATE!
            --JOIN   MPD_PI_LINK_DEVICE L ON ((M.MPD_PI_ID = L.MPD_PI_ID) AND (L.NULLIFIED_DATE IS NULL))
                    join mpd_device_devid   did on ( ( coalesce(m.nomenclature_system_other, m.nomenclature_system, 'GMDN') = nvl(did.device_nomenclature_code_system
                    , 'GMDN') )
                                                   and ( m.nomenclature_code = upper(did.device_nomenclature_value) ) )
                    join mpd_device         d on ( did.mpd_device_id = d.mpd_device_id )
                    join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                     and ( d.revision = gpm.revision )
                                                     and ( gpm.current_revision = 1 )
                                                     and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                    join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                         and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id )
                                         and ( pi2.nullified_date is null ) )
                where
                        m.map_reported_device_id = p_map_reported_device_id   -- Single
                    and did.device_nomenclature_value is not null
            --AND    NVL(PI.SUPPRESS_CODING_FLAG, 0) = 0
                    and nvl(d.suppress_coding_flag, 0) = 0
                    and nvl(gpm.master_deactivated, 0) = 0
                group by
                    m.map_reported_device_id
                having count(1) = 1
                       and max(pi2.mpd_pi_id) is not null;

            exception
                when others then
                    null;
            end;

        end if;

		-- ************ No GMDN (to PI) ************

      -- WITH MANUFACTURER

      -- 60 Stage 4: Coding ALL TERMS --> PI
      -- (ALL_TERMS = Manufacturer + Trademark + Model + Catalog Num)
        if
            v_result_pix is null
            and v_coding_mir_all_terms_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4/19: Coding All Terms to most specific Product Name Variation...');
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                            m.map_reported_device_id,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                      -- Handle duplicates
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( m.all_terms = nvl(pi.product_name_variation_display, pi.product_name_variation
                            ) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.all_terms is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                            and pi.mpd_pi_id is not null
                        group by
                            m.map_reported_device_id
--                  DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID),
--                                                     k.k_PRODUCT_TYPE_DEVICE_ID, 1,
--                                                     k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2,
--                                                     k.k_PRODUCT_TYPE_MEDICINE_ID, 3,
--                                                     k.k_PRODUCT_TYPE_UNKNOWN_ID, 4,
--                                                     PI.PRODUCT_TYPE_ID),     -- PRODUCT_TYPE_ID
--                  NVL(LK.LK_MPD_TERM_TYPE_CODING_SCOPE, k.k_TT_STANDARD_ID)   -- TERM_TYPE_ID
--                  PI.NAME_VARIATION_TYPE_ID DESC,                             -- NAME_VARIATION_TYPE_ID
--                  LENGTH(MIN(PRODUCT_NAME_VARIATION_DISPLAY)) DESC            -- PRODUCT_NAME_VARIATION_DISPLAY
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 31 Stage 4: Coding by Manufacturer + Trademark + Model + Catalog Num + Product Name --> PI
      -- Full Daddy
        if
            v_result_pix is null
            and v_coding_mir_mfr_trade_model_catalog_prd_name_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.01/19: Coding by Manufacturer + Trademark + Model + Catalog Num + Product Name to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.01 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.mfr_org_name_cleaned
                                                                        || ' '
                                                                        || m.trademark_name
                                                                        || ' '
                                                                        || m.model_num
                                                                        || ' '
                                                                        || m.catalog_ref_num
                                                                        || ' '
                                                                        || m.product_name, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.mfr_org_name_cleaned
                                                    || ' '
                                                    || m.trademark_name
                                                    || ' '
                                                    || m.model_num
                                                    || ' '
                                                    || m.catalog_ref_num
                                                    || ' '
                                                    || m.product_name, '\s+', ' ')) is not null
                            and m.mfr_org_name_cleaned is not null
                            and m.trademark_name is not null
                            and m.model_num is not null
                            and m.catalog_ref_num is not null
                            and m.product_name is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 32 Stage 4: Coding by Manufacturer + Trademark + Model + Catalog Num --> PI
      -- Abstract Product Name + GMDN
        if
            v_result_pix is null
            and v_coding_mir_mfr_trade_model_catalog_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.02/19: Coding by Manufacturer + Trademark + Model + Catalog Num to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.02 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.mfr_org_name_cleaned
                                                                        || ' '
                                                                        || m.trademark_name
                                                                        || ' '
                                                                        || m.model_num
                                                                        || ' '
                                                                        || m.catalog_ref_num, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.mfr_org_name_cleaned
                                                    || ' '
                                                    || m.trademark_name
                                                    || ' '
                                                    || m.model_num
                                                    || ' '
                                                    || m.catalog_ref_num, '\s+', ' ')) is not null
                            and m.mfr_org_name_cleaned is not null
                            and m.trademark_name is not null
                            and m.model_num is not null
                            and m.catalog_ref_num is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 33 Stage 4.03: Coding by Manufacturer + Trademark + Catalog Num + Product Name --> PI
      -- Abstract Model + GMDN
        if
            v_result_pix is null
            and v_coding_mir_mfr_trade_catalog_prd_name_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.03/19: Coding by Manufacturer + Trademark + Catalog Num + Product Name to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.03 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.mfr_org_name_cleaned
                                                                        || ' '
                                                                        || m.trademark_name
                                                                        || ' '
                                                                        || m.catalog_ref_num
                                                                        || ' '
                                                                        || m.product_name, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.mfr_org_name_cleaned
                                                    || ' '
                                                    || m.trademark_name
                                                    || ' '
                                                    || m.catalog_ref_num
                                                    || ' '
                                                    || m.product_name, '\s+', ' ')) is not null
                            and m.mfr_org_name_cleaned is not null
                            and m.trademark_name is not null
                            and m.catalog_ref_num is not null
                            and m.product_name is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 34 Stage 4.04: Coding by Manufacturer + Trademark + Model + Product Name --> PI
      -- Abstract Catalog Num + GMDN
        if
            v_result_pix is null
            and v_coding_mir_mfr_trade_model_prd_name_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.04/19: Coding by Manufacturer + Trademark + Model + Product Name to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.04 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.mfr_org_name_cleaned
                                                                        || ' '
                                                                        || m.trademark_name
                                                                        || ' '
                                                                        || m.model_num
                                                                        || ' '
                                                                        || m.product_name, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.mfr_org_name_cleaned
                                                    || ' '
                                                    || m.trademark_name
                                                    || ' '
                                                    || m.model_num
                                                    || ' '
                                                    || m.product_name, '\s+', ' ')) is not null
                            and m.mfr_org_name_cleaned is not null
                            and m.trademark_name is not null
                            and m.model_num is not null
                            and m.product_name is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 35 Stage 4.05: Coding by Manufacturer + Trademark + Catalog Num --> PI
      -- Abstract Model + Product Name + GMDN
        if
            v_result_pix is null
            and v_coding_mir_mfr_trade_catalog_num_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.05/19: Coding by Manufacturer + Trademark + Catalog Num to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.05 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.mfr_org_name_cleaned
                                                                        || ' '
                                                                        || m.trademark_name
                                                                        || ' '
                                                                        || m.catalog_ref_num, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.mfr_org_name_cleaned
                                                    || ' '
                                                    || m.trademark_name
                                                    || ' '
                                                    || m.catalog_ref_num, '\s+', ' ')) is not null
                            and m.mfr_org_name_cleaned is not null
                            and m.trademark_name is not null
                            and m.catalog_ref_num is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 36 Stage 4.06: Coding by Manufacturer + Trade + Model --> PI
      -- Abstract Catalog Num + Product Name + GMDN
        if
            v_result_pix is null
            and v_coding_mir_mfr_trade_model_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.06/19: Coding by Manufacturer + Trademark + Model to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.06 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.mfr_org_name_cleaned
                                                                        || ' '
                                                                        || m.trademark_name
                                                                        || ' '
                                                                        || m.model_num, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and trim(regexp_replace(m.mfr_org_name_cleaned
                                                    || ' '
                                                    || m.trademark_name
                                                    || ' '
                                                    || m.model_num, '\s+', ' ')) is not null
                            and m.mpd_pi_id is null
                            and m.mfr_org_name_cleaned is not null
                            and m.trademark_name is not null
                            and m.model_num is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 37 Stage 4.07: Coding by Manufacturer + Trademark + Product Name --> PI
      -- Abstract Model + Catalog Num + GMDN
        if
            v_result_pix is null
            and v_coding_mir_mfr_trade_prd_name_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.07/19: Coding by Manufacturer + Trademark + Product Name to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.mfr_org_name_cleaned
                                                                        || ' '
                                                                        || m.trademark_name
                                                                        || ' '
                                                                        || m.product_name, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.mfr_org_name_cleaned
                                                    || ' '
                                                    || m.trademark_name
                                                    || ' '
                                                    || m.product_name, '\s+', ' ')) is not null
                            and m.mfr_org_name_cleaned is not null
                            and m.trademark_name is not null
                            and m.product_name is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 38 Stage 4.08: Coding by Manufacturer + Model + Catalog Num --> PI
      -- Abstract Trademark + Product Name + GMDN
        if
            v_result_pix is null
            and v_coding_mir_mfr_model_catalog_num_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.08/19: Coding by Manufacturer + Model + Catalog Num to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.08 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.mfr_org_name_cleaned
                                                                        || ' '
                                                                        || m.model_num
                                                                        || ' '
                                                                        || m.catalog_ref_num, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.mfr_org_name_cleaned
                                                    || ' '
                                                    || m.model_num
                                                    || ' '
                                                    || m.catalog_ref_num, '\s+', ' ')) is not null
                            and m.mfr_org_name_cleaned is not null
                            and m.model_num is not null
                            and m.catalog_ref_num is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 39 Stage 4.09: Coding by Manufacturer + Model + Product Name --> PI
      -- Abstract Trademark + Catalog Num + GMDN
        if
            v_result_pix is null
            and v_coding_mir_mfr_model_prd_name_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.09/19: Coding by Manufacturer + Model + Product Name to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.09 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.mfr_org_name_cleaned
                                                                        || ' '
                                                                        || m.model_num
                                                                        || ' '
                                                                        || m.product_name, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.mfr_org_name_cleaned
                                                    || ' '
                                                    || m.model_num
                                                    || ' '
                                                    || m.product_name, '\s+', ' ')) is not null
                            and m.mfr_org_name_cleaned is not null
                            and m.model_num is not null
                            and m.product_name is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 40 Stage 4.10: Coding by Manufacturer + Catalog Num --> PI
      -- Abstract Trademark + Model + Product Name + GMDN
        if
            v_result_pix is null
            and v_coding_mir_mfr_catalog_num_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.10/19: Coding by Manufacturer + Catalog Num to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.10 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.mfr_org_name_cleaned
                                                                        || ' '
                                                                        || m.catalog_ref_num, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.mfr_org_name_cleaned
                                                    || ' '
                                                    || m.catalog_ref_num, '\s+', ' ')) is not null
                            and m.mfr_org_name_cleaned is not null
                            and m.catalog_ref_num is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 41 Stage 4.11: Coding by Manufacturer + Model --> PI
      -- Abstract Trademark + Catalog Num + Product Name + GMDN
        if
            v_result_pix is null
            and v_coding_mir_mfr_model_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.11/19: Coding by Manufacturer + Model to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.11 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.mfr_org_name_cleaned
                                                                        || ' '
                                                                        || m.model_num, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.mfr_org_name_cleaned
                                                    || ' '
                                                    || m.model_num, '\s+', ' ')) is not null
                            and m.mfr_org_name_cleaned is not null
                            and m.model_num is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 42 Stage 4.12/19: Coding by Manufacturer + Trademark --> PI
      -- Abstract Model + Catalog Num + Product Name + GMDN
        if
            v_result_pix is null
            and v_coding_mir_mfr_trade_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.12/19: Coding by Manufacturer + Trademark to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.12 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.mfr_org_name_cleaned
                                                                        || ' '
                                                                        || m.trademark_name, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.mfr_org_name_cleaned
                                                    || ' '
                                                    || m.trademark_name, '\s+', ' ')) is not null
                            and m.mfr_org_name_cleaned is not null
                            and m.trademark_name is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 43 Stage 4.13/19: Coding by Manufacturer + Product Name --> PI
      -- Abstract Trademark + Model + Catalog Num + GMDN
        if
            v_result_pix is null
            and v_coding_mir_mfr_prd_name_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.13/19: Coding by Manufacturer + Product Name to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.13 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.mfr_org_name_cleaned
                                                                        || ' '
                                                                        || m.product_name, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.mfr_org_name_cleaned
                                                    || ' '
                                                    || m.product_name, '\s+', ' ')) is not null
                            and m.mfr_org_name_cleaned is not null
                            and m.product_name is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- NO MANUFACTURER FROM HERE UNTIL 58

      -- 44 Stage 4.14: Coding by Trademark + Model + Catalog + Product Name --> PI
      -- Full Daddy without Manufacturer + GMDN
        if
            v_result_pix is null
            and v_coding_mir_trade_model_catalog_num_prd_name_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.14/19: Coding by Trademark + Model + Catalog Num + Product Name to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.14 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.trademark_name
                                                                        || ' '
                                                                        || m.model_num
                                                                        || ' '
                                                                        || m.catalog_ref_num
                                                                        || ' '
                                                                        || m.product_name, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and trim(regexp_replace(m.trademark_name
                                                    || ' '
                                                    || m.model_num
                                                    || ' '
                                                    || m.catalog_ref_num
                                                    || ' '
                                                    || m.product_name, '\s+', ' ')) is not null
                            and m.mpd_pi_id is null
                            and m.trademark_name is not null
                            and m.model_num is not null
                            and m.catalog_ref_num is not null
                            and m.product_name is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 45 Stage 4.15: Coding by Trademark + Model + Catalog Num --> PI
      -- Abstract Manufacturer + Product Name + GMDN
        if
            v_result_pix is null
            and v_coding_mir_trade_model_catalog_num_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.15/19: Coding by Trademark + Model + Catalog Num to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.15 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.trademark_name
                                                                        || ' '
                                                                        || m.model_num
                                                                        || ' '
                                                                        || m.catalog_ref_num, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and trim(regexp_replace(m.trademark_name
                                                    || ' '
                                                    || m.model_num
                                                    || ' '
                                                    || m.catalog_ref_num, '\s+', ' ')) is not null
                            and m.mpd_pi_id is null
                            and m.trademark_name is not null
                            and m.model_num is not null
                            and m.catalog_ref_num is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 46 Stage 4.16: Coding by Trademark + Model + Product Name --> PI
      -- Abstract Manufacturer + Catalog Num + GMDN
        if
            v_result_pix is null
            and v_coding_mir_trade_model_prd_name_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.16/19: Coding by Trademark + Model + Product Name to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.16 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.trademark_name
                                                                        || ' '
                                                                        || m.model_num
                                                                        || ' '
                                                                        || m.product_name, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.trademark_name
                                                    || ' '
                                                    || m.model_num
                                                    || ' '
                                                    || m.product_name, '\s+', ' ')) is not null
                            and m.trademark_name is not null
                            and m.model_num is not null
                            and m.product_name is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 47 Stage 4.17: Coding by Trade + Model --> PI
      -- Abstract Manufacturer + Catalog Num + Product Name + GMDN
        if
            v_result_pix is null
            and v_coding_mir_trade_model_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.17/19: Coding by Trademark + Model to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.17 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.trademark_name
                                                                        || ' '
                                                                        || m.model_num, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.trademark_name
                                                    || ' '
                                                    || m.model_num, '\s+', ' ')) is not null
                            and m.trademark_name is not null
                            and m.model_num is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 48 Stage 4.18: Coding by Trademark + Catalog Num + Product Name --> PI
      -- Abstract Manufacturer + Model + GMDN
        if
            v_result_pix is null
            and v_coding_mir_trade_catalog_num_prd_name_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.18/19: Coding by Trademark + Catalog Num + Product Name to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.18 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.trademark_name
                                                                        || ' '
                                                                        || m.catalog_ref_num
                                                                        || ' '
                                                                        || m.product_name, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.trademark_name
                                                    || ' '
                                                    || m.catalog_ref_num
                                                    || ' '
                                                    || m.product_name, '\s+', ' ')) is not null
                            and m.trademark_name is not null
                            and m.catalog_ref_num is not null
                            and m.product_name is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 49 Stage 4.19: Coding by Trademark + Catalog Num --> PI
      -- Abstract Manufacturer + Model + Product Name + GMDN
        if
            v_result_pix is null
            and v_coding_mir_trade_catalog_num_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.19/19: Coding by Trademark + Catalog Num to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.19 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.trademark_name
                                                                        || ' '
                                                                        || m.catalog_ref_num, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.trademark_name
                                                    || ' '
                                                    || m.catalog_ref_num, '\s+', ' ')) is not null
                            and m.trademark_name is not null
                            and m.catalog_ref_num is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 50 Stage 4.20: Coding by Trademark + Product Name --> PI
      -- Abstract Manufacturer + Model + Catalog Num + GMDN
        if
            v_result_pix is null
            and v_coding_mir_trade_prd_name_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.20/19: Coding by Trademark + Product Name to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.20 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.trademark_name
                                                                        || ' '
                                                                        || m.product_name, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.trademark_name
                                                    || ' '
                                                    || m.product_name, '\s+', ' ')) is not null
                            and m.trademark_name is not null
                            and m.product_name is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- NO Trademark UNTIL 56

      -- 51 Stage 4.21: Coding by Model + Catalog Num --> PI
      -- Abstract Manufacturer + Trademark + Product Name + GMDN
        if
            v_result_pix is null
            and v_coding_mir_trade_model_catalog_num_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.21/19: Coding by Model + Catalog Num to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.21 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.model_num
                                                                        || ' '
                                                                        || m.catalog_ref_num, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.model_num
                                                    || ' '
                                                    || m.catalog_ref_num, '\s+', ' ')) is not null
                            and m.model_num is not null
                            and m.catalog_ref_num is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 52 Stage 4.22: Coding by Catalog + Product Name --> PI
      -- Abstract Manufacturer + Trademark + Product Name + GMDN
        if
            v_result_pix is null
            and v_coding_mir_catalog_num_prd_name_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.22/19: Coding by Catalog Num + Product Name to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.22 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.catalog_ref_num
                                                                        || ' '
                                                                        || m.product_name, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.catalog_ref_num
                                                    || ' '
                                                    || m.product_name, '\s+', ' ')) is not null
                            and m.catalog_ref_num is not null
                            and m.product_name is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 53 Stage 4.23: Coding by Model + Product Name --> PI
      -- Abstract Manufacturer + Trademark + Catalog Num + GMDN
        if
            v_result_pix is null
            and v_coding_mir_model_prd_name_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.23/19: Coding by Model + Product Name to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.23 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.model_num
                                                                        || ' '
                                                                        || m.product_name, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                                                                        , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.trademark_name
                                                    || ' '
                                                    || m.model_num
                                                    || ' '
                                                    || m.product_name, '\s+', ' ')) is not null
                            and m.model_num is not null
                            and m.product_name is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 54 Stage 2.24: Coding by Catalog Num only (CATALOG_REF_NUM to Catalog Num_NUM) in the PI
      -- Abstract Manufacturer + Trademark + Model + Product Name + GMDN
        if
            v_result_pix is null
            and v_coding_mir_catalog_num_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.24/19: Coding by Catalog Num to most specific Product Name Variation...');
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.24 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.catalog_ref_num, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                            , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.catalog_ref_num, '\s+', ' ')) is not null
                            and m.catalog_ref_num is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 55 Stage 4.25: Coding by Model --> PI
      -- Abstract Manufacturer + Trademark + Catalog + Product Name + GMDN
        if
            v_result_pix is null
            and v_coding_mir_model_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.25/19: Coding by Model to most specific Product Name Variation...');
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.25 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.model_num, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                            , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.model_num, '\s+', ' ')) is not null
                            and m.model_num is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 56 Stage 4.26: Coding by Trademark --> PI
      -- Abstract Manufacturer + Model + Catalog Num + Product Name + GMDN
        if
            v_result_pix is null
            and v_coding_mir_trade_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.26/19: Coding by Trademark to most specific Product Name Variation...');
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.26 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.trademark_name, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                            , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.trademark_name, '\s+', ' ')) is not null
                            and m.trademark_name is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 57 Stage 4.27: Coding by Product name --> PI
      -- Abstract Manufacturer + Trademark + Model + Catalog Num + GMDN
        if
            v_result_pix is null
            and v_coding_mir_prd_name_to_pi
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.27/19: Coding by Product Name to most specific Product Name Variation...')
            ;
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.27 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.product_name, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                            , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.product_name, '\s+', ' ')) is not null
                            and m.product_name is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;
		

      -- 58 Stage 4.28/19: Coding Manufacturer only to most specific Product Name Variation
      -- Abstract Trademark + Model + Catalog Num + Product Name + GMDN
        if
            v_result_pix is null
            and v_coding_mir_mfr_to_pi
        then   -- DL: FIX
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #4.28/19: Coding by Manufacturer only to most specific Product Name Variation...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    4.28 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                      --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, k.k_PRODUCT_TYPE_UNKNOWN_ID, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                      --PI.NAME_VARIATION_TYPE_ID,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi              pi on ( ( ( trim(regexp_replace(m.mfr_org_name_cleaned, '\s+', ' ')) ) = nvl(pi.product_name_variation_display
                            , pi.product_name_variation) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.mpd_pi_id is null
                            and trim(regexp_replace(m.mfr_org_name_cleaned, '\s+', ' ')) is not null
                            and m.mfr_org_name_cleaned is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                        group by
                            m.map_reported_device_id,
                            decode(
                                nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                k.k_product_type_device_id,
                                1,
                                k.k_product_type_med_with_device_id,
                                2,
                                k.k_product_type_medicine_id,
                                3,
                                k.k_product_type_unknown_id,
                                4,
                                pi.product_type_id
                            ),
                            pi.name_variation_type_id,
                            nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- ************ VIA MISSPELLINGs ************

      -- 60 Stage 5: Coding ALL TERMS --> MISSPELLING --> PI
      -- (ALL_TERMS = Manufacturer + Trademark + Model + Catalog Num)
        if
            v_result_pix is null
            and v_coding_mir_all_terms_via_misspelling
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #5/19: Coding All Terms to most specific Product Name Variation via Misspelling...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    5 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                            m.map_reported_device_id,
                            min(pi.mpd_pi_id) mpd_pi_id,
                            count(1)          c,
                      -- Handle duplicates
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            )                 rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi_misspelling  mis on ( ( ( m.all_terms = mis.misspelling_name ) )
                                                             and ( mis.nullified_date is null ) )
                            join mpd_pi              pi on ( ( mis.standard_name = nvl(pi.product_name_variation_display, pi.product_name_variation
                            ) )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and m.all_terms is not null
                            and nvl(pi.suppress_coding_flag, 0) = 0
                            and pi.mpd_pi_id is not null
                        group by
                            m.map_reported_device_id
--                  DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID),
--                                                     k.k_PRODUCT_TYPE_DEVICE_ID, 1,
--                                                     k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2,
--                                                     k.k_PRODUCT_TYPE_MEDICINE_ID, 3,
--                                                     k.k_PRODUCT_TYPE_UNKNOWN_ID, 4,
--                                                     PI.PRODUCT_TYPE_ID),     -- PRODUCT_TYPE_ID
--                  NVL(LK.LK_MPD_TERM_TYPE_CODING_SCOPE, k.k_TT_STANDARD_ID)   -- TERM_TYPE_ID
--                  PI.NAME_VARIATION_TYPE_ID DESC,                             -- NAME_VARIATION_TYPE_ID
--                  LENGTH(MIN(PRODUCT_NAME_VARIATION_DISPLAY)) DESC            -- PRODUCT_NAME_VARIATION_DISPLAY
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;
      
      
      -- 62 Stage 5.01: Coding Manufacturer + Trademark + Model + Catalog Num to most specific Product Name Variation VIA MISSPELLING
        if
            v_result_pix is null
            and v_coding_mir_mfr_trade_model_catalog_to_pi_via_misspelling
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #5.01/19: Coding Manufacturer + Trademark + Model + Catalog Num to most specific Product Name Variation via Misspelling...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    5.01 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                            pi.mpd_pi_id,
                      -- Handle duplicates
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            ) rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi_misspelling  mis on ( ( ( trim(regexp_replace(m.mfr_org_name_cleaned
                                                                                     || ' '
                                                                                     || m.trademark_name
                                                                                     || ' '
                                                                                     || m.model_num
                                                                                     || ' '
                                                                                     || m.catalog_ref_num, '\s+', ' ')) = mis.misspelling_name
                                                                                     ) )
                                                             and ( mis.nullified_date is null ) )
                            join mpd_pi              pi on ( ( mis.standard_name = pi.product_name_variation )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and nvl(pi.product_type_id, 0) in ( 0, mpd_lookups.k_product_type_device_id, mpd_lookups.k_product_type_med_with_device_id
                            )
                            and nvl(pi.suppress_coding_flag, 0) = 0
                            and m.mpd_pi_id is null
                            and pi.mpd_pi_id is not null
                        group by
                            m.map_reported_device_id
--                  DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID),
--                                                     k.k_PRODUCT_TYPE_DEVICE_ID, 1,
--                                                     k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2,
--                                                     k.k_PRODUCT_TYPE_MEDICINE_ID, 3,
--                                                     k.k_PRODUCT_TYPE_UNKNOWN_ID, 4,
--                                                     PI.PRODUCT_TYPE_ID),     -- PRODUCT_TYPE_ID
--                  NVL(LK.LK_MPD_TERM_TYPE_CODING_SCOPE, k.k_TT_STANDARD_ID)   -- TERM_TYPE_ID
--                  PI.NAME_VARIATION_TYPE_ID DESC,                             -- NAME_VARIATION_TYPE_ID
--                  LENGTH(MIN(PRODUCT_NAME_VARIATION_DISPLAY)) DESC            -- PRODUCT_NAME_VARIATION_DISPLAY
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- 75 Stage 5.02: Coding Trademark + Model + Catalog Num to most specific Product Name Variation VIA MISSPELLING
        if
            v_result_pix is null
            and v_coding_mir_trade_model_catalog_to_pi_via_misspelling
        then
            log_info('CODE_MAP_REPORTED_DEVICE', 'Stage #5.02/19: Coding Trademark + Model + Catalog Num to most specific Product Name Variation via Misspelling...'
            );
            begin
            -- NEW PATTERN with user-defined Term Type precedence
                with k as (
                    select
                        mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                        mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                        mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                        mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                        mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                        mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                    from
                        dual
                )
                select
                    src2.mpd_pi_id,
                    5.02 coded_stage
                into
                    v_result_pix,
                    v_coded_stage
                from
                    (
                        select /*+ ORDERED */
                            m.map_reported_device_id,
                            pi.mpd_pi_id,
                      -- Handle duplicates
                            row_number()
                            over(partition by m.map_reported_device_id
                                 order by
                                     decode(
                                         nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                         k.k_product_type_device_id,
                                         1,
                                         k.k_product_type_med_with_device_id,
                                         2,
                                         k.k_product_type_medicine_id,
                                         3,
                                         k.k_product_type_unknown_id,
                                         4,
                                         pi.product_type_id
                                     ),                                           -- PRODUCT_TYPE_ID
                                     nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                     pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                     length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                            ) rn  -- Handle duplicates
                        from
                                 map_reported_device m
                            join k on ( 1 = 1 )
                            join mpd_pi_misspelling  mis on ( ( ( trim(regexp_replace(m.trademark_name
                                                                                     || ' '
                                                                                     || m.model_num
                                                                                     || ' '
                                                                                     || m.catalog_ref_num, '\s+', ' ')) = mis.misspelling_name
                                                                                     ) )
                                                             and ( mis.nullified_date is null ) )
                            join mpd_pi              pi on ( ( mis.standard_name = pi.product_name_variation )
                                                and ( pi.nullified_date is null ) )
                            left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                        where
                                m.map_reported_device_id = p_map_reported_device_id   -- Single
                            and nvl(pi.product_type_id, 0) in ( 0, mpd_lookups.k_product_type_device_id, mpd_lookups.k_product_type_med_with_device_id
                            )
                            and nvl(pi.suppress_coding_flag, 0) = 0
                            and m.mpd_pi_id is null
                            and pi.mpd_pi_id is not null
                        group by
                            m.map_reported_device_id
--                  DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID),
--                                                     k.k_PRODUCT_TYPE_DEVICE_ID, 1,
--                                                     k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2,
--                                                     k.k_PRODUCT_TYPE_MEDICINE_ID, 3,
--                                                     k.k_PRODUCT_TYPE_UNKNOWN_ID, 4,
--                                                     PI.PRODUCT_TYPE_ID),     -- PRODUCT_TYPE_ID
--                  NVL(LK.LK_MPD_TERM_TYPE_CODING_SCOPE, k.k_TT_STANDARD_ID)   -- TERM_TYPE_ID
--                  PI.NAME_VARIATION_TYPE_ID DESC,                             -- NAME_VARIATION_TYPE_ID
--                  LENGTH(MIN(PRODUCT_NAME_VARIATION_DISPLAY)) DESC            -- PRODUCT_NAME_VARIATION_DISPLAY
                        having count(1) = 1
                               and max(pi.mpd_pi_id) is not null
                    ) src2
                where
                    rn = 1;

            exception
                when others then
                    null;
            end;

        end if;

      -- ************ FUZZY MATCHING ************

      -- Fuzzy coding (last resort!)
        if
            ( v_result_pix is null )
            and v_coding_mir_fuzzy_enabled
        then
            begin
                if v_all_terms is null then
                    v_all_terms := upper(trim(v_mfr_org_name_cleaned
                                              || '|'
                                              || v_trademark_name
                                              || '|'
                                              || v_product_name
                                              || '|'
                                              || v_description
                                              || '|'
                                              || v_devid
                                              || '|'
                                              || v_dev_class
                                              || '|'
                                              || v_model_num
                                              || '|'
                                              || v_catalog_ref_num
                                              || '|'
                                              || v_udi_di
                                              || '|'
                                              || v_udi_pi
                                              || '|'
                                              || v_udi_di_basic
                                              || '|'
                                              || v_udi_di_unit_use
                                              || '|'
                                              || v_nomenclature_system
                                              || '|'
                                              || v_nomenclature_system_other
                                              || '|' || v_nomenclature_code));
                end if;

                log_debug('CODE_MAP_REPORTED_DEVICE', 'Drug Stage #6/6:  Trying Fuzzy match for All Terms=' || v_all_terms);

            -- Reset Top Suggestion
                v_top_suggestion_pix := null;
                v_top_suggestion := null;
                v_top_suggestion_confidence := null;
                v_top_suggestion_halo_code := null;

            -- Search for best match
                mpd_pi_sp.get_top_suggestion_fuzzy(
                    p_comparison_term   => replace(v_all_terms, '|', ' '),
                    p_search_term       => v_all_terms,
                    p_delimiter         => null,
                    p_product_type_grp  => 1,
                    p_coding_scope_type => 3,
                    p_user_org_id       => v_report_org_id,
                    p_out_mpd_pi_id     => v_top_suggestion_pix,
                    p_out_halo_code     => v_top_suggestion_halo_code,
                    p_out_pnv           => v_top_suggestion,
                    p_out_confidence    => v_top_suggestion_confidence
                );

                if
                    ( v_top_suggestion is not null )
                    and ( v_top_suggestion_confidence >= k_fuzzy_min_confidence )
                then
               -- Good match found
                    v_coded_stage := 6;
                    v_result_pix := v_top_suggestion_pix;
                    v_result_halo_code := v_top_suggestion_halo_code;
               --v_result           := v_Top_Suggestion;
                    log_debug('CODE_MAP_REPORTED_DEVICE',
                              'Drug Stage #6/6:  Found fuzzy match:'
                              || v_top_suggestion
                              || ' for All Terms: '
                              || v_all_terms
                              || ' (Target HALO_CODE='
                              || v_result_halo_code
                              || ', Confidence='
                              || to_char(v_top_suggestion_confidence * 100, '0.9')
                              || '%)');

                    if
                        k_fuzzy_create_misspellings
                        and ( v_top_suggestion_confidence >= k_fuzzy_misspelling_confidence )
                    then
                        log_info('CODE_MAP_REPORTED_DEVICE', 'Drug Stage #6/6:  Creating Misspelling for fuzzy match for All Terms:'
                                                             || v_all_terms
                                                             || ' pointing to: '
                                                             || v_top_suggestion);
                        product_management.create_misspelling(
                            p_term        => v_all_terms,
                            p_target_term => v_top_suggestion,
                            p_org_id      => v_report_org_id,
                            p_user        => v_report_user_id
                        );
                  -- Risk of recursive loop here
                    end if;

                else
               -- Poor Match
                    v_top_suggestion := '-';
                end if;

            exception
                when others then
                    null;
            end;
        end if;

      -- ************ FINISH UP ************

      -- Write result in Map table (even if unrecoded, as it may revert so from being earlier coded)
        if v_result_pix is not null then
            log_debug('CODE_MAP_REPORTED_DEVICE',
                      'CODED SUCCESSFULLY!  Writing result of coding, Stage='
                      || to_char(v_coded_stage)
                      || ', v_result_PIX='
                      || v_result_pix);
         -- Remove Top Suggestion if coded
            v_top_suggestion := null;
        else
            log_debug('CODE_MAP_REPORTED_DEVICE', 'COULD NOT BE CODED!  Writing result of coding; Term combination:  "'
                                                  || v_all_terms
                                                  || '" wasnt found in the end.  Suggestion may be regenerated.');
        end if;

      -- Update final result
        log_debug('CODE_MAP_REPORTED_DEVICE', 'Updating Coding map with final result...');
        update map_reported_device tgt
        set
            tgt.mpd_pi_id = v_result_pix,
            tgt.stage_coded = v_coded_stage,
            tgt.top_suggestion = nvl(v_top_suggestion, '-'),   -- A hyphen indicates we tried to find a Suggestion
            tgt.modified_date = current_timestamp
        where
            tgt.map_reported_device_id = p_map_reported_device_id;

        v_count := sql%rowcount;
        log_info('CODE_MAP_REPORTED_DEVICE',
                 'Updating Coding map with final result...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps coded!');
        commit;
        log_debug('CODE_MAP_REPORTED_DEVICE', 'END');
    exception
        when others then
         -- Log Error
            log_error('CODE_MAP_REPORTED_DEVICE',
                      'Unexpected error, exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_map_reported_device;

    function fast_code_by_misspelling (
        p_misspelling  in varchar2,
        p_recode_coded in boolean
    ) return number is

        v_term        varchar2(4000 char) := halo_db_util.clean_str_u(p_misspelling);
        v_recode      number := halo_db_util.boolean_to_number(p_recode_coded);
        v_count       number := 0;
        v_result_code number;
      --v_result_stage   NUMBER;
    begin
        log_info('FAST_CODE_BY_MISSPELLING', 'Fast Coding by Misspelling...'); 

--      -- Quick update Uncoded Drugs in Maps
--      UPDATE MAP_REPORTED_TERM TGT SET
--         (TGT.MPD_PI_ID, TGT.STAGE_CODED) =
--         (
--            -- Updated to match new coding scope and grouping strategy, but this might still be unreliable.
--            SELECT MIN(PI.MPD_PI_ID) KEEP (DENSE_RANK FIRST
--                                           ORDER BY NVL(PI.SUPPRESS_CODING_FLAG, 0),
--                                                    NVL(LK.LK_MPD_TERM_TYPE_CODING_SCOPE, MPD_LOOKUPS.k_TT_STANDARD_ID) DESC,
--                                                    PI.NAME_VARIATION_TYPE_ID DESC,
--                                                    NVL(PI.PRODUCT_TYPE_ID, MPD_PI_SP.k_PRODUCT_TYPE_MEDICINE_ID), M.MPD_PI_MISSPELLING_ID) AS MPD_PI_ID,
--                   6 AS STAGE_CODED
--            FROM   MPD_PI_MISSPELLING M
--            JOIN   MPD_PI PI ON M.STANDARD_NAME = PI.PRODUCT_NAME_VARIATION_DISPLAY
--            LEFT JOIN VW_LK_MPD_TERM_TYPE LK ON NVL(PI.TERM_TYPE_ID, MPD_LOOKUPS.k_TT_UNKNOWN_ID) = LK.LK_MPD_TERM_TYPE_ID
--            WHERE  M.MISSPELLING_NAME = v_term
--            AND    NVL(PI.PRODUCT_TYPE_ID, MPD_PI_SP.k_PRODUCT_TYPE_MEDICINE_ID) NOT IN (MPD_PI_SP.k_PRODUCT_TYPE_DEVICE_ID)
--            AND    M.NULLIFIED_DATE IS NULL
--            AND    PI.NULLIFIED_DATE IS NULL
--            AND    NVL(PI.SUPPRESS_CODING_FLAG, 0) = 0
--         )
--      WHERE COALESCE(TGT.REPORTED_DRUG_NAME, TGT.REPORTED_DRUG_NAME_CN, '-') = v_term
--      AND   ((v_recode = 0) AND (TGT.MPD_PI_ID IS NULL))
--            OR (v_recode = 1);
--      v_count := SQL%ROWCOUNT;
--      LOG_INFO ('FAST_CODE_BY_MISSPELLING', 'Fast Coding by Misspelling...   ' || v_count || ' uncoded maps updated!');
--      COMMIT;

      -- Quick update Uncoded Drugs in Maps
      -- NEW PATTERN with user-defined Term Type precedence

        merge into map_reported_device tgt
        using (
            with k as (
                select
                    mpd_lookups.f_k_product_type_unknown_id         as k_product_type_unknown_id,
                    mpd_lookups.f_k_product_type_medicine_id        as k_product_type_medicine_id,
                    mpd_lookups.f_k_product_type_device_id          as k_product_type_device_id,
                    mpd_lookups.f_k_product_type_med_with_device_id as k_product_type_med_with_device_id,
                    mpd_lookups.f_k_tt_unknown_id                   as k_tt_unknown_id,
                    mpd_lookups.f_k_tt_standard_id                  as k_tt_standard_id
                from
                    dual
            )
            select
                src2.map_reported_device_id,
                src2.mpd_pi_id,
                21 as stage_coded
            from
                (
                    select /*+ ORDERED */
                        m.map_reported_device_id,
                   --DECODE(NVL(PI.PRODUCT_TYPE_ID, k.k_PRODUCT_TYPE_UNKNOWN_ID), k.k_PRODUCT_TYPE_DEVICE_ID, 1, k.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID, 2, k.k_PRODUCT_TYPE_MEDICINE_ID, 3, 0, 4, PI.PRODUCT_TYPE_ID)   PRODUCT_TYPE_ID,
                   --PI.NAME_VARIATION_TYPE_ID,
                        min(pi.mpd_pi_id) mpd_pi_id,
                        count(1)          c,
                        row_number()
                        over(partition by m.map_reported_device_id
                             order by
                                 decode(
                                     nvl(pi.product_type_id, k.k_product_type_unknown_id),
                                     k.k_product_type_device_id,
                                     1,
                                     k.k_product_type_med_with_device_id,
                                     2,
                                     k.k_product_type_medicine_id,
                                     3,
                                     k.k_product_type_unknown_id,
                                     4,
                                     pi.product_type_id
                                 ),                                           -- PRODUCT_TYPE_ID
                                 nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id) desc,   -- TERM_TYPE_ID
                                 pi.name_variation_type_id desc,                                   -- NAME_VARIATION_TYPE_ID
                                 length(min(product_name_variation_display)) desc                  -- PRODUCT_NAME_VARIATION_DISPLAY
                        )                 rn  -- Handle duplicates
                    from
                             map_reported_device m
                        join k on ( 1 = 1 )
                        join mpd_pi_misspelling  mis on ( ( ( m.all_terms = mis.misspelling_name ) )
                                                         and ( mis.nullified_date is null ) )
                        join mpd_pi              pi on ( ( mis.standard_name = nvl(pi.product_name_variation_display, pi.product_name_variation
                        ) )
                                            and ( pi.nullified_date is null ) )
                        left join vw_lk_mpd_term_type lk on nvl(pi.term_type_id, k.k_tt_unknown_id) = lk.lk_mpd_term_type_id
                    where
                            m.all_terms = v_term
                        and m.all_terms is not null
                        and nvl(pi.suppress_coding_flag, 0) = 0
                        and m.mpd_pi_id is null
                        and ( ( ( v_recode = 0 )
                                and ( m.mpd_pi_id is null ) )
                              or ( v_recode = 1 ) )
                    group by
                        m.map_reported_device_id,
                        decode(
                            nvl(pi.product_type_id, k.k_product_type_unknown_id),
                            k.k_product_type_device_id,
                            1,
                            k.k_product_type_med_with_device_id,
                            2,
                            k.k_product_type_medicine_id,
                            3,
                            k.k_product_type_unknown_id,
                            4,
                            pi.product_type_id
                        ),
                        pi.name_variation_type_id,
                        nvl(lk.lk_mpd_term_type_coding_scope, k.k_tt_standard_id)
                    having count(1) = 1
                           and max(pi.mpd_pi_id) is not null
                ) src2
            where
                rn = 1
        ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
        when matched then update
        set tgt.mpd_pi_id = nvl(src.mpd_pi_id, tgt.mpd_pi_id),
            tgt.stage_coded = src.stage_coded,
            tgt.modified_date = current_timestamp;

        v_count := sql%rowcount;
        log_info('FAST_CODE_BY_MISSPELLING', 'Fast Coding by Misspelling...   '
                                             || v_count
                                             || ' uncoded maps updated!');
        commit;

      -- Also return the result
        return v_result_code;
    exception
        when others then
         -- Log Error
            log_error('FAST_CODE_BY_MISSPELLING',
                      'Unexpected error, exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end fast_code_by_misspelling;

    procedure lower_coding (
        p_map_reported_device_id in number
    ) is
        v_count number;
    begin

      -- Lower the level of coding to a specific Device if there is currently only 1 match
        log_info('LOWER_CODING', 'Stage V: Lower the level of coding to a specific Device if there is currently only 1 match...');
        merge into map_reported_device tgt
        using (
            select /*+ ORDERED */
                m.map_reported_device_id,
                max(pi2.mpd_pi_id) mpd_pi_id
            from
                     map_reported_device m
                join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
                join mpd_pi_link_device l on m.mpd_pi_id = l.mpd_pi_id
                join mpd_device         d on ( l.mpd_device_id = d.mpd_device_id )
                join gom_process_master gpm on ( ( d.master_id = gpm.master_id )
                                                 and ( d.revision = gpm.revision )
                                                 and ( gpm.current_revision = 1 )
                                                 and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                join mpd_pi             pi2 on ( ( d.halo_code = pi2.halo_code )
                                     and ( pi2.name_variation_type_id = mpd_pi_sp.k_pi_nvt_pr_dev_devid_id ) )
            where
                    pi.name_variation_type_id >= mpd_pi_sp.k_pi_nvt_dev_pn_id
                and pi.name_variation_type_id < mpd_pi_sp.k_pi_nvt_pr_dev_devid_id  -- Not already coded to the specific Device level
                and m.map_reported_device_id = p_map_reported_device_id   -- Single
                and pi.nullified_date is null
                and pi.product_type_id in ( mpd_lookups.k_product_type_device_id, mpd_lookups.k_product_type_med_with_device_id )
                and nvl(d.suppress_coding_flag, 0) = 0
            group by
                m.map_reported_device_id
            having
                count(1) = 1
        ) src on ( src.map_reported_device_id = tgt.map_reported_device_id )
        when matched then update
        set tgt.mpd_pi_id = src.mpd_pi_id,
            tgt.modified_date = current_timestamp
        where
            tgt.mpd_pi_id is null;

        v_count := sql%rowcount;
        log_info('LOWER_CODING',
                 'Stage V: Lower the level of coding to a specific Device if there is currently only 1 match...   '
                 || halo_db_util.format_number(v_count)
                 || ' maps lowered!');
        commit;
    exception
        when others then
         -- Log Error
            log_error('LOWER_CODING',
                      'Unexpected error, exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end lower_coding;

    procedure copy_to_case_device_info (
        p_mir_device_info_id in number
    ) is
        v_count                                  number;
        v_coding_mir_copy_device_details_to_case boolean;
        v_coding_mir_copy_mfr_details_to_case    boolean;
    begin
        log_debug('COPY_TO_CASE_DEVICE_INFO', 'BEGIN');
        v_coding_mir_copy_device_details_to_case := get_coding_preference(p_key => mir_coding.k_coding_mir_copy_device_details_to_case
        );   -- Should we copy the coded Device info Trademark/Name etc. details back to the case Device Info?
        v_coding_mir_copy_mfr_details_to_case := get_coding_preference(p_key => mir_coding.k_coding_mir_copy_mfr_details_to_case);      -- Should we copy the coded Device Manufacturer details back to the case Reporter Details?

      -- MIR XSD                                                                                         MIR DB TABLES                                                   MPD DEVICE TABLES
      --   <xsd:element name="udiDI" type="string50T" minOccurs="0" maxOccurs="1"/>                        = MIR_DEVICE_INFO.UDI_OVERRIDE? / UDI_DI                        = DEVICE_IDENTIFIER? / UDI?
      --   <xsd:element name="udiPI" type="string50T" minOccurs="0" maxOccurs="1"/>                        = MIR_DEVICE_INFO.UDI_OVERRIDE? / UDI_PI                        = UDI?
      --   <xsd:element name="udiDIBasic" type="string50T" minOccurs="0" maxOccurs="1"/>                   = MIR_DEVICE_INFO.UDI_OVERRIDE? / UDI_DI_BASIC                  = DEVICE_IDENTIFIER? / UDI?
      --   <xsd:element name="udiDIUnitUse" type="string50T" minOccurs="0" maxOccurs="1"/>                 = MIR_DEVICE_INFO.UDI_OVERRIDE? / UDI_DI_UNIT_USE               = DEVICE_IDENTIFIER? / UDI?
      --   <xsd:element name="nomenclatureSystem" type="nomenclatureSystemT" minOccurs="0" maxOccurs="1"/> = MIR_DEVICE_INFO.NOMENCLATURE_SYSTEM                           = MPD_DEVICE_DEVID.DEVICE_NOMENCLATURE_CODE_SYSTEM
      --   <xsd:element name="nomenclatureSystemOther" type="string50T" minOccurs="0"/>                    = MIR_DEVICE_INFO.NOMENCLATURE_SYSTEM_OTHER 
      --   <xsd:element name="nomenclatureCode" type="string50T" minOccurs="0" maxOccurs="1"/>             = MIR_DEVICE_INFO.NOMENCLATURE_CODE                             = MPD_DEVICE_DEVID.DEVICE_NOMENCLATURE_VALUE if MPD_DEVICE_DEVID.DEVICE_NOMENCLATURE_CODE_SYSTEM != "CT"
      --   <xsd:element name="nomenclatureCollectiveTerm" type="string200T" minOccurs="0" maxOccurs="1"/>  = MIR_DEVICE_INFO.NOMENCLATURE_CT                               = MPD_DEVICE_DEVID.DEVICE_NOMENCLATURE_VALUE if MPD_DEVICE_DEVID.DEVICE_NOMENCLATURE_CODE_SYSTEM = "CT"
      --   <xsd:element name="brandName" type="string300T" minOccurs="0" maxOccurs="1"/>                   = MIR_DEVICE_INFO.TRADEMARK_NAME_OVERRIDE / TRADEMARK_NAME      = TRADEMARK_NAME
      --   <xsd:element name="deviceDescription" type="string4000T" minOccurs="0" maxOccurs="1"/>          = MIR_DEVICE_INFO.DEV_DESCRIPTION_OVERRIDE / DEV_DESCRIPTION    = GOM_PROCESS_MASTER.MASTER_DESCRIPTION?
      --   <xsd:element name="modelNum" type="string300T" minOccurs="0"/>                                  = MIR_DEVICE_INFO.MODEL_NUM_OVERRIDE / MODEL_NUM                = MODEL_NUM
      --   <xsd:element name="catalogNum" type="string50T" minOccurs="0"/>                                 = MIR_DEVICE_INFO.CATALOG_REF_NUM_OVERRIDE / CATALOG_REF_NUM    = LISTING_NUM
      --   <xsd:element name="serialNum" type="string1000T" minOccurs="0"/>                                = MIR_DEVICE_INFO.SERIAL_NUM                                 
      --   <xsd:element name="batchNum" type="string1000T" minOccurs="0"/>                                 = MIR_DEVICE_INFO.LOT_BATCH_NUM                                 = MPD_DEVICE_BATCH.BATCH_NUM
      --   <xsd:element name="productName" type="string200T" minOccurs="0" maxOccurs="unbounded"/>         = MIR_DEVICE_INFO.PRODUCT_NAME_OVERRIDE / PRODUCT_NAME          = GOM_PROCESS_MASTER.MASTER_TITLE?

        if v_coding_mir_copy_device_details_to_case then
            log_debug('COPY_TO_CASE_DEVICE_INFO', 'Copying coded Device Product fields to MIR_DEVICE_INFO...');
            merge into mir_device_info tgt
            using (
            -- Get MIR_DEVICE_INFO to be updated
            -- and all of the new values from the Device Product
                select
                    src2.mir_device_info_id,
                    src2.halo_code,
                    src2.udi,
                    src2.trademark_name,
                    src2.model_num,
                    src2.listing_num,
                    src2.product_name,
                    src2.dev_description
                from
                    (
               -- Get maps whose PI corresponds to just 1 specific Device Product
               -- Look up the Device Product fields
                        select /*+ ORDERED */
                            di.mir_device_info_id,
                            m.map_reported_device_id,
                            pi.mpd_pi_id,
                            min(d.halo_code)            halo_code,
                            min(d.udi)                  udi,
                            min(d.trademark_name)       trademark_name,
                            min(d.model_num)            model_num,
                            min(d.listing_num)          listing_num,
                            min(gpm.master_title)       product_name,
                            min(gpm.master_description) dev_description
                        from
                                 mir_device_info di
                            join map_reported_device m on di.map_reported_device_id = m.map_reported_device_id
                            join mpd_pi              pi on m.mpd_pi_id = pi.mpd_pi_id
                            join mpd_pi_link_device  l on pi.mpd_pi_id = l.mpd_pi_id
                            join mpd_device          d on l.mpd_device_id = d.mpd_device_id
                            join gom_process_master  gpm on ( ( d.master_id = gpm.master_id )
                                                             and ( d.revision = gpm.revision )
                                                             and ( gpm.current_revision = 1 )
                                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                        where
                                di.mir_device_info_id = p_mir_device_info_id
                            and pi.nullified_date is null
                            and l.nullified_date is null
                            and pi.product_type_id in ( mpd_lookups.k_product_type_device_id, mpd_lookups.k_product_type_med_with_device_id
                            )
                            and nvl(d.suppress_coding_flag, 0) = 0
                        group by
                            di.mir_device_info_id,
                            m.map_reported_device_id,
                            pi.mpd_pi_id
                        having
                            count(1) = 1   -- Only 1 Device Product
                    ) src2
            ) src on ( src.mir_device_info_id = tgt.mir_device_info_id )
            when matched then update
            set tgt.devid_target_override = src.halo_code,
                tgt.udi_override = src.udi,
                tgt.trademark_name_override = src.trademark_name,
                tgt.model_num_override = src.model_num,
                tgt.catalog_ref_num_override = src.listing_num,
                tgt.product_name_override = src.product_name,
                tgt.dev_description_override = src.dev_description;

            v_count := sql%rowcount;
            log_info('COPY_TO_CASE_DEVICE_INFO',
                     'Copying coded Device Product fields to MIR_DEVICE_INFO...   '
                     || halo_db_util.format_number(v_count)
                     || ' reports updated!');
            commit;
        end if;

        if v_coding_mir_copy_mfr_details_to_case then
            log_debug('COPY_TO_CASE_DEVICE_INFO', 'Copying coded Device Manufacturer ID to MIR_REPORTER_DETAILS...');
            merge into mir_reporter_details tgt
            using (
            -- Get MIR_REPORTER_DETAILS to be updated
            -- and all of the new values from GOM_ORGENTITIES
                select
                    src2.mir_reporter_details_id,
                    src2.mah_org_id,
                    src2.org_name,
                    src2.parent_org_name,
                    src2.contact_first_name,
                    src2.contact_last_name,
                    src2.email_address,
                    src2.street,
                    src2.city,
                    src2.postcode,
                    src2.country,
                    src2.address,
                    src2.phone,
                    src2.phone_extension
                from
                    (
               -- Get distinct Manufacturer details for the coded Device, and copy them against the case under the Mfr. Details.
               -- Only if Device Info --> PI --> PI_LINK_DEVICE --> DEVICE --> GOM_ORGENTITIES leads to 1 distinct Organisation.
                        select /*+ ORDERED */
                            rd.mir_reporter_details_id mir_reporter_details_id,
                            max(d.mah_org_id)          mah_org_id,
                            max(o.orgentities_name)    org_name,
                            max(o.parent_id)           parent_org_name,
                            max(o.e2b_givenname)       contact_first_name,
                            max(o.e2b_familyname)      contact_last_name,
                            max(o.e2b_emailaddress)    email_address,
                            max(o.e2b_streetaddress)   street,
                            max(o.e2b_city)            city,
                            max(o.e2b_postcode)        postcode,
                            max(o.e2b_countrycode)     country,
                            max(o.orgentities_address) address,
                            max(o.e2b_tel)             phone,
                            max(o.e2b_telextension)    phone_extension
                        from
                                 mir_device_info di
                            join map_reported_device       m on di.map_reported_device_id = m.map_reported_device_id
                            join mpd_pi                    pi on m.mpd_pi_id = pi.mpd_pi_id
                            join mpd_pi_link_device        l on pi.mpd_pi_id = l.mpd_pi_id
                            join mpd_device                d on l.mpd_device_id = d.mpd_device_id
                            join gom_process_master        gpm on ( ( d.master_id = gpm.master_id )
                                                             and ( d.revision = gpm.revision )
                                                             and ( gpm.current_revision = 1 )
                                                             and ( nvl(gpm.master_deactivated, 0) = 0 ) )
                            join gom_orgentities           o on d.mah_org_id = o.orgentities_id
                                                      and o.current_revision = 1
                            join mir_contact_info_reporter cir on di.master_id = cir.master_id
                                                                  and di.revision = cir.revision
                            join mir_reporter_details      rd on cir.mir_contact_info_mfr_rep_details_id = rd.mir_reporter_details_id
                        where
                                di.mir_device_info_id = p_mir_device_info_id
                            and pi.nullified_date is null
                            and l.nullified_date is null
                            and pi.product_type_id in ( mpd_lookups.k_product_type_device_id, mpd_lookups.k_product_type_med_with_device_id
                            )
                            and nvl(d.suppress_coding_flag, 0) = 0
                            and d.mah_org_id is not null
                        group by
                            rd.mir_reporter_details_id
                        having
                            count(distinct d.mah_org_id) = 1
                    ) src2
            ) src on ( src.mir_reporter_details_id = tgt.mir_reporter_details_id )
            when matched then update
            set tgt.map_org_entities_id = src.mah_org_id,
                tgt.org_name = src.org_name,
                tgt.parent_org_name = src.parent_org_name,
                tgt.contact_first_name = src.contact_first_name,
                tgt.contact_last_name = src.contact_last_name,
                tgt.email_address = src.email_address,
                tgt.street = src.street,
                tgt.city = src.city,
                tgt.postcode = src.postcode,
                tgt.country = src.country,
                tgt.address = src.address,
                tgt.phone = src.phone,
                tgt.phone_extension = src.phone_extension;

            v_count := sql%rowcount;
            log_info('COPY_TO_CASE_DEVICE_INFO',
                     'Copying coded Device Manufacturer ID to MIR_REPORTER_DETAILS...   '
                     || halo_db_util.format_number(v_count)
                     || ' reports updated!');
            commit;
        end if;

        log_debug('COPY_TO_CASE_DEVICE_INFO', 'END');
    exception
        when others then
         -- Log Error
            log_error('COPY_TO_CASE_DEVICE_INFO',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end copy_to_case_device_info;

   -- *************************************************** INVOCATIONS ***************************************************

   -- Uncode ICSRs/MIRs/Maps which point to the specified PI
    procedure uncode_pi (
        p_mpd_pi_id in number
    ) is
        v_new_ts timestamp := current_timestamp;
        v_count  number;
    begin
        log_debug('UNCODE_PI',
                  'Uncoding Maps for PI '
                  || to_char(p_mpd_pi_id)
                  || '...');

      -- Uncode Devices
        update map_reported_device tgt
        set
            mpd_pi_id = null,
            stage_coded = - abs(stage_coded),
            modified_date = v_new_ts
        where
            tgt.mpd_pi_id = p_mpd_pi_id;

        v_count := sql%rowcount;
        log_info('UNCODE_PI',
                 'Uncoding Maps for PI '
                 || to_char(p_mpd_pi_id)
                 || '...   ...'
                 || v_count
                 || ' maps uncoded!');

    end uncode_pi;

    procedure recode_device_maps (
        p_do_term    in varchar2,
        p_do_pending in number,
        p_do_uncoded in number,
        p_do_coded   in number
    ) is

        v_do_term    varchar2(4000 char) := upper(trim(p_do_term));
        v_do_pending number := nvl(p_do_pending, 0);
        v_do_uncoded number := nvl(p_do_uncoded, 0);
        v_do_coded   number := nvl(p_do_coded, 0);
        v_count      number;
    begin
      -- Uncoded Drug Maps
        v_count := 0;
        log_debug('RECODE_DEVICE_MAPS', 'Start Batch processing of Device Map subset...');
        for c_map in (
            select
                m.map_reported_device_id
            from
                map_reported_device m
            where
                ( ( ( v_do_term is not null )
                    and ( upper(m.trademark_name) = v_do_term ) )    -- Do Specific Term
                  or ( ( v_do_term is not null )
                       and ( upper(m.product_name) = v_do_term ) )      -- Do Specific Term
                  or ( ( v_do_term is not null )
                       and ( upper(m.description) = v_do_term ) )       -- Do Specific Term
                  or ( ( v_do_term is not null )
                       and ( upper(m.model_num) = v_do_term ) )         -- Do Specific Term
                  or ( ( v_do_term is not null )
                       and ( upper(m.catalog_ref_num) = v_do_term ) )   -- Do Specific Term
                  or ( ( v_do_term is not null )
                       and ( upper(m.udi_di) = v_do_term ) )            -- Do Specific Term
                  or ( ( v_do_term is not null )
                       and ( upper(m.udi_pi) = v_do_term ) )            -- Do Specific Term
                  or ( ( v_do_term is not null )
                       and ( upper(m.udi_di_basic) = v_do_term ) )      -- Do Specific Term
                  or ( ( v_do_term is not null )
                       and ( upper(m.udi_di_unit_use) = v_do_term ) )   -- Do Specific Term
                  or ( ( v_do_pending = 1 )
                       and ( m.stage_coded < 0 ) )       -- Do Pending?
                  or ( ( v_do_uncoded = 1 )
                       and ( m.mpd_pi_id is null ) )     -- Do Uncoded?
                  or ( ( v_do_coded = 1 )
                       and ( m.mpd_pi_id is not null ) )   -- Do Coded?
                        )
            order by
                    case
                        when nvl(m.stage_coded, 0) < 0 then
                            1
                        else
                            0
                    end
                desc,   -- Pending before non-Pending
                    nvl2(m.mpd_pi_id, 1, 0),                                      -- Uncoded before coded
                    m.count_instances desc,                                       -- Do most Instances affected first
                    m.count_incidents desc                                        -- Do most Incidents affected first
        ) loop
            begin
                code_map_reported_device(p_map_reported_device_id => c_map.map_reported_device_id);
                commit;
                v_count := v_count + 1;
                log_info('RECODE_DEVICE_MAPS', 'Recoded Device Map #' || v_count);
            exception
                when others then
                    log_error('RECODE_DEVICE_MAPS',
                              'Unexpected exception whilst coding Device Map ('
                              || to_char(c_map.map_reported_device_id)
                              || '): '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());
            end;
        end loop;

        log_info('RECODE_DEVICE_MAPS',
                 'Finished Batch processing of uncoded Device Map subset!  '
                 || halo_db_util.format_number(v_count)
                 || ' maps processed!');
    end recode_device_maps;

   -- Wrapper with BOOLEANs flags
    procedure recode_device_maps (
        p_do_term    in varchar2,
        p_do_pending in boolean,
        p_do_uncoded in boolean,
        p_do_coded   in boolean
    ) is

        v_do_pending number :=
            case p_do_pending
                when true then
                    1
                else
                    0
            end;
        v_do_uncoded number :=
            case p_do_uncoded
                when true then
                    1
                else
                    0
            end;
        v_do_coded   number :=
            case p_do_coded
                when true then
                    1
                else
                    0
            end;
    begin
        recode_device_maps(
            p_do_term    => p_do_term,
            p_do_pending => v_do_pending,
            p_do_uncoded => v_do_uncoded,
            p_do_coded   => v_do_coded
        );
    end recode_device_maps;

   -- Wrapper (for backwards compatibility) CODE_BY_REPORTED_DEVICE_TERM
    procedure code_by_reported_device_term (
        p_term         in varchar2,
        p_recode_coded in boolean
    ) is
    begin
        recode_device_maps(
            p_do_term    => p_term,
            p_do_pending => false,
            p_do_uncoded => false,
            p_do_coded   => p_recode_coded
        );
    end code_by_reported_device_term;

   -- Wrapper for CODE_BY_REPORTED_DEVICE_TERM
    procedure code_by_reported_device_term (
        p_term in varchar2
    ) is
    begin
        code_by_reported_device_term(
            p_term         => p_term,
            p_recode_coded => false
        );
    end code_by_reported_device_term;

   -- Called by CODE_MIR
   --PROCEDURE CODE_MIR_DEVICE_INFO (p_Master_ID IN NUMBER, p_Revision IN NUMBER, p_Device_ID IN NUMBER) IS
   --PROCEDURE CODE_MIR_DEVICE_INFO (p_Device_ID IN NUMBER) IS
    procedure code_mir_device_info (
        p_mir_device_info_id in number,
        p_report_date        in date
    ) is
   
      -- Inputs for Device
        v_mir_device_info_pk        mir_device_info.mir_device_info_id%type;
        v_devid                     map_reported_device.devid%type;
        v_devid_override            mir_device_info.devid_target_override%type;
        v_udi_di                    mir_device_info.udi_di%type;
        v_udi_pi                    mir_device_info.udi_pi%type;
        v_udi_di_basic              mir_device_info.udi_di_basic%type;
        v_udi_di_unit_use           mir_device_info.udi_di_unit_use%type;
        v_nomenclature_system       mir_device_info.nomenclature_system%type;
        v_nomenclature_system_other mir_device_info.nomenclature_system_other%type;
        v_nomenclature_code         mir_device_info.nomenclature_code%type;
        v_trademark_name            mir_device_info.trademark_name%type;
        v_description               mir_device_info.dev_description%type;
        v_model_num                 mir_device_info.model_num%type;
        v_catalog_ref_num           mir_device_info.catalog_ref_num%type;
        v_dev_class                 mir_device_info.dev_class%type;
        v_product_name              mir_device_info.product_name%type;   -- Patient HCP v1.6
        v_mfr_org_name              varchar2(4000 char);

      -- Outputs for Device
        v_map_reported_device_id    number;
    begin
        log_debug('CODE_MIR_DEVICE_INFO', 'BEGIN p_MIR_Device_Info_ID=' || p_mir_device_info_id);

      -- **************************************************** CODE DEVICE ****************************************************

      -- Get input fields for coding the Device - always upper trim
        select
            d.mir_device_info_id                 mir_device_info_id,
         --UPPER(TRIM(D.DEVID))                                                    REPORTED_DEVID,  -- Future use (ISO?)
            upper(trim(d.devid_target_override)) devid_target_override,
            upper(nvl(
                trim(d.udi_override),
                trim(d.udi_di)
            ))                                   udi_di,
            upper(trim(d.udi_pi))                udi_pi,
            upper(trim(d.udi_di_basic))          udi_di_basic,
            upper(trim(d.udi_di_unit_use))       udi_di_unit_use,
            upper(substr(
                trim(d.nomenclature_system),
                1,
                60
            ))                                   nomenclature_system,
            upper(substr(
                trim(d.nomenclature_system_other),
                1,
                60
            ))                                   nomenclature_system_other,
            upper(trim(d.nomenclature_code))     nomenclature_code,
            upper(nvl(
                trim(d.trademark_name_override),
                trim(d.trademark_name)
            ))                                   trademark_name,
            upper(nvl(
                trim(d.product_name_override),
                trim(d.product_name)
            ))                                   product_name,
            upper(nvl(
                trim(d.dev_description_override),
                trim(d.dev_description)
            ))                                   description,
            upper(nvl(
                trim(d.model_num_override),
                trim(d.model_num)
            ))                                   model_num,
            upper(trim(d.catalog_ref_num))       catalog_ref_num,
            upper(trim(d.dev_class))             dev_class
         -- Mfr Org Name
        into
            v_mir_device_info_pk,
         --v_DEVID,
            v_devid_override,
            v_udi_di,
            v_udi_pi,
            v_udi_di_basic,
            v_udi_di_unit_use,
            v_nomenclature_system,
            v_nomenclature_system_other,
            v_nomenclature_code,
            v_trademark_name,
            v_product_name,
            v_description,
            v_model_num,
            v_catalog_ref_num,
            v_dev_class
         -- Mfr Org Name
        from
            mir_device_info d
        where
            d.mir_device_info_id = p_mir_device_info_id;

      -- Get Manufacturer Org Name
        begin
            select
                mfr_org_name
            into v_mfr_org_name
            from
                (
                    select distinct
                        upper(trim(coalesce(rd1.org_name, rd2.org_name, rd3.org_name))) mfr_org_name
                    from
                        mir_device_info           d
                        left join mir_incident              i on d.mir_device_info_id = i.mir_device_info_id
                        left join mir_admin_info            ai on i.mir_admin_info_id = ai.mir_admin_info_id
                        left join mir_contact_info_reporter cir1 on ai.mir_contact_info_rep_ar_id = cir1.mir_contact_info_reporter_id
                        left join mir_contact_info_reporter cir2 on ai.mir_contact_info_rep_mfr_id = cir2.mir_contact_info_reporter_id
                        left join mir_contact_info_reporter cir3 on ai.mir_contact_info_rep_other_id = cir3.mir_contact_info_reporter_id
                        left join mir_reporter_details      rd1 on cir1.mir_contact_info_mfr_rep_details_id = rd1.mir_reporter_details_id
                        left join mir_reporter_details      rd2 on cir2.mir_contact_info_mfr_rep_details_id = rd2.mir_reporter_details_id
                        left join mir_reporter_details      rd3 on cir3.mir_contact_info_mfr_rep_details_id = rd3.mir_reporter_details_id
                    where
                        d.mir_device_info_id = p_mir_device_info_id
                )
            where
                rownum = 1;

        exception
            when others then
                v_mfr_org_name := null;
        end;

      -- Clean Manufacturer Org Name - CHECK - DONE INSIDE GENERATE_DEV_MAP
        v_mfr_org_name := clean_target_org(v_mfr_org_name);

      -- Get or create the Device Map
        v_map_reported_device_id := generate_dev_map(
            p_devid                     => coalesce(v_devid_override, v_devid),
            p_udi_di                    => v_udi_di,
            p_udi_pi                    => v_udi_pi,
            p_udi_di_basic              => v_udi_di_basic,
            p_udi_di_unit_use           => v_udi_di_unit_use,
            p_nomenclature_system       => v_nomenclature_system,
            p_nomenclature_system_other => v_nomenclature_system_other,
            p_nomenclature_code         => v_nomenclature_code,
            p_product_name              => v_product_name,
            p_trademark_name            => v_trademark_name,
            p_description               => v_description,
            p_model_num                 => v_model_num,
            p_catalog_ref_num           => v_catalog_ref_num,
            p_dev_class                 => v_dev_class,
            p_mfr_org_name              => v_mfr_org_name,
            p_mig_coded_level           => null,
            p_origin                    => k_origin_device_info,
            p_first_reported            => p_report_date
        );

      -- Update the MIR Device, and point it to this Device Map record
        update mir_device_info d
        set
            d.map_reported_device_id = v_map_reported_device_id
        where
            d.mir_device_info_id = v_mir_device_info_pk;
      
      -- Code Map Device, if the Map is new
        code_map_reported_device(v_map_reported_device_id);

      -- Lower the coding
        lower_coding(p_map_reported_device_id => v_map_reported_device_id);

      -- Copy single coded Device fields back to incident
        copy_to_case_device_info(p_mir_device_info_id => v_mir_device_info_pk);

      -- Add the GMDN Code
        get_dev_prd_gmdn(p_mir_device_info_id => v_mir_device_info_pk);

      -- Add the GMDN CT Codes
        gmdn_to_gmdn_ct_std(p_mir_device_info_id => v_mir_device_info_pk);
        gmdn_to_gmdn_ct_lbl_mod(p_mir_device_info_id => v_mir_device_info_pk);
        log_debug('CODE_MIR_DEVICE_INFO', 'END');
    exception
        when others then
         -- Log Error
            log_error('CODE_MIR_DEVICE_INFO',
                      'Unexpected error, exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_mir_device_info;

   -- Code at Incident level
    procedure code_mir (
        p_mir_incident_id in number
    ) is

      -- Input for Report
        v_report_date             map_reported_device.first_reported%type;      

      -- Flags/temporary
        v_prd_type_mismatch_count number;
    begin
        log_debug('CODE_MIR', 'BEGIN p_MIR_Incident_ID=' || p_mir_incident_id);

      -- Get the Reported Date of the MIR
        begin
            select
                report_date
            into v_report_date
            from
                     mir_incident i
                join mir_admin_info a on i.mir_admin_info_id = a.mir_admin_info_id
            where
                i.mir_incident_id = p_mir_incident_id;

        exception
            when others then
                null;
        end;
      
      -- Loop through all Devices in the Device Incident
        for c_dev in (
            select
                i.mir_incident_id,
                di.mir_device_info_id,
                di.master_id,
                di.revision
            from
                     mir_incident i
                join mir_device_info di on i.mir_device_info_id = di.mir_device_info_id
            where
                i.mir_incident_id = p_mir_incident_id
        ) loop
         -- Derive GMDN CTs first?  Moved from here

         -- Generate map for, and code the MIR Device Info section
         -- Coding of MIR depends on GMDNs, which depend on GMDN CTs
            code_mir_device_info(
                p_mir_device_info_id => c_dev.mir_device_info_id,
                p_report_date        => v_report_date
            );
        end loop;   -- Processing Devices

      -- Check for Product Type mismatch and set TAG
      -- (incident level)
        select /*+ FIRST_ROWS */
            count(1)
        into v_prd_type_mismatch_count
        from
                 mir_incident i
            join mir_device_info     d on i.mir_device_info_id = d.mir_device_info_id
            join map_reported_device m on d.map_reported_device_id = m.map_reported_device_id
            join mpd_pi              pi on m.mpd_pi_id = pi.mpd_pi_id
        where
                i.mir_incident_id = p_mir_incident_id
            and pi.product_type_id in ( mpd_lookups.k_product_type_unknown_id,                      -- -0   Unknown
             mpd_lookups.k_product_type_medicine_id,                     --  001 Medicinal product / Drug / Scientific Product / Substance
             mpd_lookups.k_product_type_herbal_id,                       --  002 Herbal remedy
             mpd_lookups.k_product_type_vaccine_id,                      --  003 Vaccine
             mpd_lookups.k_product_type_homeopathic_id,                  --  005 Homeopathic remedy
                                        mpd_lookups.k_product_type_dietary_supp_id,                 --  006 Dietary supplement
                                         mpd_lookups.k_product_type_radio_id,                        --  007 Radio-pharmaceutical
                                         mpd_lookups.k_product_type_blood_prd_id,                    --  008 Blood product
                                         mpd_lookups.k_product_type_diag_agent_id,                   --  009 Diagnostic agent
                                         mpd_lookups.k_product_type_trad_med_id,                     --  010 Traditional Medicine
                                        mpd_lookups.k_product_type_med_with_herbal_id,              --  011 Medicinal product with herbal
         --MPD_LOOKUPS.k_PRODUCT_TYPE_DEVICE_ID,                       --  020 Devices
         --MPD_LOOKUPS.k_PRODUCT_TYPE_MED_WITH_DEVICE_ID,              --  021 Combined Medicinal Products + Devices
                                         mpd_lookups.k_product_type_counterfeit_id,                  --  040 Counterfeits?
                                         mpd_lookups.k_product_type_efag_id,                         --  050 E-Cigarettes
                                         mpd_lookups.k_product_type_cosmetic_id                      --  015 Cosmetic
                                         );

      -- Get Master_ID + Revision for this Incident,
      -- Set tag for Product Type mismatch
        declare
            v_master_id number;
            v_revision  number;
        begin
         -- Get Master_ID + Revision for this Incident
            select
                master_id,
                revision
            into
                v_master_id,
                v_revision
            from
                mir_incident i
            where
                i.mir_incident_id = p_mir_incident_id;

         -- Set tag for Product Type mismatch
            if v_prd_type_mismatch_count > 0 then
                add_tag(
                    p_master_id => v_master_id,
                    p_tag_name  => 'Product Type mismatch'
                );
            else
                remove_tag(
                    p_master_id => v_master_id,
                    p_tag_name  => 'Product Type mismatch'
                );
            end if;

        end;

    exception
        when others then
         -- Log Error
            log_error('CODE_MIR',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end code_mir; 

   -- Wrapper with Master_ID + Revision
    procedure code_mir (
        p_master_id in number,
        p_revision  in number
    ) is

      -- MIR Level
        v_mir_incident_id mir_incident.mir_incident_id%type;
    begin
        log_debug('CODE_MIR', 'BEGIN p_Master_ID='
                              || p_master_id
                              || ', p_Revision='
                              || p_revision);

      -- Get Incident ID for Master_ID + Revision for this Incident
        begin
            select
                i.mir_incident_id
            into v_mir_incident_id
            from
                mir_incident i
            where
                    i.master_id = p_master_id
                and i.revision = p_revision;

        exception
            when others then
                null;
        end;

        if
            v_mir_incident_id is not null
            and v_mir_incident_id > 0
        then
         -- Call original function 
            code_mir(p_mir_incident_id => v_mir_incident_id);
        end if;

    end code_mir;

    procedure reset_mir_coding (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
      -- Clear
        update mir_device_info tgt
        set
            tgt.catalog_ref_num_override = null,
            tgt.devid_target_override = null,
            tgt.dev_description_override = null,
            tgt.model_num_override = null,
            tgt.product_name_override = null,
            tgt.trademark_name_override = null,
            tgt.udi_override = null,
            tgt.map_reported_device_id = null
        where
                tgt.master_id = p_master_id
            and tgt.revision = p_revision;

        commit;

      -- Autocode
        code_mir(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
    end reset_mir_coding;

end mir_coding;
/

