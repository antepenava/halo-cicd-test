-- liquibase formatted sql
-- changeset HALO:1764246443419 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\master.sql
-- sqlcl_snapshot src/database/halo/package_specs/master.sql:null:b5028815728b5f8bfbdb6443343c9193989e4e3a:create

create or replace package halo.master is
/******************************************************************************
   NAME:       MASTER
   PURPOSE:    Provide helpers for Master records
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.93       2024/11/05  lomaxd     17. HLP-5886: Added Master Type lookup Code by ID function.
   1.92       2024/11/04  lomaxd     16. HLP-5886: Added Master Type for License (Ascendis Argus migration) in CREATE_NEW_REVISION + CREATE_INITIAL_REVISION_LICENSE.
   1.91       2024/05/01  lomaxd     15. Updated WF ID for default k_WF_MEDDRA_SMQ_ID.
   1.90       2024/03/05  lomaxd     14. Added MedDRA SMQ WF ID (k_WF_MEDDRA_SMQ_ID).
   1.80       2024/02/08  lomaxd     13. Added CREATE_INITIAL_REVISION_MC_SERIOUS_TERMS.  Added MASTER_EXISTS + MASTER_EXISTS_1CV.
   1.74       2023/12/29  VK         12. Added the new WHODD org entity WF constant.
   1.73       2023/12/20  lomaxd     11. Fixed WF IDs to match ProHalo.
   1.72       2023/06/04  lomaxd     10. Renamed REPAIR_GPM procedure to REPAIR_DUP_GPM.
   1.71       2023/05/28  lomaxd     9. Added REPAIR_GPM procedure.
   1.7        2023/05/03  lomaxd     8. Added Master Type tags.
   1.6        2023/02/09  lomaxd     7. HLP-2099: Added Substance Group events.
   1.5        2023/01/18  lomaxd     6. HLP-1379: Added wrappers for CREATE_INITIAL_REVISION_* + CREATE_INITIAL_REVISION_* with Owner ID
   1.4        2022/09/30  lomaxd     5. HLP-2278: Added wrappers for CREATE_INITIAL_REVISION + CREATE_INITIAL_REVISION_MP with Owner ID
   1.3        2022/07/12  lomaxd     4. Added missing function CREATE_INITIAL_REVISION_DEVICE
   1.2        2022/06/23  lomaxd     3. Added separate constant for WHO Products Workflow (2338)
   1.1        2022/06/07  lomaxd     2. Added Master Type parameter
   1.0        2022/01/01  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'CORE';
    k_package_name constant varchar2(50 char) := 'MASTER';

   -- Core processes
    k_cp_entities_id constant number := 2;
    k_cp_products_id constant number := 14;
    k_cp_dictionaries_id constant number := 20;

   -- Workflow IDs for Core Process 2
   --k_WF_ENTITIES_ORG       CONSTANT NUMBER := 1282;   -- Organisations

   -- Workflow IDs for Core Process 14                -- Master Type IDs    
    k_wf_mp_who_id constant number := 2328;
    k_wf_mp_id constant number := 721;
    k_mt_mp_id constant number := 84;       -- Medicinal Products
    k_wf_mp_whodd_id constant number := 1926;
    k_mt_mp_whodd_id constant number := 84;       -- Medicinal Products External/WHODD
    k_wf_mp_license_id constant number := 801;
    k_mt_mp_license_id constant number := null;     -- Product Licenses (8 Master Types)
    k_wf_mp_grp_id constant number := 841;
    k_mt_mp_grp_id constant number := null;     -- Product Groups / Families (no Master Types)
    k_wf_org_int_id constant number := 83;
    k_mt_org_int_id constant number := null;     -- Organisations (internal) (4 Master Types)
    k_wf_org_ext_id constant number := 1282;
    k_mt_org_ext_id constant number := null;     -- Organisations (external) (7 Master Types)
    k_wf_org_who_id constant number := 3547;
    k_mt_org_who_id constant number := null;     -- Organisations (WHO) (2 Master Types)
    k_wf_organisation_id constant number := 1282;
    k_mt_organisation_id constant number := null;     -- Organisations (external, default) - deprecated - remove from other code
    k_wf_org_groups_id constant number := 2780;
    k_mt_org_groups_id constant number := null;     -- Organisations groups HLP-6948 (no Master Types)
    k_wf_sbg_id constant number := 1821;
    k_mt_sbg_id constant number := null;     -- Substance Groups (no Master Types)
    k_wf_mp_pp_id constant number := 2027;
    k_mt_mp_pp_id constant number := null;     -- Pharmaceutical Product Details (no Master Types)
    k_wf_sig_id constant number := 2148;
    k_mt_sig_id constant number := null;     -- Scientific Ingredient Groups (Manual SPs) (no Master Types)
    k_wf_devices_id constant number := 2188;
    k_mt_devices_id constant number := 3;        -- Devices (N.B. Does not consider Combined) (no Master Types)
    k_wf_meddra_col_id constant number := 2067;
    k_mt_mc_serious_id constant number := 100849;   -- MedDRA Collection of Serious Terms (6 Master Types)
   --k_WF_MEDDRA_SMQ_ID      CONSTANT NUMBER := 2068;   k_MT_MEDDRA_SMQ_ID      CONSTANT NUMBER := -1;       -- MedDRA SMQs (old WF) (no Master Types)
    k_wf_meddra_smq_id constant number := 2586;
    k_mt_meddra_smq_id constant number := -1;       -- MedDRA SMQs (6 Master Types)
    k_wf_whodd_sdg_id constant number := 3667;
    k_mt_whodd_sdg_id constant number := -1;       -- WHODD SDGs (? Master Types)
    k_wf_whodd_cdg_id constant number := 3716;
    k_mt_whodd_cdg_id constant number := -1;       -- WHODD CDGs (? Master Types)

   -- Workflow IDs for Core Process XXX
    k_wf_mir_id constant number := null;
    k_mt_mir_id constant number := 102120;   -- MIR
    k_wf_mir_fsca_id constant number := 2530;
    k_mt_mir_fsca_id constant number := 102120;   -- MIR FSCA (should be a different type)
    k_wf_mir_psr_approval_id constant number := 2248;
    k_mt_mir_psr_approval_id constant number := 102120;   -- MIR PSR Approval (should be a different type)
    k_wf_mir_psr_batch_id constant number := 2268;
    k_mt_mir_pst_batch_id constant number := 102120;   -- MIR PSR Batch (should be a different type)

   -- Master Type ID tags
    k_mtt_mp_ext constant varchar2(2000 char) := 'MP_EXT';
    k_mtt_mp_int constant varchar2(2000 char) := 'MP_INT';
    k_mtt_device_ext constant varchar2(2000 char) := 'DEVICE_EXT';
    k_mtt_device_int constant varchar2(2000 char) := 'DEVICE_INT';
    k_mtt_mir constant varchar2(2000 char) := 'MIR';
    k_mtt_mir_fsca constant varchar2(2000 char) := 'MIR_FSCA';
    k_mtt_whodd_org_ext constant varchar2(2000 char) := 'WHODD_ORG_EXT';
    k_mtt_whodd_org_who constant varchar2(2000 char) := 'WHODD_ORG_WHO';
    k_mtt_whodd_prd_ext constant varchar2(2000 char) := 'WHODD_PRD_EXT';
    k_mtt_whodd_lic_ext constant varchar2(2000 char) := 'WHODD_LIC_EXT';
    k_mtt_whodd_sdg_ext constant varchar2(2000 char) := 'WHODD_SDG_EXT';

   -- GOM_PROCESS_MASTER_LINKED_RECORDS

   -- Link Types
    k_gpm_lr_lt_child_rec constant number := 0;
    k_gpm_lr_lt_icsr_par_child_rec constant number := 1;
    k_gpm_lr_lt_dup_case_rejected constant number := 2;
    k_gpm_lr_lt_fu_case constant number := 3;
    k_gpm_lr_lt_dup_case_merged constant number := 4;
    k_gpm_lr_lt_split_case constant number := 5;

   -- Reasons
    k_gpm_lr_reason_pbg_to_mp constant varchar2(60 char) := 'PBG:MP';
    k_gpm_lr_reason_mp_to_license constant varchar2(60 char) := 'MP:LIC';
    k_gpm_lr_reason_dev_to_license constant varchar2(60 char) := 'DEV:LIC';
    procedure recompile_me;

    function get_last_revision (
        p_master_id in number
    ) return number;

    function get_current_revision (
        p_master_id in number
    ) return number;

    function get_approved_revision (
        p_master_id in number
    ) return number;

    function create_initial_revision (
        p_core_process_id in number,
        p_master_type_id  in number,
        p_wf_id           in number,
        p_title           in varchar2,
        p_description     in varchar2,
        p_product_id      in number,
        p_source_key      in varchar2,
        p_owner_id        in number
    ) return number;   -- HLP-5886
    function create_initial_revision (
        p_core_process_id in number,
        p_master_type_id  in number,
        p_wf_id           in number,
        p_title           in varchar2,
        p_description     in varchar2,
        p_product_id      in number,
        p_source_key      in varchar2
    ) return number;   -- HLP-5886

    function create_initial_revision_org (
        p_title          in varchar2,
        p_description    in varchar2,
        p_source_key     in varchar2,
        p_owner_id       in number,
        p_master_type_id in number
    ) return number;   -- HLP-5886
    function create_initial_revision_org (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2,
        p_owner_id    in number
    ) return number;

    function create_initial_revision_org (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2
    ) return number;

    function create_initial_revision_mp (
        p_title          in varchar2,
        p_description    in varchar2,
        p_product_id     in number,
        p_source_key     in varchar2,
        p_owner_id       in number,
        p_master_type_id in number
    ) return number;   -- HLP-5886
    function create_initial_revision_mp (
        p_title       in varchar2,
        p_description in varchar2,
        p_product_id  in number,
        p_source_key  in varchar2,
        p_owner_id    in number
    ) return number;

    function create_initial_revision_mp (
        p_title       in varchar2,
        p_description in varchar2,
        p_product_id  in number,
        p_source_key  in varchar2
    ) return number;

    function create_initial_revision_license (
        p_title          in varchar2,
        p_description    in varchar2,
        p_source_key     in varchar2,
        p_owner_id       in number,
        p_master_type_id in number
    ) return number;   -- HLP-5886
    function create_initial_revision_license (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2,
        p_owner_id    in number
    ) return number;

    function create_initial_revision_license (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2
    ) return number;

    function create_initial_revision_sci_ing_grp (
        p_title          in varchar2,
        p_description    in varchar2,
        p_source_key     in varchar2,
        p_owner_id       in number,
        p_master_type_id in number
    ) return number;   -- HLP-5886
    function create_initial_revision_sci_ing_grp (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2,
        p_owner_id    in number
    ) return number;

    function create_initial_revision_sci_ing_grp (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2
    ) return number;

    function create_initial_revision_mp_grp (
        p_title          in varchar2,
        p_description    in varchar2,
        p_source_key     in varchar2,
        p_owner_id       in number,
        p_master_type_id in number
    ) return number;   -- HLP-5886
    function create_initial_revision_mp_grp (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2,
        p_owner_id    in number
    ) return number;

    function create_initial_revision_mp_grp (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2
    ) return number;

   --FUNCTION CREATE_INITIAL_REVISION_SBG (p_Title IN VARCHAR2, p_Description IN VARCHAR2, p_Source_Key IN VARCHAR2, p_Master_Type_ID IN NUMBER) RETURN NUMBER;   -- HLP-5886
   --FUNCTION CREATE_INITIAL_REVISION_SBG (p_Title IN VARCHAR2, p_Description IN VARCHAR2, p_Source_Key IN VARCHAR2) RETURN NUMBER;

    function create_initial_revision_sub_grp (
        p_title          in varchar2,
        p_description    in varchar2,
        p_source_key     in varchar2,
        p_owner_id       in number,
        p_master_type_id in number
    ) return number;   -- HLP-5886
    function create_initial_revision_sub_grp (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2,
        p_owner_id    in number
    ) return number;

    function create_initial_revision_sub_grp (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2
    ) return number;

    function create_initial_revision_device (
        p_title          in varchar2,
        p_description    in varchar2,
        p_source_key     in varchar2,
        p_owner_id       in number,
        p_master_type_id in number
    ) return number;   -- HLP-5886
    function create_initial_revision_device (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2,
        p_owner_id    in number
    ) return number;

    function create_initial_revision_device (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2
    ) return number;

    function create_initial_revision_mc_serious_terms (
        p_title       in varchar2,
        p_description in varchar2
    ) return number;

    function create_new_revision (
        p_master_id      in number,
        p_deactivated    in number,
        p_product_id     in number,
        p_source_key     in varchar2,
        p_owner_id       in number,
        p_master_type_id in number,
        p_title          in varchar2,
        p_description    in varchar2
    ) return number;   -- HLP-5886
    function create_new_revision (
        p_master_id   in number,
        p_deactivated in number,
        p_product_id  in number,
        p_source_key  in varchar2,
        p_owner_id    in number
    ) return number;

    function create_new_revision (
        p_master_id   in number,
        p_deactivated in number,
        p_product_id  in number,
        p_source_key  in varchar2
    ) return number;

    function create_new_revision (
        p_master_id in number
    ) return number;

    function create_new_revision (
        p_master_id in number,
        p_owner_id  in number
    ) return number;

    function nullify_master (
        p_master_id  in number,
        p_product_id in number,
        p_source_key in varchar2,
        p_owner_id   in number
    ) return number;

    function nullify_master (
        p_master_id  in number,
        p_product_id in number,
        p_source_key in varchar2
    ) return number;

    function nullify_master (
        p_master_id in number
    ) return number;

    function nullify_master (
        p_master_id in number,
        p_owner_id  in number
    ) return number;

    procedure delete_master_cascade (
        p_master_id in number
    );

    function find_master (
        p_title in varchar2,
        p_cp_id in number,
        p_wf_id in number
    ) return number;

    function find_product_group (
        p_group_name in varchar2
    ) return number;

    function is_nullified (
        p_master_id in number
    ) return number;

    procedure set_parent (
        p_master_id in number,
        p_revision  in number,
        p_parent_id in number
    );

    procedure link_record (
        p_master_id        in number,
        p_revision         in number,
        p_linked_master_id in number,
        p_link_type_id     in number,
        p_reason           in varchar2
    );

    procedure unlink_record (
        p_master_id        in number,
        p_revision         in number,
        p_linked_master_id in number,
        p_link_type_id     in number
    );

    function master_revision_exists (
        p_master_id in number,
        p_revision  in number
    ) return boolean;

    function master_exists (
        p_master_id in number
    ) return boolean;

    function master_exists_1cv (
        p_master_id in number
    ) return boolean;

    procedure copy_gom_master_metadata (
        p_src_master_id in number,
        p_src_revision  in number,
        p_tgt_master_id in number,
        p_tgt_revision  in number
    );

    function get_master_type_id (
        p_wf_id       in number,
        p_description in varchar2,
        p_tag         in varchar2,
        p_is_factory  in number
    ) return number;

    function get_master_type_code (
        p_master_type_id in number
    ) return varchar2;

end;
/

