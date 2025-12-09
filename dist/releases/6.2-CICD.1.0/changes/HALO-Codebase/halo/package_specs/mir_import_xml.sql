-- liquibase formatted sql
-- changeset HALO:1764324900154 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\mir_import_xml.sql
-- sqlcl_snapshot src/database/halo/package_specs/mir_import_xml.sql:null:bbf3257f0502c754537f3b20118edef4779a0022:create

create or replace package halo.mir_import_xml as
/******************************************************************************
   NAME:       MIR_IMPORT_XML
   PURPOSE:    Import of MIRs in XML format
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.2        2022/11/0?  lomaxd     4. HLP-2677: Split Import of GET_FLAG_VALUE into GET_FLAG_YNU_VALUE and GET_FLAG_YN_VALUE.
   2.1        2022/07/20  lomaxd     3. Added check that MASTER_ID + REVISION are present.
   2.0        2021/04/07  lomaxd     2. Tested import all vs. export all against schema.  Fixed validated version.
   1.0        2021/08/09  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'DEVICE';
    k_package_name constant varchar2(50 char) := 'MIR_IMPORT_XML';
   
   -- Reporter Type constants
    k_rd_type_mfr constant integer := 1;
    k_rd_type_ar constant integer := 2;
    k_rd_type_other constant integer := 3;
    k_rd_type_initial_reporter constant integer := 4;
    k_rd_type_ukrp constant integer := 5;
   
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
   
   -- Distribution Country type: COUNTRY_REGION_TYPE_ID
    k_crt_outside_eea constant integer := 1;
    k_crt_inside_eea constant integer := 2;
    k_crt_fsca_eu_candidate constant integer := 3;
   
   -- Yes/No values
    k_no constant integer := 0;
    k_yes constant integer := 1;
    k_na constant integer := 2;
    k_unknown constant integer := null;

   -- Exception handling
    ex_no_master_id_and_revision exception;
    pragma exception_init ( ex_no_master_id_and_revision, -20001 );
    k_ex_no_master_id_and_revision constant number := -20001;

   -- Must be public to be used in SQL
   --FUNCTION GET_FLAG_VALUE (p_String IN VARCHAR2) RETURN INTEGER DETERMINISTIC;
    function get_flag_ynu_value (
        p_string in varchar2
    ) return integer
        deterministic;

    function get_flag_yn_value (
        p_string in varchar2
    ) return integer
        deterministic;

    function to_number_no_err (
        p_string in varchar2
    ) return number
        deterministic;

   --FUNCTION GET_MIR_G_k_2_3_r_ACTIVE_SUBSTANCES (p_ICSR_Master_ID IN NUMBER, p_ICSR_Revision IN NUMBER, p_Drug_ID IN NUMBER) RETURN XMLTYPE;  -- Needs to be public for Drug call
    function import_mir (
        p_xml       in xmltype,
        p_master_id in integer,
        p_revision  in integer
    ) return integer;

    function import_mir (
        p_xml       in clob,
        p_master_id in integer,
        p_revision  in integer
    ) return integer;

    function import_mir (
        p_xml in clob
    ) return integer;

    function import_halo_mir_msg (
        p_xml       in xmltype,
        p_master_id in integer,
        p_revision  in integer
    ) return integer;

    function import_halo_mir_msg (
        p_xml       in clob,
        p_master_id in integer,
        p_revision  in integer
    ) return integer;

    function import_halo_mir_msg (
        p_xml in clob
    ) return integer;

    function import_halo_mir_msg_from_url (
        p_url       in varchar2,
        p_master_id in integer,
        p_revision  in integer
    ) return integer;

    function import_halo_mir_msg_from_json_url (
        p_json_url  in varchar2,
        p_master_id in integer,
        p_revision  in integer
    ) return integer;

end mir_import_xml;
/

