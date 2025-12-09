-- liquibase formatted sql
-- changeset HALO:1764324906603 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\product_management.sql
-- sqlcl_snapshot src/database/halo/package_specs/product_management.sql:null:b763c5bcff42b6bf14319425efee52d193b65679:create

create or replace package halo.product_management is
/******************************************************************************
   NAME:       PRODUCT_MANAGEMENT
   PURPOSE:    Management of entities in the Medicinal Product Dictionary.
               Provide services implementation, and Execute actions for events.
               Some actions are delegated - see MPD_PI_SP.
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   3.3        2024/02/27  lomaxd     33. HLP-7957: Nullification fixes.
   3.2        2023/11/13  lomaxd     32. Disabled CLEAR_REFS_* which is a bulk operation, and therefore belongs in PRODUCT_MANAGEMENT_BULK.
   3.1        2023/08/13  lomaxd     31. Sorted out Index drop/create procedures.  Split into Medicines + Devices.  Moved SP/PI ones to MPD_PI_SP_BULK.
   3.0        2023/07/08  lomaxd     30. Restructured CREATE_MISSPELLING + CREATE_SUB_MISSPELLING from optional parameters to overloads.
   2.93       2023/06/08  lomaxd     29. Made DELETE_REDUNDANT_MSG public.
   2.92       2023/06/07  lomaxd     28. Added k_DELETE_ALL_TRUNCATE_PI_SP switch.
   2.91       2023/05/23  lomaxd     27. Added CHANGE_OWNER.
   2.9        2023/05/18  lomaxd     26. Added provision for Auto-Drug/Substance Misspelling.
   2.82       2023/05/18  lomaxd     25. Added Domain index refresh for Substance Names. DO_IDX_MPD_SUBSTANCE_ALL_CTX_REFRESH.
   2.81       2023/05/15  lomaxd     24. Added delete single MP.
   2.8        2023/05/10  lomaxd     23. Moved Indexes here from MPD_MIGRATION.
   2.73       2023/05/04  lomaxd     22. Added DELETE_MP_GRPS.
   2.72       2023/05/03  lomaxd     21. Added DELETE_SCI_ING_GRPS.
   2.71       2023/05/01  lomaxd     20. Added SHARE_MISSPELLINGS.
   2.7        2023/03/28  lomaxd     19. Added CLEAR_REFS_MEDICINES.
   2.61       2023/03/28  lomaxd     18. Added PI/SP switch
   2.6        2023/02/09  lomaxd     17. HLP-2099: Added procedures for Substance Group APIs
   2.5        2022/11/05  lomaxd     16. Added missing Substance Created/Updated/Nullified events.
   2.4        2022/11/04  lomaxd     15. Added overloads for NULLIFY_UNSPECIFIC_TERM + DENULLIFY_UNSPECIFIC_TERM
   2.3        2022/10/27  lomaxd     14. Added missing Substance Group events for missing Automators!
   2.2        2022/07/29  lomaxd     13. HLP-1864: Added wrappers with Master_ID + Revision as parameters, to aid calling from automator function.
   2.1        2022/07/29  lomaxd     12. Added additional wrappers for Master + Revision, to aid calling from automator function.
   2.0        2022/07/12  Jaina      11. HLP-1411,1412,1413: Added clone for Scientific Ingredient Group, Substance Group and Product Group
   1.9        2022/07/05  lomaxd     10. HLP-1464: Added PRODUCT_GRP_UNLINKED + PRODUCT_GRP_LINKED
   1.8        2022/07/05  lomaxd     9. HLP-1465: Added MP_LICENSE_UNLINKED + MP_LICENSE_LINKED
   1.7        2022/07/04  Jaina      8. Added clone Substance
   1.6        2022/07/04  Jaina      7. Added clone MFLs
   1.5        2022/07/04  Jaina      6. Added clone pharma forms
   1.4        2022/07/04  Jaina      5. Added clone sources
   1.3        2022/07/01  lomaxd     4. Added clone Admin Route
   1.2        2022/06/14  lomaxd     3. Added wrappers for Product Events, to use Master_ID + Revision
   1.1        2022/05/27  lomaxd     2. Added user exception for abort
   1.0        2021/08/12  lomaxd     1. Created this package
******************************************************************************/

   -- Do PI/SP updates (turn off for mass migrations)
    k_call_pi_sp constant boolean := true;
   --k_CALL_CODING                   CONSTANT BOOLEAN := TRUE;
    k_do_fast_misspellings constant boolean := true;
    k_truncate_skip_delete constant boolean := true;
                                   
   -- Delete by type + Source = Use this to selectively delete
    k_delete_all_data constant boolean := false;
    k_delete_medicines constant boolean := false;
    k_delete_unspecific_terms constant boolean := false;
    k_delete_misspellings constant boolean := false;
    k_delete_mp_groups constant boolean := false;
    k_delete_substance_groups constant boolean := false;
    k_delete_sci_ing_groups constant boolean := false;
    k_delete_admin_routes constant boolean := false;
    k_delete_pharm_forms constant boolean := false;
    k_delete_atcs constant boolean := false;
    k_delete_mfls constant boolean := false;
    k_delete_substances constant boolean := false;
    k_delete_mps constant boolean := false;
    k_delete_licenses constant boolean := false;
    k_delete_organisations constant boolean := false;
    k_delete_all_sources constant boolean := false;
    k_delete_devices constant boolean := false;

   -- These options really really delete everything by type (Source ignored) = Use this to delete ALL
    k_truncate_devices constant boolean := false;
    k_truncate_licenses constant boolean := false;
    k_truncate_medicines constant boolean := false;
    k_truncate_unspecific_terms constant boolean := false;
    k_truncate_misspellings constant boolean := false;
    k_truncate_mp_groups constant boolean := false;
    k_truncate_substance_groups constant boolean := false;
    k_truncate_sci_ing_groups constant boolean := false;
    k_truncate_admin_routes constant boolean := false;
    k_truncate_pharm_forms constant boolean := false;
    k_truncate_atcs constant boolean := false;
    k_truncate_mfls constant boolean := false;
    k_truncate_substances constant boolean := false;
    k_truncate_mps constant boolean := false;
    k_truncate_organisations constant boolean := false;
    k_truncate_sources constant boolean := false;
    k_truncate_msgs constant boolean := false;

   --k_DELETE_GROUPS                CONSTANT BOOLEAN := FALSE;
    k_delete_from_legacy_gpc constant boolean := false;

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'MPD';
    k_package_name constant varchar2(50 char) := 'PRODUCT_MANAGEMENT';
                                   
   -- Other                        
    k_auto_misspelling_threshold constant number := 0.95;
                                     
   -- Scheduled job details           
    k_delete_job_name constant varchar2(50 char) := 'JOB_MPD_DELETE';
    k_delete_job_str constant varchar2(2000 char) := 'PRODUCT_MANAGEMENT.DELETE_ALL (p_Source_SLC => ''WHODD'');';

   -- Exception handling
    ex_business_rule_violation exception;
    pragma exception_init ( ex_business_rule_violation, -20001 );
    k_ex_business_rule_violation constant number := -20001;

   -- ### HELPERS ###

   -- Util
    procedure recompile_me;

   --PROCEDURE CLEAR_REFS_MEDICINES;
   --PROCEDURE CLEAR_REFS_DEVICES;
   --PROCEDURE CLEAR_REFS_ALL;
    procedure change_owner (
        p_from_org_id in number,
        p_to_org_id   in number
    );

   -- MPD Indexes
    procedure do_idx_mpd_substance;

    procedure do_idx_mpd_substance_all_ctx_refresh;

    procedure do_idx_mpd_mp;

    procedure do_idx_mpd_device;

    procedure do_all_medicine_indexes;

    procedure do_all_device_indexes;

    procedure do_all_indexes;

   -- Delete partial
    procedure delete_sci_ing_grps (
        p_source_slc in varchar2
    );

    procedure delete_mp (
        p_mpd_mp_id in number
    );

    procedure delete_mp_grps (
        p_source_slc in varchar2
    );

    procedure delete_substance_groups (
        p_source_slc in varchar2
    );

    procedure delete_substances (
        p_source_slc in varchar2
    );

   -- Delete all
    procedure delete_medicines (
        p_source_slc in varchar2
    );

    procedure delete_devices (
        p_source_slc in varchar2
    );

    procedure delete_all (
        p_source_slc in varchar2
    );

    procedure delete_all_background;

    procedure delete_redundant_msgs;

    procedure share_misspellings;

   -- ### EVENTS ###

   -- Product events
    procedure product_created (
        p_product_id in number
    );

    procedure product_created (
        p_master_id in number,
        p_revision  in number
    );

    procedure product_updated (
        p_product_id in number
    );

    procedure product_updated (
        p_master_id in number,
        p_revision  in number
    );

    procedure product_nullified (
        p_product_id in number
    );

    procedure product_nullified (
        p_master_id in number,
        p_revision  in number
    );

    procedure product_denullified (
        p_product_id in number
    );

    procedure product_denullified (
        p_master_id in number,
        p_revision  in number
    );

   -- Device events
    procedure device_created (
        p_device_id in number
    );

    procedure device_created (
        p_master_id in number,
        p_revision  in number
    );

    procedure device_updated (
        p_device_id in number
    );

    procedure device_updated (
        p_master_id in number,
        p_revision  in number
    );

    procedure device_nullified (
        p_device_id in number
    );

    procedure device_nullified (
        p_master_id in number,
        p_revision  in number
    );

    procedure device_denullified (
        p_device_id in number
    );

    procedure device_denullified (
        p_master_id in number,
        p_revision  in number
    );

   -- Product-Device Combination events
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

   -- Product Helpers
    function clone_mp (
        p_product_id    in number,
        p_new_master_id in number,
        p_new_revision  in number
    ) return number;

    function clone_mp (
        p_master_id     in number,
        p_revision      in number,
        p_new_master_id in number,
        p_new_revision  in number
    ) return number;

   -- License Helpers
    function clone_license (
        p_license_id    in number,
        p_new_master_id in number,
        p_new_revision  in number
    ) return number;

    function clone_license (
        p_master_id     in number,
        p_revision      in number,
        p_new_master_id in number,
        p_new_revision  in number
    ) return number;

   -- Device helpers
    function clone_device (
        p_device_id     in number,
        p_new_master_id in number,
        p_new_revision  in number
    ) return number;

    function clone_device (
        p_master_id     in number,
        p_revision      in number,
        p_new_master_id in number,
        p_new_revision  in number
    ) return number;
   
   -- Scientific Ingredient Group Helpers
    function clone_sci_ing_group (
        p_master_id     in number,
        p_revision      in number,
        p_new_master_id in number,
        p_new_revision  in number
    ) return number;

    function clone_sci_ing_group (
        p_sci_ing_group_id in number,
        p_new_master_id    in number,
        p_new_revision     in number
    ) return number;
   
   -- Substance Group Helpers
    function clone_substance_group (
        p_master_id     in number,
        p_revision      in number,
        p_new_master_id in number,
        p_new_revision  in number
    ) return number;

    function clone_substance_group (
        p_substance_group_id in number,
        p_new_master_id      in number,
        p_new_revision       in number
    ) return number;
   
   -- Product Group Helpers
    function clone_product_group (
        p_master_id     in number,
        p_revision      in number,
        p_new_master_id in number,
        p_new_revision  in number
    ) return number;

    function clone_product_group (
        p_product_group_id in number,
        p_new_master_id    in number,
        p_new_revision     in number
    ) return number;

   -- Non Mastered:
    function clone_admin_route (
        p_halo_code in varchar2,
        p_user      in varchar2
    ) return number;

    function clone_sources (
        p_halo_code in varchar2,
        p_user      in varchar2
    ) return number;

    function clone_pharm_form (
        p_halo_code in varchar2,
        p_user      in varchar2
    ) return number;

    function clone_mfls (
        p_halo_code in varchar2,
        p_user      in varchar2
    ) return number;

    function clone_substance (
        p_halo_code in varchar2,
        p_user      in varchar2
    ) return number;

   -- License helpers
   --FUNCTION CLONE_LICENSE (p_License_ID IN NUMBER, p_New_Master_ID IN NUMBER, p_New_Revision IN NUMBER) RETURN NUMBER;
 
   -- Substance events
    procedure substance_created (
        p_substance_id in number
    );

    procedure substance_updated (
        p_substance_id in number
    );

    procedure substance_nullified (
        p_substance_id in number
    );

   -- Source events
    procedure source_created (
        p_source_id in number
    );

    procedure source_updated (
        p_source_id in number
    );

    procedure source_nullified (
        p_source_id in number
    );

   -- Admin Route events
    procedure admin_route_created (
        p_admin_route_id in number
    );

    procedure admin_route_updated (
        p_admin_route_id in number
    );

    procedure admin_route_nullified (
        p_admin_route_id in number
    );

   -- Pharm Form events
    procedure pharm_form_created (
        p_pharm_form_id in number
    );

    procedure pharm_form_updated (
        p_pharm_form_id in number
    );

    procedure pharm_form_nullified (
        p_pharm_form_id in number
    );

   -- ATC events
    procedure atc_created (
        p_atc_id in number
    );

    procedure atc_updated (
        p_atc_id in number
    );

    procedure atc_nullified (
        p_atc_id in number
    );

   -- MFL events
    procedure mfl_created (
        p_mfl_id in number
    );

    procedure mfl_updated (
        p_mfl_id in number
    );

    procedure mfl_nullified (
        p_mfl_id in number
    );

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

   -- Product Group (Manual PI) events
    procedure product_grp_created (
        p_mp_group_id in number
    );

    procedure product_grp_created (
        p_master_id in number,
        p_revision  in number
    );

    procedure product_grp_updated (
        p_mp_group_id in number
    );

    procedure product_grp_updated (
        p_master_id in number,
        p_revision  in number
    );

    procedure product_grp_nullified (
        p_mp_group_id in number
    );

    procedure product_grp_nullified (
        p_master_id in number,
        p_revision  in number
    );

    procedure product_grp_denullified (
        p_mp_group_id in number
    );

    procedure product_grp_denullified (
        p_master_id in number,
        p_revision  in number
    );

    procedure product_grp_linked (
        p_grp_master_id    in varchar2,
        p_mpd_mp_master_id in varchar2
    );

    procedure product_grp_unlinked (
        p_grp_master_id    in varchar2,
        p_mpd_mp_master_id in varchar2
    );

   -- Scientific Ingredient Group (Manual SP) events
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

   -- Call this when a new SUBSTANCE_GROUP has been created in MPD_SUBSTANCE_GROUP
    procedure substance_grp_created (
        p_substance_group_id in number
    );

    procedure substance_grp_created (
        p_master_id in number,
        p_revision  in number
    );

    procedure substance_grp_updated (
        p_substance_group_id in number
    );

    procedure substance_grp_updated (
        p_master_id in number,
        p_revision  in number
    );

    procedure substance_grp_nullified (
        p_substance_group_id in number
    );

    procedure substance_grp_nullified (
        p_master_id in number,
        p_revision  in number
    );

    procedure substance_grp_denullified (
        p_substance_group_id in number
    );

    procedure substance_grp_denullified (
        p_master_id in number,
        p_revision  in number
    );

    procedure substance_grp_linked (
        p_substance_group_id in number,
        p_substance_id       in number
    );

    procedure substance_grp_unlinked (
        p_substance_group_id in number,
        p_substance_id       in number
    );
  
   -- Product Misspellings
    procedure prd_misspelling_created (
        p_misspelling_name in varchar2
    );

    procedure prd_misspelling_created (
        p_mpd_pi_misspelling_id in number
    );

    procedure prd_misspelling_updated (
        p_mpd_pi_misspelling_id in number
    );

    procedure prd_misspelling_nullified (
        p_mpd_pi_misspelling_id in number
    );

    procedure prd_misspelling_denullified (
        p_mpd_pi_misspelling_id in number
    );
  
   -- Substance Misspellings
    procedure sub_misspelling_created (
        p_misspelling_name in varchar2
    );

    procedure sub_misspelling_created (
        p_mpd_sub_name_misspelling_id in number
    );

    procedure sub_misspelling_updated (
        p_mpd_sub_name_misspelling_id in number
    );

    procedure sub_misspelling_nullified (
        p_mpd_sub_name_misspelling_id in number
    );

    procedure sub_misspelling_denullified (
        p_mpd_sub_name_misspelling_id in number
    );

   -- Unspecific terms
    procedure unspecific_term_created (
        p_unspecific_term_id in number
    );

    procedure unspecific_term_updated (
        p_unspecific_term_id in number
    );

    procedure unspecific_term_nullified (
        p_unspecific_term_id in number
    );

    procedure unspecific_term_denullified (
        p_unspecific_term_id in number
    );   -- HLP-6060

   -- Inspecific terms!
   -- Wrappers for bad naming backwards compatibility
   -- Rename with Apex to Unspecific
   --PROCEDURE INSPECIFIC_TERM_CREATED (p_Inspecific_Term_ID IN NUMBER);
   --PROCEDURE INSPECIFIC_TERM_UPDATED (p_Inspecific_Term_ID IN NUMBER);
   --PROCEDURE INSPECIFIC_TERM_NULLIFIED (p_Inspecific_Term_ID IN NUMBER);
   --PROCEDURE INSPECIFIC_TERM_DENULLIFIED (p_Inspecific_Term_ID IN NUMBER);   -- HLP-6060

   -- ### ACTIONS ###

   -- Create Misspelling (Drug / generic term)
    function create_misspelling (
        p_term        in varchar2,
        p_target_term in varchar2,
        p_org_id      in number,
        p_user        in varchar2
    ) return number;

    procedure create_misspelling (
        p_term        in varchar2,
        p_target_term in varchar2,
        p_org_id      in number,
        p_user        in varchar2
    );

    procedure create_misspelling (
        p_term        in varchar2,
        p_target_term in varchar2,
        p_user        in varchar2
    );

    procedure create_misspelling (
        p_term      in varchar2,
        p_mpd_pi_id in number,
        p_org_id    in number,
        p_user      in varchar2
    );

    procedure create_misspelling (
        p_term             in varchar2,
        p_mpd_pi_halo_code in varchar2,
        p_org_id           in number,
        p_user             in varchar2
    );

    procedure auto_misspelling_drug (
        p_term        in varchar2,
        p_target_term in varchar2,
        p_org_id      in number,
        p_user        in varchar2
    );

   -- Nullify Misspelling
    procedure nullify_misspelling (
        p_term in varchar2,
        p_user in varchar2
    );

    procedure nullify_misspelling (
        p_term in varchar2
    );

    procedure nullify_misspelling (
        p_mpd_pi_misspelling_id in number,
        p_user                  in varchar2
    );

    procedure nullify_misspelling (
        p_mpd_pi_misspelling_id in number
    );

   -- Denullify Misspelling
    procedure denullify_misspelling (
        p_mpd_pi_misspelling_id in number,
        p_user                  in varchar2
    );

    procedure denullify_misspelling (
        p_mpd_pi_misspelling_id in number
    );

   -- Misspellings (Substance)
    function create_sub_misspelling (
        p_term        in varchar2,
        p_target_term in varchar2,
        p_org_id      in number,
        p_user        in varchar2
    ) return number;

    procedure create_sub_misspelling (
        p_term        in varchar2,
        p_target_term in varchar2,
        p_org_id      in number,
        p_user        in varchar2
    );

    procedure create_sub_misspelling (
        p_term             in varchar2,
        p_mpd_substance_id in number,
        p_org_id           in number,
        p_user             in varchar2
    );

    procedure create_sub_misspelling (
        p_term        in varchar2,
        p_target_term in varchar2,
        p_user        in varchar2
    );

    procedure create_sub_misspelling (
        p_term                    in varchar2,
        p_mpd_substance_halo_code in varchar2,
        p_org_id                  in number,
        p_user                    in varchar2
    );

    procedure auto_misspelling_substance (
        p_term        in varchar2,
        p_target_term in varchar2,
        p_org_id      in number,
        p_user        in varchar2
    );

    procedure nullify_sub_misspelling (
        p_term in varchar2,
        p_user in varchar2
    );

    procedure nullify_sub_misspelling (
        p_term in varchar2
    );

    procedure nullify_sub_misspelling (
        p_mpd_sub_name_misspelling_id in number,
        p_user                        in varchar2
    );

    procedure nullify_sub_misspelling (
        p_mpd_sub_name_misspelling_id in number
    );

    procedure denullify_sub_misspelling (
        p_mpd_sub_name_misspelling_id in number,
        p_user                        in varchar2
    );

    procedure denullify_sub_misspelling (
        p_mpd_sub_name_misspelling_id in number
    );

   -- Create Unspecific term
    procedure create_unspecific_term (
        p_unspecific_term in varchar2,
        p_org_id          in number,
        p_user_id         in varchar2,
        p_mpd_message_id  in number
    );
   --PROCEDURE CREATE_INSPECIFIC_TERM (p_Inspecific_Term IN VARCHAR2, p_Org_ID IN NUMBER, p_User_ID IN VARCHAR2);
   --PROCEDURE CREATE_UNSPECIFIC_TERM (p_Unspecific_Term IN VARCHAR2, p_User_ID IN VARCHAR2);
   --PROCEDURE CREATE_INSPECIFIC_TERM (p_Inspecific_Term IN VARCHAR2, p_User_ID IN VARCHAR2);
   --PROCEDURE CREATE_UNSPECIFIC_TERM (p_Unspecific_Term IN VARCHAR2);
   --PROCEDURE CREATE_INSPECIFIC_TERM (p_Inspecific_Term IN VARCHAR2);

   -- Nullify Unspecific Term by ID
    procedure nullify_unspecific_term (
        p_unspecific_term_id in number,
        p_user_id            in varchar2,
        p_mpd_message_id     in number
    );
   --PROCEDURE NULLIFY_INSPECIFIC_TERM (p_Inspecific_Term_ID IN NUMBER, p_User_ID IN VARCHAR2);
   --PROCEDURE NULLIFY_UNSPECIFIC_TERM (p_Unspecific_Term_ID IN NUMBER);
   --PROCEDURE NULLIFY_INSPECIFIC_TERM (p_Inspecific_Term_ID IN NUMBER);

   -- Nullify Unspecific Term by Name
   --PROCEDURE NULLIFY_UNSPECIFIC_TERM (p_Unspecific_Term IN VARCHAR2, p_User_ID IN VARCHAR2, p_MPD_Message_ID IN NUMBER);
   --PROCEDURE NULLIFY_INSPECIFIC_TERM (p_Inspecific_Term IN VARCHAR2, p_User_ID IN VARCHAR2);
   --PROCEDURE NULLIFY_UNSPECIFIC_TERM (p_Unspecific_Term IN VARCHAR2);
   --PROCEDURE NULLIFY_INSPECIFIC_TERM (p_Inspecific_Term IN VARCHAR2);

   -- Denullify Unspecific Term
    procedure denullify_unspecific_term (
        p_unspecific_term_id in number,
        p_user_id            in varchar2,
        p_mpd_message_id     in number
    );
   --PROCEDURE DENULLIFY_INSPECIFIC_TERM (p_Inspecific_Term IN VARCHAR2, p_User_ID IN VARCHAR2);
   --PROCEDURE DENULLIFY_UNSPECIFIC_TERM (p_Unspecific_Term_ID IN NUMBER);
   --PROCEDURE DENULLIFY_INSPECIFIC_TERM (p_Inspecific_Term_ID IN NUMBER);
end product_management;
/

