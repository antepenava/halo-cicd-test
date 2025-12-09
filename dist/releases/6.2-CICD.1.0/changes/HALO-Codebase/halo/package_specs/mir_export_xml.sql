-- liquibase formatted sql
-- changeset HALO:1764324899955 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\mir_export_xml.sql
-- sqlcl_snapshot src/database/halo/package_specs/mir_export_xml.sql:null:4139291f92f2f40adaf5898d292112052ac3519a:create

create or replace package halo.mir_export_xml as
/******************************************************************************
   NAME:       MIR_EXPORT_XML
   PURPOSE:    Export of MIRs in XML format
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.3        2023/01/26  lomaxd     5. HLP-2806: Obfuscation of Personally Identifyable Information (PII) required.
   2.2        2022/08/17  lomaxd     4. HLP-1999: Added overloads to make flavour switch seem optional.
   2.1        2022/08/10  lomaxd     3. HLP-1999: Added flavour switch.  Added GET_FLAG_YNU_CODE + GET_FLAG_YN_CODE needed to suppress optional flag tags for FinalRep 7.2.1. vs. PatientHCP 1.6.
   2.0        2021/04/07  lomaxd     2. Tested import all vs. export all against schema.  Fixed validated version.
   1.0        2021/08/12  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'MIR';
    k_package_name constant varchar2(50 char) := 'MIR_EXPORT_XML';
   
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

   -- Similar Incidents Time Period type
    k_sid_type_time_period_0 constant integer := 10;
    k_sid_type_time_period_1 constant integer := 11;
    k_sid_type_time_period_2 constant integer := 12;
    k_sid_type_time_period_3 constant integer := 13;

   -- Distribution Country type: COUNTRY_REGION_TYPE_ID
    k_crt_outside_eea constant integer := 1;
    k_crt_inside_eea constant integer := 2;
    k_crt_fsca_eu_candidate constant integer := 3;
    k_distrib_all_stupid_flag constant varchar2(500 char) := 'All EEA, Switzerland and Turkey';
   
   -- Yes/No values
    k_no constant integer := 0;
    k_yes constant integer := 1;
    k_na constant integer := 2;
    k_unknown constant integer := 3;

   -- MIR Flavors
    k_mir_flavor_analytics_all constant integer := 0;   -- Include CUSTOM_TAGS + GMDN_CT_CODES
    k_mir_flavor_patient_hcp constant integer := 1;   -- MIR + MHRA
    k_mir_flavor_std_ec constant integer := 2;   -- MIR
    k_mir_flavor_only_incident constant integer := 3;   -- MIR + XML generated with incident as top element

   -- Obfuscate flags
    k_obfuscate_default_privacy constant integer := null;   -- Not set by sender.  Depends on Privacy flag in data.
    k_obfuscate_never constant integer := 0;      -- Caller wants it clear-text
    k_obfuscate_always constant integer := 1;      -- Caller wants it obfuscated

    k_default_allow_contact_flag constant integer := 0;      -- 0=Paranoid, 1=Careless
    function get_flag_ynu_code (
        p_value in integer
    ) return varchar2
        deterministic;  -- Yes, No, Unknown   
    function get_flag_yn_code (
        p_value in integer
    ) return varchar2
        deterministic;  -- Yes, No
    function obfuscate (
        p_table_name     in varchar2,
        p_column_name    in varchar2,
        p_data           in varchar2,
        p_obfuscate_mode in number,
        p_privacy_flag   in number
    ) return varchar2;

    function get_reporter_details (
        p_reporter_details_id in number,
        p_flavour             in number
    ) return xmltype;

    function get_mfr_details (
        p_reporter_details_id in number,
        p_flavour             in number
    ) return xmltype;

    function get_ar_details (
        p_reporter_details_id in number,
        p_flavour             in number
    ) return xmltype;

    function get_contact_info (
        p_admin_info_id in number,
        p_flavour       in number
    ) return xmltype;

    function get_nca_ref_multi_dev_list (
        p_admin_info_id in number
    ) return xmltype;

    function get_eudamed_ref_multi_dev_list (
        p_admin_info_id in number
    ) return xmltype;

    function get_mfr_ref_multi_dev_list (
        p_admin_info_id in number
    ) return xmltype;

    function get_nca_ref_fsca_list (
        p_admin_info_id in number
    ) return xmltype;

    function get_eudamed_ref_fsca_list (
        p_admin_info_id in number
    ) return xmltype;

    function get_mfr_ref_fsca_list (
        p_admin_info_id in number
    ) return xmltype;

    function get_psr_list (
        p_admin_info_id in number
    ) return xmltype;

    function get_pmcfpmpf_list (
        p_admin_info_id in number
    ) return xmltype;

    function get_admin_info (
        p_admin_info_id in number,
        p_flavour       in number
    ) return xmltype;

    function get_dev_nb_id_num1 (
        p_device_info_id in number
    ) return xmltype;

    function get_dev_nb_id_num2 (
        p_device_info_id in number
    ) return xmltype;

    function get_dev_ukab_id_num (
        p_device_info_id in number
    ) return xmltype;

    function get_dev_nb_cert_num_list (
        p_device_info_id in number
    ) return xmltype;

    function get_dev_ukab_cert_num_list (
        p_device_info_id in number
    ) return xmltype;

    function get_dev_distribution_eea_list (
        p_device_info_id in number
    ) return xmltype;

    function get_dev_distribution_all (
        p_device_info_id in number
    ) return xmltype;

    function get_dev_distribution_other_list (
        p_device_info_id in number
    ) return xmltype;

    function get_dev_distribution_other (
        p_device_info_id in number
    ) return xmltype;

    function get_device_info (
        p_device_info_id in number,
        p_flavour        in number
    ) return xmltype;

    function get_clinical_event_info_code_choice (
        p_clinical_event_info_id in number,
        p_instance               in number
    ) return xmltype;

    function get_clinical_event_info (
        p_clinical_event_info_id in number,
        p_flavour                in number
    ) return xmltype;

    function get_patient_info_code_choice (
        p_patient_info_id  in number,
        p_code_choice_type in number,
        p_instance         in number
    ) return xmltype;

    function get_patient_info (
        p_patient_info_id in number,
        p_flavour         in number
    ) return xmltype;

    function get_initial_reporter_info (
        p_initial_reporter_info_id in number,
        p_flavour                  in number,
        p_obfuscate_mode           in number
    ) return xmltype;

    function get_initial_reporter_info (
        p_initial_reporter_info_id in number,
        p_flavour                  in number
    ) return xmltype;

    function get_mfr_invest_code_choice (
        p_mfr_investigation_id in number,
        p_code_choice_type     in number,
        p_instance             in number,
        p_flavour              in number
    ) return xmltype;

    function get_similar_incidents_time_period (
        p_similar_incidents_time_period_id in number
    ) return xmltype;

    function get_similar_incidents (
        p_similar_incidents_id in number,
        p_flavour              in number
    ) return xmltype;

    function get_mfr_invest (
        p_mfr_investigation_id in number,
        p_flavour              in number
    ) return xmltype;
   
   -- These are intended to be called publicly
    function get_mir_incident_by_pk (
        p_mir_incident_id in number,
        p_flavour         in number,
        p_obfuscate_mode  in number
    ) return xmltype;

    function get_mir_incident_by_pk (
        p_mir_incident_id in number,
        p_flavour         in number
    ) return xmltype;   -- Overload
    function get_mir_incident_by_pk (
        p_mir_incident_id in number
    ) return xmltype;   -- Overload
    function get_mir_incident (
        p_master_id      in number,
        p_flavour        in number,
        p_obfuscate_mode in number
    ) return xmltype;

    function get_mir_incident (
        p_master_id in number,
        p_flavour   in number
    ) return xmltype;   -- Overload
    function get_mir_incident (
        p_master_id in number
    ) return xmltype;   -- Overload
    function get_mir_incident (
        p_master_id      in number,
        p_revision       in number,
        p_flavour        in number,
        p_obfuscate_mode in number
    ) return xmltype;

    function get_mir_incident (
        p_master_id in number,
        p_revision  in number,
        p_flavour   in number
    ) return xmltype;   -- Overload
    function get_mir_incident (
        p_master_id in number,
        p_revision  in number
    ) return xmltype;   -- Overload
   
   -- Message wrapped versions
    function get_halo_mir_msg_by_pk (
        p_mir_incident_id in number,
        p_flavour         in number,
        p_obfuscate_mode  in number
    ) return xmltype;

    function get_halo_mir_msg_by_pk (
        p_mir_incident_id in number,
        p_flavour         in number
    ) return xmltype;   -- Overload
    function get_halo_mir_msg_by_pk (
        p_mir_incident_id in number
    ) return xmltype;   -- Overload
    function get_halo_mir_msg (
        p_master_id      in number,
        p_flavour        in number,
        p_obfuscate_mode in number
    ) return xmltype;   -- Overload
    function get_halo_mir_msg (
        p_master_id in number,
        p_flavour   in number
    ) return xmltype;

    function get_halo_mir_msg (
        p_master_id in number
    ) return xmltype;   -- Overload
    function get_halo_mir_msg (
        p_master_id      in number,
        p_revision       in number,
        p_flavour        in number,
        p_obfuscate_mode in number
    ) return xmltype;

    function get_halo_mir_msg (
        p_master_id in number,
        p_revision  in number,
        p_flavour   in number
    ) return xmltype;   -- Overload
    function get_halo_mir_msg (
        p_master_id in number,
        p_revision  in number
    ) return xmltype;   -- Overload
    function get_halo_mir_msg (
        p_master_id_list in varchar2,
        p_flavour        in number,
        p_obfuscate_mode in number
    ) return xmltype;   -- Overload
    function get_halo_mir_msg (
        p_master_id_list in varchar2,
        p_flavour        in number
    ) return xmltype;

    function get_halo_mir_msg (
        p_master_id_list in varchar2
    ) return xmltype;   -- Overload
end mir_export_xml;
/

