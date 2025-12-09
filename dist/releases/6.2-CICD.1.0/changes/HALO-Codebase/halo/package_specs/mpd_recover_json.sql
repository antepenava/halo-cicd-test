-- liquibase formatted sql
-- changeset HALO:1764324905427 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\mpd_recover_json.sql
-- sqlcl_snapshot src/database/halo/package_specs/mpd_recover_json.sql:null:1d4ddd01f9dc09562b06f3f5ee9a3b6202fb2e11:create

create or replace package halo.mpd_recover_json as
/******************************************************************************
   NAME:       MPD_RECOVER_JSON
   PURPOSE:    Import of Products + Entities in JSON format
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.1        2023/07/03  lomaxd     2. Added functionality to be able to restore/reprocess/reload Organisations and their original codes.
   1.0        2022/10/03  lomaxd     1. Created this package cloned from MPD_IMPORT_JSON
******************************************************************************/

   -- Debug switches
    k_save_msg_clobs constant number := 1;   -- Can't use Boolean in SQL

   -- Config switches
    k_prd_uom_mandatory constant boolean := false;
    k_org_deduplicate constant boolean := false;
    k_reprocess_reuse_failed_msg_default constant boolean := true;

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'MPD';
    k_package_name constant varchar2(50 char) := 'MPD_RECOVER_JSON';

   -- Scheduled job details
    k_job_name constant varchar2(50 char) := 'JOB_MPD_RECOVER_JSON';
    k_job_str constant varchar2(2000 char) := 'MPD_RECOVER_JSON.DO_ALL;';

   -- Entity Types
    k_entity_type_source constant varchar2(10 char) := 'SRC';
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
    k_entity_type_mp_grp constant varchar2(10 char) := 'MPG';
    k_entity_type_license constant varchar2(10 char) := 'LIC';
    k_entity_type_link_mp_license constant varchar2(10 char) := 'MPLIC';
    k_entity_type_link_mp_grp constant varchar2(10 char) := 'MPGRP';

   -- Operation Result handling:  Status
    k_result_status_pass constant varchar2(10 char) := 'PASS';
    k_result_status_warn constant varchar2(10 char) := 'WARN';
    k_result_status_fail constant varchar2(10 char) := 'FAIL';
    k_result_status_error constant varchar2(10 char) := 'ERROR';

   -- Operation Result handling:  Code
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
    k_result_code_admin_route_in_use constant number := 200;
    k_result_code_pharm_form_in_use constant number := 201;
    k_result_code_atc_code_in_use constant number := 202;
    k_result_code_substance_in_use constant number := 203;
    k_result_code_mfl_in_use constant number := 204;
    type clob_array_type is
        table of clob;

   -- Exception handling
    ex_business_rule_violation exception;
    pragma exception_init ( ex_business_rule_violation, -20001 );
    k_ex_business_rule_violation constant number := -20001;

   -- LOCAL VERSIONS of Import routines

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

    function import_mpd_msg (
        p_mpd_msg_json in clob
    ) return clob;

   -- Reprocessing
    procedure recover_devids;

    procedure reprocess_missing_org_msgs (
        p_last_status in varchar2,
        p_from_date   in timestamp,
        p_to_date     in timestamp,
        p_reuse_msg   in boolean
    );

   -- Recovery jobs
    procedure do_all;

    procedure do_all_background;

end mpd_recover_json;
/

