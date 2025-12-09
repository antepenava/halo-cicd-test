-- liquibase formatted sql
-- changeset HALO:1764324900079 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\mir_fsca_import_xml.sql
-- sqlcl_snapshot src/database/halo/package_specs/mir_fsca_import_xml.sql:null:4885bd3c2967f2fcd435566d8e575fd2939dda33:create

create or replace package halo.mir_fsca_import_xml as
/******************************************************************************
   NAME:       MIR_FSCA_IMPORT_XML
   PURPOSE:    Import of MIRs in XML format
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.1        2022/07/20  lomaxd     3. Added check that MASTER_ID + REVISION are present.
   2.0        2021/04/07  lomaxd     2. Tested import all vs. export all against schema.  Fixed validated version.
   1.0        2021/08/18  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'DEVICE';
    k_package_name constant varchar2(50 char) := 'MIR_FSCA_IMPORT_XML';
   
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
    k_distrib_all_stupid_flag constant varchar2(500 char) := 'All EEA, Switzerland and Turkey';

   -- Yes/No values
    k_no constant integer := 0;
    k_yes constant integer := 1;
    k_na constant integer := 2;
    k_unknown constant integer := 3;

   -- Exception handling
    ex_no_master_id_and_revision exception;
    pragma exception_init ( ex_no_master_id_and_revision, -20001 );
    k_ex_no_master_id_and_revision constant number := -20001;
    function get_flag_value (
        p_string in varchar2
    ) return integer
        deterministic;

    function to_number_no_err (
        p_string in varchar2
    ) return number
        deterministic;

    function import_mir_fsca (
        p_xml       in xmltype,
        p_master_id in number,
        p_revision  in number
    ) return integer;

    function import_mir_fsca (
        p_xml       in clob,
        p_master_id in number,
        p_revision  in number
    ) return integer;

    function import_mir_fsca (
        p_xml in clob
    ) return integer;

    function import_halo_fsca_msg_from_url (
        p_url       in varchar2,
        p_master_id in number,
        p_revision  in number
    ) return integer;

    function import_halo_fsca_msg_from_json_url (
        p_json_url  in varchar2,
        p_master_id in number,
        p_revision  in number
    ) return integer;

end mir_fsca_import_xml;
/

