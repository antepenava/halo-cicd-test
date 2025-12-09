-- liquibase formatted sql
-- changeset HALODB:1764325191983 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\product_management_bulk.sql
-- sqlcl_snapshot src/database/halodb/package_specs/product_management_bulk.sql:null:81c86cf8d735095a8de651e371efe0a46a4b6c63:create

create or replace package halodb.product_management_bulk is
/******************************************************************************
   NAME:       PRODUCT_MANAGEMENT_BULK
   PURPOSE:    Management of entities in the Medicinal Product Dictionary.
               Provide services implementation, and Execute actions for events.
               Some actions are delegated - see MPD_PI_SP.
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   3.81       2025/01/08  lomaxd     39. Made DO_IDX_MPD_ST_ATC public for ATC load from WHODD_LOAD_ROOT.
   3.8        2024/05/13  lomaxd     38. Made all individual deletes public for Novartis delete.
   3.7        2024/04/15  lomaxd     37. HLP-8669: Added switch k_Use_Substr_Indexes.
   3.6        2024/02/27  lomaxd     36. Added DO_CIDX_MPD_SUBSTANCE, DO_CIDX_MPD_SUBSTANCE_NAME, DO_CIDX_MPD_SUBSTANCE_NAME_MISSPELLING.
   3.5        2024/02/20  lomaxd     35. Added standard job scheduling entry points.
   3.4        2023/11/29  lomaxd     34. Added public procedure DO_IDX_MPD_MP_MPID.
   3.3        2023/11/16  lomaxd     33. Added ALIGN_SEQs for all MPD tables (moved from MPD_PI_SP_BULK).
   3.2        2023/09/26  lomaxd     32. New package instance PRODUCT_MANAGEMENT_BULK for just cross-entity operations like TRUNCATE all.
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
    k_call_pi_sp constant boolean := true;    -- Should we invoke the PI/SP updates?
   --k_CALL_CODING                   CONSTANT BOOLEAN := TRUE;
    k_do_fast_misspellings constant boolean := true;
                                   
   -- Delete by type + Source = Use this to selectively delete
    k_delete_all_data constant boolean := false;
    k_delete_medicines constant boolean := true;    -- Should we selectively delete Medicines (MPs, etc.)
    k_delete_unspecific_terms constant boolean := true;   -- Should we selectively delete Unspecific Terms
    k_delete_misspellings constant boolean := false;   -- Should we selectively delete Misspellings
    k_delete_mp_groups constant boolean := true;    -- Should we selectively delete MPD Medicinal Product Groups / PBGs?
    k_delete_substance_groups constant boolean := true;   -- Should we selectively delete MPD Substance Groups
    k_delete_sci_ing_groups constant boolean := true;   -- Should we selectively delete MPD Scientific Ingredient Groups / NPCGs?
    k_delete_admin_routes constant boolean := true;   -- Should we selectively delete MPD ST Admin Routes
    k_delete_pharm_forms constant boolean := true;   -- Should we selectively delete MPD ST Pharmaceutical Forms
    k_delete_atcs constant boolean := true;    -- Should we selectively delete MPD ST ATCs?
    k_delete_mfls constant boolean := true;   -- Should we selectively delete MPD Master File Locations (MFLs)?
    k_delete_substances constant boolean := true;    -- Should we selectively delete MPD Substances?
    k_delete_mps constant boolean := true;    -- Should we selectively delete MPD Medicinal Products?
    k_delete_licenses constant boolean := true;   -- Should we selectively delete MPD Medicinal Product Licenses?
    k_delete_organisations constant boolean := false;   -- Should we selectively delete MPD Organizations?
    k_delete_all_sources constant boolean := false;   -- Should we selectively delete MPD all Sources?
    k_delete_devices constant boolean := false;   -- Should we selectively delete MPD Device Products?

   -- These options really really delete everything by type (Source ignored) = Use this to delete ALL
    k_truncate_skip_delete constant boolean := false;   -- Should we truncate rather than delete?  (*** Deletes ALL data ***, regardless of source)
    k_truncate_pi_sp constant boolean := false;   -- Should we truncate SP + PI?  Will require full rebuild.
    k_truncate_devices constant boolean := false;   -- Should we truncate the MPD Devices table, and delete all data?
    k_truncate_licenses constant boolean := false;   -- Should we truncate the MPD Licences
    k_truncate_medicines constant boolean := false;   -- Should we truncate the MPD Medicinal Products
    k_truncate_unspecific_terms constant boolean := false;   -- Should we truncate the MPD Unspecific Terms
    k_truncate_misspellings constant boolean := false;   -- Should we truncate the MPD Misspellings
    k_truncate_mp_groups constant boolean := false;   -- Should we truncate the MPD Medicinal Product Groups / PBGs?
    k_truncate_substance_groups constant boolean := false;   -- Should we truncate the MPD Substance Groups
    k_truncate_sci_ing_groups constant boolean := false;   -- Should we truncate the MPD Scientific Ingredient Groups / NPCGs?
    k_truncate_admin_routes constant boolean := false;   -- Should we truncate the MPD ST Admin Routes
    k_truncate_pharm_forms constant boolean := false;   -- Should we truncate the MPD ST Pharmaceutical Forms
    k_truncate_atcs constant boolean := false;   -- Should we truncate the MPD ST ATCs?
    k_truncate_mfls constant boolean := false;   -- Should we truncate the MPD ST Master File Locations (MFLs)?
    k_truncate_substances constant boolean := false;   -- Should we truncate the MPD Substances?
    k_truncate_mps constant boolean := false;   -- Should we truncate the MPD Medicinal Products?
    k_truncate_organisations constant boolean := false;   -- Should we truncate the MPD Medicinal Product Licenses?
    k_truncate_sources constant boolean := false;   -- Should we truncate the MPD all Sources?
    k_truncate_msgs constant boolean := false;   -- Should we truncate the MPD Device Products?

   --k_DELETE_GROUPS                CONSTANT BOOLEAN := FALSE;
    k_delete_from_legacy_gpc constant boolean := false;   -- Should we delete from GOM_PROCESS_CHILD?
    k_use_substr_indexes constant boolean := false;   -- Should be FALSE.  Only needed if extended data types disabled and you get key length > block size error.

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'MPD';
    k_package_name constant varchar2(50 char) := 'PRODUCT_MANAGEMENT_BULK';
                                   
   -- Other                        
    k_auto_misspelling_threshold constant number := 0.95;
                                     
   -- Scheduled job details
    k_job_name constant varchar2(128 char) := 'JOB_PRD_MGMT';
    k_job_name_special constant varchar2(128 char) := 'JOB_PRD_MGMT_SPECIAL';
    k_job_str constant varchar2(2000 char) := 'PRODUCT_MANAGEMENT_BULK.DO_ALL;';
    k_job_str_special constant varchar2(2000 char) := 'PRODUCT_MANAGEMENT_BULK.DO_ALL_SPECIAL;';

   -- Exception handling
    ex_business_rule_violation exception;
    pragma exception_init ( ex_business_rule_violation, -20001 );
    k_ex_business_rule_violation constant number := -20001;

   -- ### HELPERS ###

   -- Util
    procedure recompile_me;

    procedure align_seqs;

    procedure clear_refs_medicines;

    procedure clear_refs_devices;

    procedure clear_refs_all;

   -- MPD Indexes
    procedure do_idx_mpd_st_atc;

    procedure do_idx_mpd_substance;

    procedure do_idx_mpd_substance_all_ctx_refresh;

    procedure do_idx_mpd_mp;

    procedure do_idx_mpd_mp_mpid;

    procedure do_idx_mpd_device;

    procedure do_cidx_mpd_substance;

    procedure do_cidx_mpd_substance_name;

    procedure do_cidx_mpd_substance_name_misspelling;

    procedure do_all_medicine_indexes;

    procedure do_all_device_indexes;

    procedure do_all_indexes;

   -- Delete partial
    procedure delete_admin_routes (
        p_source_slc in varchar2
    );

    procedure delete_atcs (
        p_source_slc in varchar2
    );

    procedure delete_licenses (
        p_source_slc in varchar2
    );

    procedure delete_mfls (
        p_source_slc in varchar2
    );

    procedure delete_mp_grps (
        p_source_slc in varchar2
    );

    procedure delete_organisations (
        p_source_slc in varchar2
    );

    procedure delete_pharm_forms (
        p_source_slc in varchar2
    );

    procedure delete_pi (
        p_source_slc in varchar2
    );

    procedure delete_sci_ing_grps (
        p_source_slc in varchar2
    );

    procedure delete_sp (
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

    procedure delete_redundant_msgs;

    procedure share_misspellings;

   -- Do all
    procedure do_all;

    procedure do_all_special;

    procedure do_all_background;

    procedure do_all_special_background;

    procedure start_scheduled_job;

    procedure stop_scheduled_job;

end product_management_bulk;
/

