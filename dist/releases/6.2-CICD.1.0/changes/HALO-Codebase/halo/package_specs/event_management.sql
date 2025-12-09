-- liquibase formatted sql
-- changeset HALO:1764324896856 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\event_management.sql
-- sqlcl_snapshot src/database/halo/package_specs/event_management.sql:null:599fd735bc2c57af0e4327c13e0fbdecf3db8220:create

create or replace package halo.event_management is
/******************************************************************************
   NAME:       EVENT_MANAGEMENT
   PURPOSE:    Handle events from the front-end application.  Do not raise exceptions. 
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.3        2024/02/27  lomaxd     17. HLP-7957: Nullification fixes.
   2.2        2024/02/26  lomaxd     16. Moved Scheduling/Queue management to HALODB.EVENT_MANAGEMENT_ROOT.
   2.13       2023/12/14  lomaxd     15. HLP-7364: Set control flags all to TRUE - please keep them this way in GIT!
   2.12       2023/07/08  lomaxd     14. Added missing overloads for PRD_MISSPELLING_CREATED + SUB_MISSPELLING_CREATED, accepting names.
   2.11       2023/04/16  lomaxd     13. Added all-events switch throughout.
   2.1        2023/02/13  lomaxd     12. Added events for MedDRA synonym create/nullify/denullify
   2.0        2023/02/09  lomaxd     11. HLP-2099: Added procedures for Substance Group APIs
   1.9        2022/11/05  lomaxd     10. Added missing Substance Created/Updated/Nullified events.
   1.8        2022/11/04  lomaxd     9. Added overloads for NULLIFY_UNSPECIFIC_TERM + DENULLIFY_UNSPECIFIC_TERM
   1.7        2022/10/27  lomaxd     8. Added missing Substance Group events for missing Automators!
   1.6        2022/10/17  lomaxd     6. HLP-2405: Disable coding for case ingestion.  Added ICSR_CREATED + MIR_CREATED which don't call coding.
   1.5        2022/07/29  lomaxd     6. HLP-1864: Added wrappers with Master_ID + Revision as parameters, to aid calling from automator function.
   1.4        2022/07/05  lomaxd     5. HLP-1464: Added PRODUCT_GRP_UNLINKED + PRODUCT_GRP_LINKED
   1.3        2022/07/05  lomaxd     4. HLP-1465: Added MP_LICENSE_UNLINKED + MP_LICENSE_LINKED
   1.2        2022/06/14  lomaxd     3. Added wrappers for Product Events, to use Master_ID + Revision
   1.1        2022/03/29  lomaxd     2. Added Events for Misspelling creation
   1.0        2021/08/12  lomaxd     1. Created this package
******************************************************************************/

   -- Config control
    k_do_all_events constant boolean := true;   -- Should be TRUE for Production running.  ("Master switch" for all events)
    k_do_notify_mpd constant boolean := true;   -- Should be TRUE for Production running.  Should the MPD be notified (call PRODUCT_MANAGEMENT --> MPD_PI_SP) for the PI.
    k_do_medicine_coding constant boolean := true;   -- Should be TRUE for Production running.  Should ICSR Coding ever be triggered?
    k_do_medicine_case_coding_async constant boolean := false;  -- Should be FALSE for Production running.  Switch off if controlling Coding as an Automation step.
    k_do_device_coding constant boolean := true;   -- Should be TRUE for Production running.  Should MIR Coding ever be triggered?
    k_do_device_case_coding_async constant boolean := false;   -- Should be FALSE for Production running.  Switch off if controlling Coding as an Automation step.
    k_use_async_job constant boolean := true;   -- Should be TRUE for Production running.  Switch off for synchronous debugging.

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'GUI';
    k_package_name constant varchar2(50 char) := 'EVENT_MANAGEMENT';
   
   -- Constants
    k_queue_added constant varchar2(5 char) := 'A';
    k_queue_processing constant varchar2(5 char) := 'P';
    k_queue_completed constant varchar2(5 char) := 'C';
    k_queue_failed constant varchar2(5 char) := 'F';
    k_queue_skipped constant varchar2(5 char) := 'S';
    k_queue_killed constant varchar2(5 char) := 'K';

   -- Util
    procedure recompile_me;

    procedure add_to_queue (
        p_sql            in varchar2,
        p_mpd_message_id in number
    );

    procedure process_queue;

   -- Generic queuable tasks
    procedure term_created_async (
        p_term in varchar2
    );

    procedure term_updated_async (
        p_old_term in varchar2,
        p_new_term in varchar2
    );

    procedure term_nullified_async (
        p_term in varchar2
    );

    procedure term_denullified_async (
        p_term in varchar2
    );

   -- Products
    procedure product_created (
        p_product_id     in number,
        p_mpd_message_id in number
    );

    procedure product_created (
        p_master_id in number,
        p_revision  in number
    );

    procedure product_updated (
        p_product_id     in number,
        p_mpd_message_id in number
    );

    procedure product_updated (
        p_master_id in number,
        p_revision  in number
    );

    procedure product_nullified (
        p_product_id     in number,
        p_mpd_message_id in number
    );

    procedure product_nullified (
        p_master_id in number,
        p_revision  in number
    );

    procedure product_denullified (
        p_product_id     in number,
        p_mpd_message_id in number
    );

    procedure product_denullified (
        p_master_id in number,
        p_revision  in number
    );

   -- Devices
    procedure device_created (
        p_device_id      in number,
        p_mpd_message_id in number
    );

    procedure device_created (
        p_master_id in number,
        p_revision  in number
    );

    procedure device_updated (
        p_device_id      in number,
        p_mpd_message_id in number
    );

    procedure device_updated (
        p_master_id in number,
        p_revision  in number
    );

    procedure device_nullified (
        p_device_id      in number,
        p_mpd_message_id in number
    );

    procedure device_nullified (
        p_master_id in number,
        p_revision  in number
    );

    procedure device_denullified (
        p_device_id      in number,
        p_mpd_message_id in number
    );

    procedure device_denullified (
        p_master_id in number,
        p_revision  in number
    );

   -- Products + Devices common
    procedure product_device_comb_created (
        p_product_id     in number,
        p_device_id      in number,
        p_mpd_message_id in number
    );

    procedure product_device_comb_created (
        p_product_master_id in number,
        p_product_revision  in number,
        p_device_master_id  in number,
        p_device_revision   in number
    );

    procedure product_device_comb_updated (
        p_product_id     in number,
        p_device_id      in number,
        p_mpd_message_id in number
    );

    procedure product_device_comb_updated (
        p_product_master_id in number,
        p_product_revision  in number,
        p_device_master_id  in number,
        p_device_revision   in number
    );

    procedure product_device_comb_nullified (
        p_product_id     in number,
        p_device_id      in number,
        p_mpd_message_id in number
    );

    procedure product_device_comb_nullified (
        p_product_master_id in number,
        p_product_revision  in number,
        p_device_master_id  in number,
        p_device_revision   in number
    );

   -- Source events
    procedure source_created (
        p_source_id      in number,
        p_mpd_message_id in number
    );

    procedure source_updated (
        p_source_id      in number,
        p_mpd_message_id in number
    );

    procedure source_nullified (
        p_source_id      in number,
        p_mpd_message_id in number
    );

   -- Organisation events
    procedure organisation_created (
        p_organisation_id in number,
        p_revision        in number,
        p_mpd_message_id  in number
    );

    procedure organisation_updated (
        p_organisation_id in number,
        p_revision        in number,
        p_mpd_message_id  in number
    );

    procedure organisation_nullified (
        p_organisation_id in number,
        p_revision        in number,
        p_mpd_message_id  in number
    );

   -- Admin Route events
    procedure admin_route_created (
        p_admin_route_id in number,
        p_mpd_message_id in number
    );

    procedure admin_route_updated (
        p_admin_route_id in number,
        p_mpd_message_id in number
    );

    procedure admin_route_nullified (
        p_admin_route_id in number,
        p_mpd_message_id in number
    );

   -- Pharm Form events
    procedure pharm_form_created (
        p_pharm_form_id  in number,
        p_mpd_message_id in number
    );

    procedure pharm_form_updated (
        p_pharm_form_id  in number,
        p_mpd_message_id in number
    );

    procedure pharm_form_nullified (
        p_pharm_form_id  in number,
        p_mpd_message_id in number
    );

   -- ATC events
    procedure atc_created (
        p_atc_id         in number,
        p_mpd_message_id in number
    );

    procedure atc_updated (
        p_atc_id         in number,
        p_mpd_message_id in number
    );

    procedure atc_nullified (
        p_atc_id         in number,
        p_mpd_message_id in number
    );

   -- MFL events
    procedure mfl_created (
        p_mfl_id         in number,
        p_mpd_message_id in number
    );

    procedure mfl_updated (
        p_mfl_id         in number,
        p_mpd_message_id in number
    );

    procedure mfl_nullified (
        p_mfl_id         in number,
        p_mpd_message_id in number
    );

   -- Substance events
    procedure substance_created (
        p_substance_id   in number,
        p_mpd_message_id in number
    );

    procedure substance_updated (
        p_substance_id   in number,
        p_mpd_message_id in number
    );

    procedure substance_nullified (
        p_substance_id   in number,
        p_mpd_message_id in number
    );

   -- License events
    procedure license_created (
        p_license_id     in number,
        p_mpd_message_id in number
    );

    procedure license_created (
        p_master_id in number,
        p_revision  in number
    );

    procedure license_updated (
        p_license_id     in number,
        p_mpd_message_id in number
    );

    procedure license_updated (
        p_master_id in number,
        p_revision  in number
    );

    procedure license_nullified (
        p_license_id     in number,
        p_mpd_message_id in number
    );

    procedure license_nullified (
        p_master_id in number,
        p_revision  in number
    );

    procedure license_denullified (
        p_license_id     in number,
        p_mpd_message_id in number
    );

    procedure license_denullified (
        p_master_id in number,
        p_revision  in number
    );

    procedure mp_license_linked (
        p_license_master_id in number,
        p_mpd_mp_master_id  in number,
        p_mpd_message_id    in number
    );

    procedure mp_license_unlinked (
        p_license_master_id in number,
        p_mpd_mp_master_id  in number,
        p_mpd_message_id    in number
    );

   -- Product Group (Manual PI) events
    procedure product_grp_created (
        p_mp_group_id    in number,
        p_mpd_message_id in number
    );

    procedure product_grp_created (
        p_master_id in number,
        p_revision  in number
    );

    procedure product_grp_updated (
        p_mp_group_id    in number,
        p_mpd_message_id in number
    );

    procedure product_grp_updated (
        p_master_id in number,
        p_revision  in number
    );

    procedure product_grp_nullified (
        p_mp_group_id    in number,
        p_mpd_message_id in number
    );

    procedure product_grp_nullified (
        p_master_id in number,
        p_revision  in number
    );

    procedure product_grp_denullified (
        p_mp_group_id    in number,
        p_mpd_message_id in number
    );

    procedure product_grp_denullified (
        p_master_id in number,
        p_revision  in number
    );

    procedure product_grp_linked (
        p_grp_master_id    in number,
        p_mpd_mp_master_id in number,
        p_mpd_message_id   in number
    );

    procedure product_grp_unlinked (
        p_grp_master_id    in number,
        p_mpd_mp_master_id in number,
        p_mpd_message_id   in number
    );

   -- Scientific Ingredient Group (Manual SP) events
    procedure sci_ing_grp_created (
        p_sci_ing_grp_id in number,
        p_mpd_message_id in number
    );

    procedure sci_ing_grp_created (
        p_master_id in number,
        p_revision  in number
    );

    procedure sci_ing_grp_updated (
        p_sci_ing_grp_id in number,
        p_mpd_message_id in number
    );

    procedure sci_ing_grp_updated (
        p_master_id in number,
        p_revision  in number
    );

    procedure sci_ing_grp_nullified (
        p_sci_ing_grp_id in number,
        p_mpd_message_id in number
    );

    procedure sci_ing_grp_nullified (
        p_master_id in number,
        p_revision  in number
    );

    procedure sci_ing_grp_denullified (
        p_sci_ing_grp_id in number,
        p_mpd_message_id in number
    );

    procedure sci_ing_grp_denullified (
        p_master_id in number,
        p_revision  in number
    );

   -- Substance Groups
    procedure substance_grp_created (
        p_substance_group_id in number,
        p_mpd_message_id     in number
    );

    procedure substance_grp_created (
        p_master_id in number,
        p_revision  in number
    );

    procedure substance_grp_updated (
        p_substance_group_id in number,
        p_mpd_message_id     in number
    );

    procedure substance_grp_updated (
        p_master_id in number,
        p_revision  in number
    );

    procedure substance_grp_nullified (
        p_substance_group_id in number,
        p_mpd_message_id     in number
    );

    procedure substance_grp_nullified (
        p_master_id in number,
        p_revision  in number
    );

    procedure substance_grp_denullified (
        p_substance_group_id in number,
        p_mpd_message_id     in number
    );

    procedure substance_grp_denullified (
        p_master_id in number,
        p_revision  in number
    );

    procedure substance_grp_linked (
        p_substance_group_id in number,
        p_substance_id       in number,
        p_mpd_message_id     in number
    );

    procedure substance_grp_unlinked (
        p_substance_group_id in number,
        p_substance_id       in number,
        p_mpd_message_id     in number
    );

   -- Unspecific Terms
    procedure unspecific_term_created (
        p_unspecific_term_id in number,
        p_user_id            in varchar2,
        p_mpd_message_id     in number
    );

    procedure unspecific_term_updated (
        p_unspecific_term_id in number,
        p_user_id            in varchar2,
        p_mpd_message_id     in number
    );

    procedure unspecific_term_nullified (
        p_unspecific_term_id in number,
        p_user_id            in varchar2,
        p_mpd_message_id     in number
    );

    procedure unspecific_term_denullified (
        p_unspecific_term_id in number,
        p_user_id            in varchar2,
        p_mpd_message_id     in number
    );

