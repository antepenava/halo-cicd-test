-- liquibase formatted sql
-- changeset HALO:1764324906794 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\treegrid_referential_api.sql
-- sqlcl_snapshot src/database/halo/package_specs/treegrid_referential_api.sql:null:b09c7043cfd8b41f8a7691b5326dec906baf3d94:create

create or replace package halo.treegrid_referential_api as
/******************************************************************************
   NAME:       TREEGRID_REFERENTIAL_API
   PURPOSE:    Export of Products + Entities in JSON format
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.3        2025/09/18  lomaxd     8. HLP-15227: Fix TREEGRID_SAFE_STR function for strings > 3996 characters containing @ (at).  Made input CLOB.
   2.2        2025/07/22  lomaxd     7. HLP-14035: Fixed column shift bug, by adding TREEGRID_SAFE_STR.
   2.1        2025/07/17  lomaxd     6. HLP-13984: Fixed broken TreeGrid - missing Drugs, performance etc.
   2.0        2025/05/21  lomaxd     5. HLP-12439: Reworked ATC Services to support searching by ATC Name / Drug Name.
   1.3        2025/05/06  lomaxd     4. HLP-12931: Added p_WHODD_Version parameter for multi-version support.
   1.2        2025/04/01  lomaxd     3. HLP-12439: Added p_Search_Mode parameter for searching ATCs by Name.  Remove unused p_Type parameter.
   1.1        2025/02/25  lomaxd     2. HLP-12558: Added terms to strip from SDG Description.
   1.0        2025/01/23  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'API';
    k_package_name constant varchar2(50 char) := 'TREEGRID_REFERENTIAL_API';
   
   -- Other
    k_cp_dictionaries_id constant number := master.k_cp_dictionaries_id;
    k_wf_whodd_cdg_id constant number := master.k_wf_whodd_cdg_id;
    k_wf_whodd_sdg_id constant number := master.k_wf_whodd_sdg_id;
    k_default_language constant varchar2(5 char) := 'EN';
    k_col_type_lv_ref_id constant number := 116931;
    k_page_size constant number := 3000;
    k_max_text_length constant number := 500;
    k_debug_return_real_errors constant boolean := true;
    k_friendly_error_message constant varchar2(4000 char) := 'An unexpected error has occurred which the MPD API was unable to handle.  There is no acknowledgement/response to return.  Please report this to support@insife.com with details of your message.  We are sorry for any inconvenience caused.'
    ;
    k_strip_sdg_descriptions constant varchar2(4000 char) := '(Please read the Standardised Drug Grouping (\(SDG\) )?User Guide for detailed information on inclusion,? and exclusion,? criteria,? for this SDG\.?)|'
                                                             || '(For more extensive information see the SDG guidelines\.?)|'
                                                             || '(For more extensive information see the definition of the SDG\.?)';
    k_trim_title_length constant number := 150;
    k_trim_desc_length constant number := 2000;
    k_treegrid_paramset_p1 constant varchar2(4000 char) := 'Def,id,Count,C,ATC,L,P,H,S';
    k_treegrid_paramset_p2 constant varchar2(4000 char) := 'Def,id,Count,C,DC,L,P,H,S,O,style';
    k_treegrid_paramset_p3 constant varchar2(4000 char) := 'Def,id,Count,C,DC,S,style';
   --k_TREEGRID_PARAMSET_P4         CONSTANT VARCHAR2 (4000 CHAR) := 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SO';
    k_treegrid_paramset_p4 constant varchar2(4000 char) := 'Def,id,Count,C,MID,DC,ATC,L,P,H,S,STip,T,SC,SCCanEdit,SO';

   -- Config switches
    k_debug_capture_xml_out constant boolean := true;

   -- Helpers
    procedure recompile_me;

    function treegrid_safe_str (
        p_input in clob
    ) return varchar2;

    function get_instance_num return number;

    function get_child_count_by_atc (
        p_atc_code          in varchar2,
        p_atc_name_pattern  in varchar2,
        p_drug_name_pattern in varchar2,
        p_level             in number,
        p_whodd_version     in varchar2,
        p_lang_code         in varchar2
    ) return number;

    function get_param_defs return xmltype;

   -- Must be public to be used in SQL
    function get_drug_recs_by_atc (
        p_atc_code      in varchar2,
        p_whodd_version in varchar2,
        p_lang_code     in varchar2
    ) return xmltype;

    function get_atc_drug_recs_by_atc_name (
        p_atc_name      in varchar2,
        p_search_mode   in varchar2,
        p_whodd_version in varchar2,
        p_lang_code     in varchar2
    ) return xmltype;

    function get_atc_drug_recs_by_drug_name (
        p_drug_name     in varchar2,
        p_search_mode   in varchar2,
        p_whodd_version in varchar2,
        p_lang_code     in varchar2
    ) return xmltype;

    function get_item_detail (
        p_code           in varchar2,
        p_include_parent in number,
        p_selection_type in varchar2,
        p_whodd_version  in varchar2,
        p_lang_code      in varchar2
    ) return xmltype;

    function get_drug_recs_by_name (
        p_drug_name     in varchar2,
        p_search_mode   in varchar2,
        p_whodd_version in varchar2,
        p_lang_code     in varchar2
    ) return xmltype;

   -- API Endpoints
   -- This proc centralises all requests for the TreeGrid
    procedure api_process_request (
        p_xml_req_in        in clob,
        p_code_in           in varchar2,
        p_include_parent_in in number,
        p_selection_type_in in varchar2,
        p_drug_name_in      in varchar2,
        p_search_mode_in    in varchar2,
        p_whodd_version_in  in varchar2,
        p_lang_code_in      in varchar2,
        p_method_in         in varchar2,
        p_ack_out           out clob,
        p_status_code_out   out number
    );

end treegrid_referential_api;
/

