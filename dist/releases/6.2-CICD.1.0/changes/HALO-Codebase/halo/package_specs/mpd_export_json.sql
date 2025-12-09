-- liquibase formatted sql
-- changeset HALO:1764324900455 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\mpd_export_json.sql
-- sqlcl_snapshot src/database/halo/package_specs/mpd_export_json.sql:null:e469d5860b8ce54329c554a638290d778357c24c:create

create or replace package halo.mpd_export_json as
/******************************************************************************
   NAME:       MPD_EXPORT_JSON
   PURPOSE:    Export of Products + Entities in JSON format
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.4        2023/12/29  lomaxd     5. Added API_PROCESS_REQUEST for parameter extraction to simplify REST APIs.
   1.3        2023/12/29  lomaxd     4. Replaced resume Master ID for resume HALO_CODE for consistency.
   1.2        2022/07/27  lomaxd     3. Added missing Sci. Ing. Group and MP APIs
   1.1        2022/07/08  lomaxd     2. Added missing Device Product API
   1.0        2021/10/13  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'MPD';
    k_package_name constant varchar2(50 char) := 'MPD_EXPORT_JSON';
   
   -- Other
    k_page_size constant number := 3000;
    k_debug_return_real_errors constant boolean := true;
    k_friendly_error_message constant varchar2(4000 char) := 'An unexpected error has occurred which the MPD API was unable to handle.  There is no acknowledgement/response to return.  Please report this to support@insife.com with details of your message.  We are sorry for any inconvenience caused.'
    ;

   -- Helpers to get codes where there is a 1:1 mapping only
    function get_unique_mpid_for_pi (
        p_pi_id in number
    ) return varchar2;

    function get_unique_mpid_for_pi (
        p_halo_code in varchar2
    ) return varchar2;

    function get_unique_phpid_for_pi (
        p_pi_id in number
    ) return varchar2;

    function get_unique_phpid_for_pi (
        p_halo_code in varchar2
    ) return varchar2;

    function get_unique_mp_for_mpid (
        p_mpid in varchar2
    ) return number;

    function get_unique_pp_for_phpid (
        p_phpid in varchar2
    ) return number;
   --FUNCTION GET_UNIQUE_PP_FOR_DEVID (p_DEVID IN VARCHAR2) RETURN NUMBER;
   --FUNCTION GET_MPD_WRAPPER_MSG (p_MPD_JSON IN CLOB) RETURN CLOB;
   
   -- Substance Group
    function get_sub_group_json_by_pk (
        p_sub_grp_id in number
    ) return clob;

    function get_1sub_group_json (
        p_halo_code in varchar2
    ) return clob;

    function get_sub_group_json (
        p_halo_code_list in varchar2
    ) return clob;

    function get_sub_grps_for_sub (
        p_substance_id in number
    ) return clob;

    function get_sub_parent_code (
        p_substance_id in number
    ) return varchar2;
   
   -- Substance
    function get_substance_name_misspellings_json (
        p_substance_name_id in number
    ) return clob;

    function get_substance_names_json (
        p_substance_id in number
    ) return clob;

    function get_substance_subids_json (
        p_substance_id in number
    ) return clob;

    function get_substance_json_by_pk (
        p_substance_id in number
    ) return clob;

    function get_1substance_json (
        p_halo_code in varchar2
    ) return clob;
   --FUNCTION GET_SUBSTANCE_JSON (p_Master_ID IN NUMBER, p_Revision IN NUMBER) RETURN CLOB;
    function get_substance_json (
        p_halo_code_list in varchar2
    ) return clob;   
   --FUNCTION GET_SUBSTANCE_BY_NAME (p_Substance_Name_Variation IN VARCHAR2) RETURN VARCHAR2;
    function get_substance_by_name_json (
        p_substance_name_variation in varchar2
    ) return clob;
   
   -- Standard Terminology
    function get_1admin_route_json (
        p_halo_code in varchar2
    ) return clob;

    function get_admin_route_json (
        p_halo_code_list in varchar2
    ) return clob;

    function get_1pharm_form_json (
        p_halo_code in varchar2
    ) return clob;

    function get_pharm_form_json (
        p_halo_code_list in varchar2
    ) return clob;

    function get_1atc_json (
        p_atc_code in varchar2
    ) return clob;

    function get_atc_json (
        p_atc_code_list in varchar2
    ) return clob;

    function get_1mfl_json (
        p_halo_code in varchar2
    ) return clob;

    function get_mfl_json (
        p_halo_code_list in varchar2
    ) return clob;

    function get_1source_json (
        p_halo_code in varchar2
    ) return clob;

    function get_source_json (
        p_halo_code_list in varchar2
    ) return clob;
   
   -- Scientific Product
    function get_sp_ings_json_by_pk (
        p_sp_id in number
    ) return clob;

    function get_sp_json_by_pk (
        p_sp_id in number
    ) return clob;

    function get_1sp_json (
        p_halo_code in varchar2
    ) return clob;

    function get_sp_json (
        p_halo_code_list in varchar2
    ) return clob;
   
   -- SP for PI
    function get_sp_for_pi_list_only_by_pk (
        p_pi_id in number
    ) return clob;

    function get_sp_for_pi_json_by_pk (
        p_pi_id in number
    ) return clob;

    function get_sp_for_pi_json (
        p_halo_code in varchar2
    ) return clob;
   
    -- SP for PP
    function get_sp_for_mp_pp_json_by_pk (
        p_mp_pp_id in number
    ) return clob;

    function get_sp_for_mp_pp_json (
        p_halo_code in varchar2
    ) return clob;
   
   -- PI for SP
    function get_pi_for_sp_json_by_pk (
        p_sp_id in number
    ) return clob;

    function get_pi_for_sp_json (
        p_halo_code in varchar2
    ) return clob;
   
   -- Product Index
    function get_1pi_json (
        p_halo_code in varchar2
    ) return clob;

    function get_pi_json_by_pk (
        p_pi_id in number
    ) return clob;

    function get_pi_json (
        p_halo_code_list in varchar2
    ) return clob;
   --FUNCTION GET_PI_BY_NAME (p_Product_Name_Variation IN VARCHAR2) RETURN VARCHAR2;
   
   -- MP for PI
    function get_mp_for_pi_list_only_by_pk (
        p_pi_id in number
    ) return clob;

    function get_mp_for_pi_json_by_pk (
        p_pi_id in number
    ) return clob;

    function get_mp_for_pi_json (
        p_halo_code in varchar2
    ) return clob;
   
   -- PI for MP
   --FUNCTION GET_PI_FOR_MP_JSON_BY_PK (p_MP_ID IN NUMBER) RETURN CLOB;  -- Replaced/Combined
    function get_pi_for_mp_json (
        p_halo_code in varchar2
    ) return clob;

   -- Licenses for Products (separate entity)
    function get_1license_json (
        p_halo_code in varchar2
    ) return clob;

    function get_license_json (
        p_master_id in number,
        p_revision  in number
    ) return clob;

    function get_license_json (
        p_halo_code_list in varchar2
    ) return clob;
   
   -- Medicinal Product
    function get_mp_names_json (
        p_mp_id in number
    ) return clob;

    function get_mp_mpids_json (
        p_mp_id in number
    ) return clob;

    function get_mp_prev_dev_prd_json (
        p_mp_id in number
    ) return clob;

    function get_mp_ind_json (
        p_mp_id in number
    ) return clob;

    function get_mp_atc_json (
        p_mp_id in number
    ) return clob;

    function get_mp_package_json (
        p_mp_id in number
    ) return clob;

    function get_mp_licenses_json (
        p_mp_id in number
    ) return clob;

    function get_mp_custom_fields_json (
        p_mp_id in number
    ) return clob;

    function get_mp_pp_roa_json (
        p_mp_pp_id in number
    ) return clob;

    function get_mp_pp_ings_json (
        p_mp_pp_id in number
    ) return clob;

    function get_mp_pp_phpids_json (
        p_mp_pp_id in number
    ) return clob;

    function get_mp_pp_json (
        p_mp_id in number
    ) return clob;

    function get_mp_json_by_pk (
        p_mp_id in number
    ) return clob;

    function get_1mp_json (
        p_halo_code in varchar2
    ) return clob;

    function get_mp_json (
        p_halo_code_list in varchar2
    ) return clob;

    function get_mp_json (
        p_master_id in number,
        p_revision  in number
    ) return clob;

   -- Medicinal Product Group
    function get_mp_group_mps_json (
        p_mp_group_id in number
    ) return clob;

    function get_1mp_group_json (
        p_halo_code in varchar2
    ) return clob;

    function get_mp_group_json (
        p_halo_code_list in varchar2
    ) return clob;

    function get_mp_group_json (
        p_master_id in number,
        p_revision  in number
    ) return clob;

   -- Sci. Ing. Group
    function get_sci_ing_group_ings_json (
        p_sci_ing_group_id in number
    ) return clob;

    function get_sci_ing_group_json_by_pk (
        p_sci_ing_group_id in number
    ) return clob;

    function get_1sci_ing_group_json (
        p_halo_code in varchar2
    ) return clob;

    function get_sci_ing_group_json (
        p_halo_code_list in varchar2
    ) return clob;

    function get_sci_ing_group_json (
        p_master_id in number,
        p_revision  in number
    ) return clob;

   -- Devices
    function get_device_devids_json (
        p_device_id in number
    ) return clob;

    function get_device_batches_json (
        p_device_id in number
    ) return clob;

    function get_device_json_by_pk (
        p_device_id in number
    ) return clob;

    function get_1device_json (
        p_halo_code in varchar2
    ) return clob;

    function get_device_json (
        p_halo_code_list in varchar2
    ) return clob;

    function get_device_json (
        p_master_id in number,
        p_revision  in number
    ) return clob;

   -- Lists
    function get_admin_route_list_json (
        p_date_from        in date,
        p_date_to          in date,
        p_resume_halo_code in varchar2
    ) return clob;

    function get_pharm_form_list_json (
        p_date_from        in date,
        p_date_to          in date,
        p_resume_halo_code in varchar2
    ) return clob;

    function get_atc_list_json (
        p_date_from       in date,
        p_date_to         in date,
        p_resume_atc_code in varchar2
    ) return clob;

    function get_mfl_list_json (
        p_date_from        in date,
        p_date_to          in date,
        p_resume_halo_code in varchar2
    ) return clob;

    function get_source_list_json (
        p_date_from        in date,
        p_date_to          in date,
        p_resume_halo_code in varchar2
    ) return clob;

    function get_pi_list_json (
        p_date_from        in date,
        p_date_to          in date,
        p_resume_halo_code in varchar2
    ) return clob;

    function get_sp_list_json (
        p_date_from        in date,
        p_date_to          in date,
        p_resume_halo_code in varchar2
    ) return clob;

    function get_sub_list_json (
        p_date_from        in date,
        p_date_to          in date,
        p_resume_halo_code in varchar2
    ) return clob;

    function get_pi_by_name_json (
        p_product_name_variation in varchar2
    ) return clob;

   -- Lists (Mastered)
    function get_device_list_json (
        p_date_from         in date,
        p_date_to           in date,
        p_approved_revision in number,
        p_resume_halo_code  in varchar2
    ) return clob;

    function get_license_list_json (
        p_date_from         in date,
        p_date_to           in date,
        p_approved_revision in number,
        p_resume_halo_code  in varchar2
    ) return clob;

    function get_sci_ing_group_list_json (
        p_date_from         in date,
        p_date_to           in date,
        p_approved_revision in number,
        p_resume_halo_code  in varchar2
    ) return clob;

    function get_sub_grp_list_json (
        p_date_from         in date,
        p_date_to           in date,
        p_approved_revision in number,
        p_resume_halo_code  in varchar2
    ) return clob;

    function get_mp_list_json (
        p_date_from         in date,
        p_date_to           in date,
        p_approved_revision in number,
        p_resume_halo_code  in varchar2
    ) return clob;

    function get_mp_group_list_json (
        p_date_from         in date,
        p_date_to           in date,
        p_approved_revision in number,
        p_resume_halo_code  in varchar2
    ) return clob;

   -- Lookups
    function lookup_admin_route_list_json (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return clob;

    function lookup_device_list_json (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return clob;

    function lookup_license_list_json (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return clob;

    function lookup_mfl_list_json (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return clob;

    function lookup_mp_group_list_json (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return clob;

    function lookup_mp_list_json (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return clob;

    function lookup_pharm_form_list_json (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return clob;

    function lookup_sci_ing_grp_list_json (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return clob;

    function lookup_source_list_json (
        p_sender_local_code in varchar2
    ) return clob;

    function lookup_substance_list_json (
        p_halo_code_source  in varchar2,
        p_sender_local_code in varchar2
    ) return clob;

   -- API Endpoints
    procedure api_process_request (
        p_json_msg_in     in clob,
        p_method_in       in varchar2,
        p_ack_out         out clob,
        p_status_code_out out number
    );

end mpd_export_json;
/

