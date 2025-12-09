-- liquibase formatted sql
-- changeset HALO:1764324899220 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\icsr_export_json.sql
-- sqlcl_snapshot src/database/halo/package_specs/icsr_export_json.sql:null:c9ee2a30ecaa017c3e995ed935e54c0f408ff3d0:create

create or replace package halo.icsr_export_json as
/******************************************************************************
   NAME:       ICSR_EXPORT_JSON
   PURPOSE:    Export of ICSRs in JSON format
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.4        2024/06/07  lomaxd     6. Added Intermediary lookups as public to be used in SQL.  
   1.3        2023/06/18  psp        5. Added switch to control source workflow (still defaults to 901 for backwards comp.)  
   1.2        2023/02/15  lomaxd     4. HLP-3845: Adding MPID, PHPID, SUBID
  	1.12       2022/08/16  lomaxd     3. Added constant for ICHICSR Constants
   1.1        2022/06/15  lomaxd     2. Pass down the Master_ID + Revision
   1.0        2021/07/29  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'ICSR';
    k_package_name constant varchar2(50 char) := 'ICSR_EXPORT_JSON';
    k_page_size constant number := 3000;
   
   -- Result Flavor
    k_flavor_default constant number := 0;
    k_flavor_analytics constant number := 1;

   -- Core processes
    k_cp_incidents_id constant number := 1;  -- ICSRs (Medicines Incidents)

   -- Workflow IDs for Core Process XXX
    k_wf_ichicsr_id constant varchar2(50 char) := nvl(
        gom_get_common_profile_value('ICSR_EXPORT_JSON', 'Source workflow ID'),
        901
    );
    k_mt_ichicsr_id constant number := 23;   -- ICH ICSR / E2B XML (R3)
    k_task_instance_taskid constant varchar2(50 char) := nvl(
        gom_get_common_profile_value('ICSR_EXPORT_JSON', 'Source task instance task ID'),
        4237
    );

   -- These need to be in the package Specification, because they are used in SQL
    function get_icsr_dev_si_period (
        p_master_id  in number,
        p_revision   in number,
        p_dev_inc_id in number
    ) return clob;

    function get_icsr_dev_similar_inc (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    ) return clob;

    function get_icsr_d_8_r_substance (
        p_master_id in number,
        p_revision  in number,
        p_pat_id    in number
    ) return clob;

    function get_icsr_d_10_8_substance (
        p_master_id in number,
        p_revision  in number,
        p_par_id    in number
    ) return clob;

    function get_drug_src_mpids (
        p_mpd_pi_id        in number,
        p_halo_code_source in varchar2
    ) return clob;  -- Needs to be public for Drug call
    function get_drug_src_mp_phpids (
        p_mpd_pi_id        in number,
        p_halo_code_source in varchar2
    ) return clob;  -- Needs to be public for Drug call
    function get_drug_src (
        p_mpd_pi_id in number
    ) return clob;  -- Needs to be public for Drug call
    function get_drug_substance_src_subids (
        p_halo_code_substance in varchar2,
        p_halo_code_source    in varchar2
    ) return clob;  -- Needs to be public for Drug call
    function get_drug_substance_src (
        p_halo_code_substance in varchar2
    ) return clob;  -- Needs to be public for Drug call
    function get_icsr_g_k_2_3_drug_substances (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_drug_seq_num in number,
        p_flavor       in number
    ) return clob;  -- Needs to be public for Drug call
    function get_icsr_g_k_4_dosages (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_drug_seq_num in number
    ) return clob;  -- Needs to be public for Drug call
    function get_icsr_g_k_7_drug_indications (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_drug_seq_num in number
    ) return clob;  -- Needs to be public for Drug call
    function get_icsr_dev_nb_num (
        p_master_id in number,
        p_revision  in number,
        p_dev_id    in number
    ) return clob;

    function get_icsr_dev_distrib_country (
        p_master_id in number,
        p_revision  in number,
        p_dev_id    in number
    ) return clob;

    function get_icsr_device_mfr_code (
        p_master_id   in number,
        p_revision    in number,
        p_mfr_code_id in number
    ) return clob;

    function get_icsr_dev_mfr_inv (
        p_master_id in number,
        p_revision  in number,
        p_dev_id    in number
    ) return clob;

    function get_icsr_g_k_device (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    ) return clob;

    function get_icsr_g_k_9_i_drug_reactions (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_drug_seq_num in number
    ) return clob;  -- Needs to be public for Drug call
    function get_icsr_g_k_9_i_2_drug_reaction_assessments (
        p_master_id        in number,
        p_revision         in number,
        p_drug_id          in number,
        p_drug_seq_num     in number,
        p_reaction_id      in number,
        p_reaction_seq_num in number
    ) return clob;  -- Needs to be public for Drug Reaction call
    function get_icsr_g_k_10_drug_additionals (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_drug_seq_num in number
    ) return clob;  -- Needs to be public for Drug call
    function get_icsr_reaction_custom_fields (
        p_master_id        in number,
        p_revision         in number,
        p_reaction_id      in number,
        p_reaction_seq_num in number
    ) return clob;
   --FUNCTION GET_BATCH_WRAPPER (p_Unique_ICSR_ID IN NUMBER, p_Flavor IN NUMBER) RETURN CLOB;
   --FUNCTION GET_ICSR_HEADER  (p_Unique_ICSR_ID IN NUMBER, p_Flavor IN NUMBER) RETURN CLOB;
    function get_boolean_code (
        p_text in varchar2
    ) return number;

    function get_intermediary_code (
        p_id in number
    ) return varchar2;

    function get_intermediary_type_code (
        p_id in number
    ) return varchar2;
   
   -- These are intended to be called publicly
   --FUNCTION GET_ICSR_BY_PK (p_Unique_ICSR_ID IN NUMBER, p_Flavor IN NUMBER) RETURN CLOB;
    function get_icsr (
        p_master_id in number,
        p_revision  in number,
        p_flavor    in number
    ) return clob;

    function get_icsr (
        p_master_id in number,
        p_flavor    in number
    ) return clob;
   --FUNCTION GET_HALO_ICSR_MSG_BY_PK (p_Unique_ICSR_ID IN NUMBER, p_Flavor IN NUMBER) RETURN CLOB;
    function get_halo_icsr_msg (
        p_master_id in number,
        p_revision  in number,
        p_flavor    in number
    ) return clob;

    function get_halo_icsr_msg (
        p_master_id in number,
        p_flavor    in number
    ) return clob;

    function get_halo_icsr_msg (
        p_master_id_list in varchar2,
        p_flavor         in number
    ) return clob;

    function get_halo_icsr_msg (
        p_request_json in clob
    ) return clob;
   --FUNCTION GET_HALO_ICSR_LIST_MSG (p_Date_From IN DATE, p_Date_To IN DATE, p_Last_Approved_Revision IN BOOLEAN) RETURN CLOB;
    function get_halo_icsr_list_msg (
        p_date_from         in date,
        p_date_to           in date,
        p_approved_revision in number,
        p_start_master_id   in number
    ) return clob;

   --HLP-6315
    function get_icsr_c_5_1_study_registrations (
        p_master_id in number,
        p_revision  in number
    ) return clob;

end icsr_export_json;
/

