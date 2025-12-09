-- liquibase formatted sql
-- changeset HALO:1764246438912 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\excel_data_load_dm.sql
-- sqlcl_snapshot src/database/halo/package_specs/excel_data_load_dm.sql:null:5253a0105169e89cec99ecb2adcaf4c6f4edae02:create

create or replace package halo.excel_data_load_dm is
/******************************************************************************
   NAME:       EXCEL_DATA_LOAD_DM
   PURPOSE:    This is to load data into HALO for CSL data migration
   AUTHOR:     Sudarshan Hegde
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------   
   1.0        05-Sep-2022 Sudarshan  1. Created this package HLP-2163,
              09-Sep-2022 Sudarshan  1. Change done for PV oversight HLP-2164
******************************************************************************/
   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'CSL_DATA_LOAD';
    k_package_name constant varchar2(50 char) := 'EXCEL_DATA_LOAD_DM';
   --QEOPS
    k_qeops_vend_serv_delimiter constant varchar2(5 char) := ';#';
    function get_product_id (
        p_product_name in varchar2
    ) return number;

    function get_territory_id (
        p_territory_name in varchar2
    ) return number;

    function get_orgentity_id (
        p_orgentity_name in varchar2
    ) return number;

    function get_user_id (
        p_user_name in varchar2
    ) return varchar2;

    procedure gom_load_qeops_dm (
        p_company_name              in varchar2,
        p_sap_no                    in varchar2,
        p_vendor_id                 in varchar2,
        p_vendor_services           in varchar2,
        p_detail_service_descrip    in varchar2,
        p_exp_start_date            in varchar2,
        p_pre_exist_vendor_det      in varchar2,
        p_exp_exist_vendor          in varchar2,
        p_program_info              in varchar2,
        p_program_no_of_patient     in varchar2,
        p_pva_decision              in varchar2,
        p_pva_decision_comments     in varchar2,
        p_qual_decision             in varchar2,
        p_qual_decision_comment     in varchar2,
        p_type_of_q                 in varchar2,
        p_vendor_risk_score         in number,
        p_qual_statement            in varchar2,
        p_mgmt_plan_comment         in varchar2,
        p_date_q_sent_vendor        in varchar2,
        p_date_completed_q_from_ven in varchar2,
        p_init_assess_result        in varchar2,
        p_assess_activity           in varchar2,
        p_assess_type               in varchar2,
        p_vendor_status             in varchar2
    );

    procedure gom_load_pv_oversight_dm (
        p_companion_no                in varchar2,
        p_forward_case_rpts           in varchar2,
        p_forward_ser_case_rpts       in number,
        p_forward_ser_case_rpts_type  in varchar2,
        p_forward_non_ser_case_rpts   in number,
        p_forward_non_ser_case_type   in varchar2,
        p_reg_rpts                    in varchar2,
        p_reg_rpts_days               in number,
        p_reg_rpts_type               in varchar2,
        p_reconciliation              in varchar2,
        p_lit_surveillance            in varchar2,
        p_lit_surveillance_days       in number,
        p_lit_surveillance_type       in varchar2,
        p_lit_surveillance_trans      in number,
        p_lit_surveillance_trans_type in varchar2,
        p_submission_agg_rpt          in varchar2,
        p_submission_agg_rpt_days     in number,
        p_submission_agg_rpt_type     in varchar2,
        p_notify_signi_sfty_issue     in varchar2,
        p_notify_urg_sfty_info_days   in number,
        p_notify_urg_sfty_info_type   in varchar2,
        p_submit_urg_sfty_info        in varchar2,
        p_submit_urg_sfty_info_days   in number,
        p_submit_urg_sfty_info_type   in varchar2,
        p_comm_local_auth             in varchar2,
        p_comm_local_auth_days        in number,
        p_comm_local_auth_type        in varchar2,
        p_sub_rmp_loc_auth            in varchar2,
        p_comm_sfty_signal            in varchar2,
        p_sub_final_study_rpt         in varchar2,
        p_sub_final_study_rpt_days    in number,
        p_sub_final_study_rpt_type    in varchar2,
        p_quality_system              in varchar2,
        p_quality_sys_anual_ret       in varchar2,
        p_quality_sys_src_verify      in varchar2
    );

    procedure gom_load_pva_tracker_dm (
        p_agreement_number      in varchar2,
        p_master_type           in varchar2,
        p_role_group            in varchar2,
        p_comments              in varchar2,
        p_product_name          in varchar2,
        p_territories           in varchar2,
        p_business_relation     in varchar2,
        p_old_pva_repo          in varchar2,
        p_version               in varchar2,
        p_old_pva_repo_comments in varchar2,
        p_pva_temp_version      in varchar2,
        p_sp_requirement        in varchar2,
        p_unlic_comments        in varchar2,
        p_outlic_comments       in varchar2
    );

    procedure gom_load_recon_schedule_dm (
        p_recon_title           in varchar2,
        p_respon_org            in varchar2,
        p_respon_person         in varchar2,
        p_recon_freq            in varchar2,
        p_recon_partner_name    in varchar2,
        p_recon_partner_email   in varchar2,
        p_country               in varchar2,
        p_recon_partner_pva_no  in varchar2,
        p_recon_respon          in varchar2,
        p_comments              in varchar2,
        p_recon_int_grp_mailbox in varchar2
    );

end;
/

