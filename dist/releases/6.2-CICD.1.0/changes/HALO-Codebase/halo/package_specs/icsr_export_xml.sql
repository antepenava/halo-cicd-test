-- liquibase formatted sql
-- changeset HALO:1764324899266 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\icsr_export_xml.sql
-- sqlcl_snapshot src/database/halo/package_specs/icsr_export_xml.sql:null:ae76d689d10e20ab4c43c361bbeda4b2be897950:create

create or replace package halo.icsr_export_xml as
/******************************************************************************
   NAME:       ICSR_EXPORT_XML
   PURPOSE:    Export of ICSRs in XML format
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2021/07/29  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'ICSR';
    k_package_name constant varchar2(50 char) := 'ICSR_EXPORT_XML';
   
   -- Result Flavor
    k_flavor_default constant number := 0;
    k_flavor_analytics constant number := 1;
   
   -- These need to be in the package Specification, because they are used in SQL
    function get_icsr_g_k_2_3_r_active_substances (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_drug_id        in number
    ) return xmltype;  -- Needs to be public for Drug call
    function get_icsr_g_k_4_r_dosages (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_drug_id        in number
    ) return xmltype;  -- Needs to be public for Drug call
    function get_icsr_g_k_7_r_drug_indications (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_drug_id        in number
    ) return xmltype;  -- Needs to be public for Drug call
    function get_icsr_g_k_9_i_drug_reactions (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_drug_id        in number
    ) return xmltype;  -- Needs to be public for Drug call
    function get_icsr_g_k_9_i_2_r_drug_reaction_assessments (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_drug_id        in number,
        p_reaction_id    in number
    ) return xmltype;  -- Needs to be public for Drug Reaction call
    function get_icsr_g_k_10_r_drug_additionals (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_drug_id        in number
    ) return xmltype;  -- Needs to be public for Drug call
   
   -- These can intended to be called publicly
    function get_icsr (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_flavor         in number
    ) return xmltype;

    function get_icsr_header (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_flavor         in number
    ) return xmltype;

    function get_batch_wrapper (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_flavor         in number
    ) return xmltype;

    function get_halo_icsr_msg (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_flavor         in number
    ) return xmltype;
   
   --FUNCTION GET_ICSR_JSON (p_ICSR_Master_ID IN NUMBER, p_ICSR_Revision IN NUMBER) RETURN CLOB;
   --FUNCTION XML_TO_JSON (p_XMLTypeDoc IN XMLTYPE) RETURN VARCHAR2;
   --FUNCTION TEST_XML RETURN VARCHAR2;

   --HLP-6315
    function get_icsr_c_5_1_r_study_registrations (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype;

end icsr_export_xml;
/