--   -- Wrappers for bad naming backwards compatibility
--   -- Rename with Apex to Unspecific
--   PROCEDURE INSPECIFIC_TERM_CREATED (p_Inspecific_Term_ID IN NUMBER, p_User_ID IN VARCHAR2);
--   PROCEDURE INSPECIFIC_TERM_CREATED (p_Inspecific_Term_ID IN NUMBER);
--   PROCEDURE INSPECIFIC_TERM_UPDATED (p_Inspecific_Term_ID IN NUMBER, p_User_ID IN VARCHAR2);
--   PROCEDURE INSPECIFIC_TERM_UPDATED (p_Inspecific_Term_ID IN NUMBER);
--   PROCEDURE INSPECIFIC_TERM_NULLIFIED (p_Inspecific_Term_ID IN NUMBER, p_User_ID IN VARCHAR2);
--   PROCEDURE INSPECIFIC_TERM_NULLIFIED (p_Inspecific_Term_ID IN NUMBER);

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

   -- MedDRA synonyms
    procedure meddra_synonym_created (
        p_synonym_id in number,
        p_user       in varchar2
    );

    procedure meddra_synonym_updated (
        p_synonym_id in number,
        p_user       in varchar2
    );

    procedure meddra_synonym_nullified (
        p_synonym_id in number,
        p_user       in varchar2
    );

    procedure meddra_synonym_denullified (
        p_synonym_id in number,
        p_user       in varchar2
    );

   -- *** Incidents ***

   -- ICSRs
    procedure icsr_created (
        p_master_id in number,
        p_revision  in number
    );
   --PROCEDURE ICSR_UPDATED (p_Safety_Report_ID IN NUMBER);   -- FIX LATER
    procedure icsr_updated (
        p_master_id in number,
        p_revision  in number
    );

   -- MIRs
    procedure mir_created (
        p_mir_incident_id in number
    );

    procedure mir_created (
        p_master_id in number,
        p_revision  in number
    );

    procedure mir_updated (
        p_mir_incident_id in number
    );

    procedure mir_updated (
        p_master_id in number,
        p_revision  in number
    );

    procedure mir_fsca_created (
        p_mir_incident_id in number
    );

    procedure mir_fsca_created (
        p_master_id in number,
        p_revision  in number
    );

    procedure mir_fsca_updated (
        p_mir_incident_id in number
    );

    procedure mir_fsca_updated (
        p_master_id in number,
        p_revision  in number
    );

   -- For special ad-hoc use
end event_management;
/

