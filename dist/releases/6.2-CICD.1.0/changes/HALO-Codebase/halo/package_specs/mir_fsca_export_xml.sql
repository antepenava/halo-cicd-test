-- liquibase formatted sql
-- changeset HALO:1764324900021 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\mir_fsca_export_xml.sql
-- sqlcl_snapshot src/database/halo/package_specs/mir_fsca_export_xml.sql:null:f328b7672de00d756f216a28032c68764e0bfc77:create

create or replace package halo.mir_fsca_export_xml as
/******************************************************************************
   NAME:       MIR_FSCA_EXPORT_XML
   PURPOSE:    Export of FSCA MIRs in XML format
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.0        2021/04/07  lomaxd     2. Tested import all vs. export all against schema.  Fixed validated version.
   1.0        2021/08/18  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'MIR';
    k_package_name constant varchar2(50 char) := 'MIR_FSCA_EXPORT_XML';
   
   -- Reporter Type constants
    k_rd_type_mfr constant integer := 1;
    k_rd_type_ar constant integer := 2;
    k_rd_type_other constant integer := 3;
    k_rd_type_initial_reporter constant integer := 4;
   
   -- Patient Info code choice constants
    k_picc_type_clinical constant integer := 4;
    k_picc_type_health constant integer := 5;
   
   -- Manufacturer Investigation code choice constants
    k_micc_type_investigation constant integer := 6;
    k_micc_type_inv_findings constant integer := 7;
    k_micc_type_inv_conclusion constant integer := 8;
    k_micc_type_component constant integer := 9;

   -- Manufacturer Investigation code choice constants
    k_sid_type_time_period_0 constant integer := 10;
    k_sid_type_time_period_1 constant integer := 11;
    k_sid_type_time_period_2 constant integer := 12;
    k_sid_type_time_period_3 constant integer := 13;

   -- Distribution Country Region type: COUNTRY_REGION_TYPE_ID
    k_crt_outside_eea constant integer := 1;
    k_crt_inside_eea constant integer := 2;
    k_crt_fsca_eu_candidate constant integer := 3;
    k_distrib_all_stupid_flag constant varchar2(500 char) := 'All EEA, Candidate Countries and Switzerland';
   
   -- Yes/No values
    k_no constant integer := 0;
    k_yes constant integer := 1;
    k_na constant integer := 2;
    k_unknown constant integer := 3;
    function get_flag_code (
        p_value in integer
    ) return varchar2
        deterministic;

    function get_reporter_details (
        p_reporter_details_id in number
    ) return xmltype;

    function get_mfr_details (
        p_reporter_details_id in number
    ) return xmltype;

    function get_ar_details (
        p_reporter_details_id in number
    ) return xmltype;

    function get_contact_info (
        p_admin_info_id in number
    ) return xmltype;

    function get_admin_info (
        p_admin_info_id in number
    ) return xmltype;

    function get_dev_nb_id_num1 (
        p_device_info_id in number
    ) return xmltype;

    function get_dev_distribution_eea_list (
        p_device_info_id in number
    ) return xmltype;

    function get_dev_distribution_eu_candidates_list (
        p_device_info_id in number
    ) return xmltype;

    function get_dev_distribution_all_list (
        p_device_info_id in number
    ) return xmltype;

    function get_dev_distribution_outside_eu_list (
        p_device_info_id in number
    ) return xmltype;

    function get_device_info (
        p_device_info_id in number
    ) return xmltype;

    function get_fsca (
        p_fsca_id in number
    ) return xmltype;

    function get_fsca_distribution (
        p_device_info_id in number
    ) return xmltype;

    function get_mir_fsca_incident (
        p_mir_incident_id in number
    ) return xmltype;

    function get_mir_fsca_incident (
        p_mir_master_id in number,
        p_mir_revision  in number
    ) return xmltype;

end mir_fsca_export_xml;
/

