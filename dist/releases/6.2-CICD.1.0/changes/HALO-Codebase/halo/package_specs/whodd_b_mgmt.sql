-- liquibase formatted sql
-- changeset HALO:1764246451153 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\whodd_b_mgmt.sql
-- sqlcl_snapshot src/database/halo/package_specs/whodd_b_mgmt.sql:null:4e5004c7a12d8ab0b04505269d87a2d742f52e41:create

create or replace package halo.whodd_b_mgmt as /******************************************************************************
   NAME:       WHODD_MGMT
   PURPOSE:    
   AUTHOR:     Madan Lal

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2023/DEC/12    Madan     1. Created this package
******************************************************************************/
    k_page_size constant number := 5001;
    function whodd_b_atc_text_list (
        p_resume_code in number
    ) return clob;

    function whodd_b_atc_classification_list (
        p_resume_code in number
    ) return clob;

    function whodd_b_countries_list (
        p_resume_code in number
    ) return clob;

    function whodd_b_drug_dict_list (
        p_resume_code in number
    ) return clob;

    function whodd_b_ingredients_list (
        p_resume_code in number
    ) return clob;

    function whodd_b_dsource_list (
        p_resume_code in number
    ) return clob;

    function whodd_b_manufacturers_list (
        p_resume_code in number
    ) return clob;

    function whodd_b_substances_list (
        p_resume_code in number
    ) return clob;
    --WHODD_B_INGREDIENTS_LIST  
    procedure call_whodd_b_list (
        p_meddra_type in varchar2,
        p_resume_code in number,
        p_result      out clob
    );

    function whodd_b_atc_text_content_json (
        p_code in clob
    ) return clob;

    function whodd_b_atc_classification_content_json (
        p_code in clob
    ) return clob;

    function whodd_b_countries_content_json (
        p_code in clob
    ) return clob;

    function whodd_b_drug_dict_content_json (
        p_code in clob
    ) return clob;

    function whodd_b_ingredients_content_json (
        p_code in clob
    ) return clob;

    function whodd_b_dsource_content_json (
        p_code in clob
    ) return clob;

    function whodd_b_manufacturers_content_json (
        p_code in clob
    ) return clob;

    function whodd_b_substances_content_json (
        p_code in clob
    ) return clob;
    --WHODD_B_DRUG_DICT_CONTENT_JSON
    procedure call_whodd_b_content (
        p_input_json clob,
        p_result     out clob
    );

end;
/

