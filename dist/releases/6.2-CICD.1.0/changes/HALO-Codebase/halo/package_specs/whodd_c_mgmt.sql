-- liquibase formatted sql
-- changeset HALO:1764246451303 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\whodd_c_mgmt.sql
-- sqlcl_snapshot src/database/halo/package_specs/whodd_c_mgmt.sql:null:5f3cefd3d16901f7177387b210d45e537c50ee52:create

create or replace package halo.whodd_c_mgmt as /******************************************************************************
   NAME:       WHODD_C_MGMT
   PURPOSE:    
   AUTHOR:     Madan Lal

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2023/DEC/01    Madan     1. Created this package
******************************************************************************/
    k_page_size constant number := 5001;
    function whodd_atc_list (
        p_resume_code in number
    ) return clob;

    function whodd_c_countries_list (
        p_resume_code in number
    ) return clob;

    function whodd_c_link_korea_cas_list (
        p_resume_code in number
    ) return clob;

    function whodd_c_organization_list (
        p_resume_code in number
    ) return clob;

    function whodd_c_prod_type_list (
        p_resume_code in number
    ) return clob;

    function whodd_c_substance_list (
        p_resume_code in number
    ) return clob;

    function whodd_c_thg_grp_list (
        p_resume_code in number
    ) return clob;

    function whodd_korea_link_version_list (
        p_resume_code in number
    ) return clob;

    function whodd_c_ingredient_list (
        p_resume_code in number
    ) return clob;

    function whodd_c_link_korea_mpid_list (
        p_resume_code in number
    ) return clob;

    function whodd_c_pharm_form_list (
        p_resume_code in number
    ) return clob;

    function whodd_sdg_scope_list (
        p_resume_code in number
    ) return clob;

    function whodd_c_strength_list (
        p_resume_code in number
    ) return clob;

    function whodd_c_prod_group_list (
        p_resume_code in number
    ) return clob;

    function whodd_c_unit_list (
        p_resume_code in number
    ) return clob;

    function whodd_c_unit_l_list (
        p_resume_code in number
    ) return clob;

    function whodd_c_unit_x_list (
        p_resume_code in number
    ) return clob;

    function whodd_c_med_prod_list (
        p_resume_code in number
    ) return clob;

    function whodd_c_pharma_prod_list (
        p_resume_code in number
    ) return clob;

    function whodd_c_reference_list (
        p_resume_code in number
    ) return clob;

    function whodd_sdg_content_list (
        p_resume_code in number
    ) return clob;

    function whodd_version_list (
        p_resume_code in number
    ) return clob;

    function whodd_sdg_list (
        p_resume_code in number
    ) return clob;

    function whodd_sdg_atc_preferred_list (
        p_resume_code in number
    ) return clob;

    --WHODD_C_SDG_ATC_PREFERRED_LIST  
    procedure call_whodd_list (
        p_meddra_type in varchar2,
        p_resume_code in number,
        p_result      out clob
    );

    function whodd_atc_content_json (
        p_code in clob
    ) return clob;

    function whodd_c_countries_content_json (
        p_code in clob
    ) return clob;

    function whodd_c_link_korea_cas_content_json (
        p_code in clob
    ) return clob;

    function whodd_c_organization_content_json (
        p_code in clob
    ) return clob;

    function whodd_c_prod_type_content_json (
        p_code in clob
    ) return clob;

    function whodd_c_substance_content_json (
        p_code in clob
    ) return clob;

    function whodd_c_thg_grp_content_json (
        p_code in clob
    ) return clob;

    function whodd_korea_link_version_content_json (
        p_code in clob
    ) return clob;

    function whodd_c_ingredient_content_json (
        p_code in clob
    ) return clob;

    function whodd_c_link_korea_mpid_content_json (
        p_code in clob
    ) return clob;

    function whodd_c_pharm_form_content_json (
        p_code in clob
    ) return clob;

    function whodd_sdg_scope_content_json (
        p_code in clob
    ) return clob;

    function whodd_c_strength_content_json (
        p_code in clob
    ) return clob;

    function whodd_c_prod_group_content_json (
        p_code in clob
    ) return clob;

    function whodd_c_unit_content_json (
        p_code in clob
    ) return clob;

    function whodd_c_unit_l_content_json (
        p_code in clob
    ) return clob;

    function whodd_c_unit_x_content_json (
        p_code in clob
    ) return clob;

    function whodd_c_med_prod_content_json (
        p_code in clob
    ) return clob;

    function whodd_c_pharma_prod_content_json (
        p_code in clob
    ) return clob;

    function whodd_c_reference_content_json (
        p_code in clob
    ) return clob;

    function whodd_sdg_content_content_json (
        p_code in clob
    ) return clob;

    function whodd_version_content_json (
        p_code in clob
    ) return clob;

    function whodd_sdg_content_json (
        p_code in clob
    ) return clob;

    function whodd_sdg_atc_preferred_content_json (
        p_code in clob
    ) return clob;

    procedure call_whodd_content (
        p_input_json clob,
        p_result     out clob
    );
     ---------------------------------------------IDFJ-----------------------------------------------------------

    function whodd_idf_jdrug_jpn_formulation_code_list (
        p_resume_code in number,
        start_date    in timestamp,
        end_date      in timestamp
    ) return clob;

    function whodd_idf_jdrug_jpn_drug_dict_list (
        p_resume_code in number,
        start_date    in timestamp,
        end_date      in timestamp
    ) return clob;

    procedure call_idfj_list (
        p_meddra_type in varchar2,
        p_resume_code in number,
        start_date    in varchar2,
        end_date      in varchar2,
        p_result      out clob
    );

    function whodd_idf_jdrug_jpn_formulation_code_content_json (
        p_code in clob
    ) return clob;

    function whodd_idf_jdrug_jpn_drug_dict_content_json (
        p_code in clob
    ) return clob;

    procedure call_idfj_content (
        p_input_json clob,
        p_result     out clob
    );

    ---------------------------------------------CRT-----------------------------------------------------------
    -- For List Json
    procedure call_crt_list (
        p_meddra_type in varchar2,
        p_resume_code in number,
        p_result      out clob
    );

    function whodd_crt_jp_atc_list (
        p_resume_code in number
    ) return clob;

    function whodd_crt_jp_generic_names_list (
        p_resume_code in number
    ) return clob;

    function whodd_crt_jp_id_mapping_list (
        p_resume_code in number
    ) return clob;

    function whodd_crt_jp_id_type_list (
        p_resume_code in number
    ) return clob;

    function whodd_crt_jp_concatenated_list (
        p_resume_code in number
    ) return clob;

    -- For Content Json
    procedure call_crt_content (
        p_input_json clob,
        p_result     out clob
    );

    function whodd_crt_jp_atc_content_json (
        p_code in clob
    ) return clob;

    function whodd_crt_jp_generic_names_content_json (
        p_code in clob
    ) return clob;

    function whodd_crt_jp_id_mapping_content_json (
        p_code in clob
    ) return clob;

    function whodd_crt_jp_id_type_content_json (
        p_code in clob
    ) return clob;

    function whodd_crt_jp_concatenated_content_json (
        p_code in clob
    ) return clob;

end;
/

