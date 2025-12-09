-- liquibase formatted sql
-- changeset HALO:1764324900645 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\mpd_import_json.sql
-- sqlcl_snapshot src/database/halo/package_specs/mpd_import_json.sql:null:9fcd3bae591115d045ddf3dbe5b0dd3da20cd39b:create

create or replace package halo.mpd_import_json as
/******************************************************************************
   NAME:       MPD_IMPORT_JSON
   PURPOSE:    Import of Products + Entities in JSON format
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.7        2023/12/20  lomaxd     14. Added exception for authentication.
   1.6        2023/11/15  lomaxd     13. Added constants for HALO_CODE_PHARM_FORM validation.
   1.5        2023/09/14  lomaxd     14. Added Unspecific Term import.  (v5+)
   1.47       2023/09/11  lomaxd     12. Removed p_MPD_Msg_JSON from overload/wrapper.
   1.46       2023/09/08  lomaxd     11. Added DELETE_FAILED_MSGS.
   1.45       2023/07/03  lomaxd     10. Added overload for Message reprocessing.
   1.44       2023/05/21  lomaxd     9. Added constant k_BR_SUB_NAMES_NON_DEP_PREF_SN_MANDATORY for dodgy MHRA Substances
   1.43       2023/05/15  lomaxd     8. Added new constant for DEBUG_NO_ROLLBACK.  Added reprocess same Msg ID.
   1.42       2023/03/29  lomaxd     7. Added new procedures for managing failed migrations.
   1.41       2023/02/08  lomaxd     6. HLP-2099: Added constant for duplicate Substance Group name, and for Substance Group link.
   1.4        2023/02/06  lomaxd     5. Added new procedure, made function a wrapper.  Return HTTP Response code.
   1.3        2023/01/18  lomaxd     4. Moved Operation Types into here from MPD_LOOKUPS.  Added more result codes.
   1.2        2022/08/18  lomaxd     3. Added entity types for links to disambiguate
   1.1        2022/05/26  lomaxd     2. Added exceptions for NOM CS + Value
   1.0        2021/10/13  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'MPD';
    k_package_name constant varchar2(50 char) := 'MPD_IMPORT_JSON';

   -- Config switches
    k_prd_uom_mandatory constant boolean := false;
    k_org_deduplicate constant boolean := false;
    k_debug_no_rollback constant boolean := false;
    k_reprocess_reuse_failed_msg_default constant boolean := true;
    k_detect_duplicate_msgs constant boolean := true;
    k_br_sub_names_non_dep_pref_sn_mandatory constant boolean := false;
                                       
   -- Operation Types                  
    k_operation_type_unknown constant number := 0;
    k_operation_type_create constant number := 1;
    k_operation_type_update constant number := 2;
   --k_OPERATION_TYPE_WITHDRAW                     CONSTANT NUMBER := 4;
    k_operation_type_nullify constant number := 5;
    k_operation_type_link constant number := 8;
    k_operation_type_unlink constant number := 9;

   -- Entity Types
    k_entity_type_source constant varchar2(10 char) := 'SRC';
    k_entity_type_unspecific_term constant varchar2(10 char) := 'UNS';
    k_entity_type_organisation constant varchar2(10 char) := 'ORG';
    k_entity_type_admin_route constant varchar2(10 char) := 'ADM';
    k_entity_type_pharm_form constant varchar2(10 char) := 'PHF';
    k_entity_type_atc constant varchar2(10 char) := 'ATC';
    k_entity_type_substance constant varchar2(10 char) := 'SUB';
    k_entity_type_sub_grp constant varchar2(10 char) := 'SBG';
    k_entity_type_mfl constant varchar2(10 char) := 'MFL';
    k_entity_type_product constant varchar2(10 char) := 'PRD';
    k_entity_type_device constant varchar2(10 char) := 'DEV';
    k_entity_type_internal_sp constant varchar2(10 char) := 'SP';
    k_entity_type_internal_pi constant varchar2(10 char) := 'PI';
    k_entity_type_sci_ing_grp constant varchar2(10 char) := 'SIG';
    k_entity_type_mp_grp constant varchar2(10 char) := 'PGR';
    k_entity_type_license constant varchar2(10 char) := 'LIC';
    k_entity_type_link_mp_license constant varchar2(10 char) := 'MPLIC';
    k_entity_type_link_mp_grp constant varchar2(10 char) := 'MPGRP';
    k_entity_type_link_sub_grp constant varchar2(10 char) := 'SUBGRP';

   -- Operation Result handling:  Status
    k_result_status_pass constant varchar2(10 char) := 'PASS';
    k_result_status_warn constant varchar2(10 char) := 'WARN';
    k_result_status_fail constant varchar2(10 char) := 'FAIL';
    k_result_status_error constant varchar2(10 char) := 'ERROR';

   -- Operation Result handling:  Code
   -- N.B. Append to end but do not renumber!
    k_result_code_pass constant number := 101;
    k_result_code_missing_operation_type constant number := 102;
    k_result_code_invalid_operation_type constant number := 103;
    k_result_code_missing_halo_code constant number := 104;
    k_result_code_invalid_halo_code constant number := 105;
    k_result_code_missing_atc_code constant number := 106;
    k_result_code_invalid_atc_code constant number := 107;
    k_result_code_missing_halo_code_source constant number := 108;
    k_result_code_invalid_halo_code_source constant number := 109;
    k_result_code_missing_term_type_code constant number := 110;
    k_result_code_invalid_term_type_code constant number := 111;
    k_result_code_missing_meddra_code constant number := 112;
    k_result_code_invalid_meddra_code constant number := 113;
    k_result_code_missing_meddra_level constant number := 114;
    k_result_code_invalid_meddra_level constant number := 115;
    k_result_code_missing_meddra_version constant number := 116;
    k_result_code_invalid_meddra_version constant number := 117;
    k_result_code_missing_sub_type_code constant number := 118;
    k_result_code_invalid_sub_type_code constant number := 119;
    k_result_code_missing_parent_sub_code constant number := 120;
    k_result_code_invalid_parent_sub_code constant number := 121;
    k_result_code_missing_org_type constant number := 122;
    k_result_code_invalid_org_type constant number := 123;
    k_result_code_missing_halo_code_admin_route constant number := 124;
    k_result_code_invalid_halo_code_admin_route constant number := 125;
    k_result_code_missing_halo_code_substance constant number := 124;
    k_result_code_invalid_halo_code_substance constant number := 125;
    k_result_code_missing_ingredient_role constant number := 126;
    k_result_code_invalid_ingredient_role constant number := 127;
    k_result_code_missing_low_amt_numer_unit constant number := 128;
    k_result_code_invalid_low_amt_numer_unit constant number := 129;
    k_result_code_missing_low_amt_denom_unit constant number := 130;
    k_result_code_invalid_low_amt_denom_unit constant number := 131;
    k_result_code_missing_high_amt_numer_unit constant number := 132;
    k_result_code_invalid_high_amt_numer_unit constant number := 133;
    k_result_code_missing_high_amt_denom_unit constant number := 134;
    k_result_code_invalid_high_amt_denom_unit constant number := 135;
    k_result_code_missing_prd_type_code constant number := 136;
    k_result_code_invalid_prd_type_code constant number := 137;
    k_result_code_insufficient_substance_count constant number := 138;
    k_result_code_missing_application_type_code constant number := 139;
    k_result_code_invalid_application_type_code constant number := 140;
    k_result_code_missing_auth_proc_code constant number := 141;
    k_result_code_invalid_auth_proc_code constant number := 142;
    k_result_code_missing_auth_status_code constant number := 143;
    k_result_code_invalid_auth_status_code constant number := 144;
    k_result_code_missing_legal_basis_code constant number := 145;
    k_result_code_invalid_legal_basis_code constant number := 146;
    k_result_code_missing_mah_org_code constant number := 147;
    k_result_code_invalid_mah_org_code constant number := 148;
    k_result_code_missing_marketing_status_code constant number := 149;
    k_result_code_invalid_marketing_status_code constant number := 150;
    k_result_code_missing_ross_flag constant number := 151;
    k_result_code_invalid_ross_flag constant number := 152;
    k_result_code_missing_lic_auth_num constant number := 153;
    k_result_code_missing_nvt_code constant number := 154;
    k_result_code_invalid_nvt_code constant number := 155;
    k_result_code_missing_parent_halo_code constant number := 156;
    k_result_code_invalid_parent_halo_code constant number := 157;
    k_result_code_missing_halo_code_mp constant number := 158;
    k_result_code_invalid_halo_code_mp constant number := 159;
    k_result_code_missing_auth_type_code constant number := 160;
    k_result_code_invalid_auth_type_code constant number := 161;
    k_result_code_sub_multiple_pref_names constant number := 162;
    k_result_code_missing_nom_cs constant number := 163;
    k_result_code_missing_nom_val constant number := 164;
    k_result_code_missing_useful_field constant number := 165;
    k_result_code_missing_halo_code_mp_grp constant number := 166;
    k_result_code_invalid_halo_code_mp_grp constant number := 167;
    k_result_code_missing_halo_code_license constant number := 168;
    k_result_code_invalid_halo_code_license constant number := 169;
    k_result_code_missing_owner_org_code constant number := 170;
    k_result_code_invalid_owner_org_code constant number := 171;
    k_result_code_missing_mfr_org_code constant number := 172;
    k_result_code_invalid_mfr_org_code constant number := 173;
    k_result_code_missing_organisation_code constant number := 174;
    k_result_code_invalid_organisation_code constant number := 175;
    k_result_code_missing_parent_org_code constant number := 176;
    k_result_code_invalid_parent_org_code constant number := 177;
    k_result_code_missing_sci_ing_grp_code constant number := 178;
    k_result_code_invalid_sci_ing_grp_code constant number := 179;
    k_result_code_missing_parent_sci_ing_grp_code constant number := 180;
    k_result_code_invalid_parent_sci_ing_grp_code constant number := 181;
    k_result_code_missing_sender_local_code constant number := 182;
    k_result_code_invalid_sender_local_code constant number := 183;
    k_result_code_dup_sender_local_code constant number := 184;
    k_result_code_dup_mp_grp_name constant number := 185;
    k_result_code_dup_sub_pref_name constant number := 186;
    k_result_code_dup_sub_name constant number := 187;
    k_result_code_dup_atc_code constant number := 188;
    k_result_code_dup_sub_grp_name constant number := 189;
    k_result_code_missing_sub_grp_type_code constant number := 190;
    k_result_code_invalid_sub_grp_type_code constant number := 191;
    k_result_code_missing_sub_halo_code constant number := 192;
    k_result_code_invalid_sub_halo_code constant number := 193;
    k_result_code_no_sub_pref_name constant number := 194;
    k_result_code_missing_halo_code_pharm_form constant number := 195;
    k_result_code_invalid_halo_code_pharm_form constant number := 196;
    k_result_code_admin_route_in_use constant number := 200;
    k_result_code_pharm_form_in_use constant number := 201;
    k_result_code_atc_code_in_use constant number := 202;
    k_result_code_substance_in_use constant number := 203;
    k_result_code_mfl_in_use constant number := 204;
    k_result_code_message_duplicated constant number := 900;
    type clob_array_type is
        table of clob;

   -- Exception handling
    ex_business_rule_violation exception;
    ex_not_authenticated exception;
    pragma exception_init ( ex_business_rule_violation, -20001 );
    pragma exception_init ( ex_not_authenticated, -20002 );
    k_ex_business_rule_violation constant number := -20001;
    k_ex_not_authenticated constant number := -20002;

   -- Allow use in SQL
    function build_msg_results_ack (
        p_msg_pk           in number,
        p_entity_type_code in varchar2
    ) return clob;
   
   -- Import from JSON functions
    procedure import_organisation (
        p_json_text in clob,
        p_msg_pk    in number
    );

    procedure import_source (
        p_json_text in clob,
        p_msg_pk    in number
    );

    procedure import_admin_route (
        p_json_text in clob,
        p_msg_pk    in number
    );

    procedure import_pharm_form (
        p_json_text in clob,
        p_msg_pk    in number
    );

    procedure import_substance (
        p_json_text in clob,
        p_msg_pk    in number
    );

    procedure import_atc (
        p_json_text in clob,
        p_msg_pk    in number
    );

    procedure import_mfl (
        p_json_text in clob,
        p_msg_pk    in number
    );

    procedure import_mp (
        p_json_text in clob,
        p_msg_pk    in number
    );

    procedure import_license (
        p_json_text in clob,
        p_msg_pk    in number
    );
   --PROCEDURE IMPORT_MP_LICENSE (p_JSON_Text IN CLOB);
    procedure import_mp_grp (
        p_json_text in clob,
        p_msg_pk    in number
    );

    procedure import_manual_pi (
        p_json_text in clob,
        p_msg_pk    in number
    );

    procedure import_manual_sp (
        p_json_text in clob,
        p_msg_pk    in number
    );

    procedure import_mpd_msg (
        p_mpd_msg_json in clob,
        p_reponse_json out clob,
        p_status_code  out number
    );   -- API
    procedure import_mpd_msg_int (
        p_mpd_message_id in number,
        p_reponse_json   out clob,
        p_status_code    out number
    );   -- Internal use only
    function import_mpd_msg (
        p_mpd_msg_json in clob
    ) return clob;  -- API as function

   -- New procs for managing failed migrations
    procedure reprocess_failed_msgs (
        p_entity_type in varchar2,
        p_from_date   in timestamp,
        p_to_date     in timestamp,
        p_reuse_msg   in boolean
    );

    procedure reprocess_failed_msgs;

    procedure reprocess_msg (
        p_mpd_message_id in number
    );

    procedure delete_failed_msgs;

    procedure recompile_me;
   --
    procedure link_grp_mp (
        p_json_text in clob,
        p_msg_pk    in number
    );

    procedure link_mp_license (
        p_json_text in clob,
        p_msg_pk    in number
    );

end mpd_import_json;
/

