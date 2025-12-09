-- liquibase formatted sql
-- changeset HALO:1764324783998 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\mir_import_xml.sql
-- sqlcl_snapshot src/database/halo/package_bodies/mir_import_xml.sql:null:b43edbaaf78695f76ebb680fdb84651c3db38c75:create

create or replace package body halo.mir_import_xml as
/******************************************************************************
   NAME:       MIR_IMPORT_XML
   PURPOSE:    Import of MIRs in XML format
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   3.9        2025/02/11  LS         39. CUST-1329: Added new logic to include region "reporterUKRP"
   3.8        2025/02/06  LS         38. CUST-1337: Added "udiIssueEntity"
   3.7        2025/01/13  prai       37. CUST-1298: Changed the datatype for column MFR_PRELIM_ANALYSIS (table: MIR_MFR_INVESTIGATION) to CLOB from VARCHAR2(4000)
   3.7        2024/12/23  LS         36. CUST-1329: Added "UKABIdNum" and "UKABCertNum"
   3.6        2024/05/10  GK         35. HLP-9116: Added checks to functions IMPORT_ADMIN_INFO, IMPORT_DEVICE_INFO, IMPORT_CLINICAL_EVENT_INFO, IMPORT_PATIENT_INFO, IMPORT_INITIAL_REPORTER_INFO, IMPORT_MFR_INVEST if entries already exist
                                                   If they do, return variables are filled with existing PK
   3.5        2023/09/05  VK         33. HLP-6252: Removed commit to fix the rollback issue, updated the CREATION_DATE insert to limit it to column length
   3.4        2023/07/25  VK         32. HLP-5720: Updated GET_FLAG_YNU_VALUE function to align it with the LV values
   3.32       2023/07/13  mgupta     34. HLP-5705: Updated datatype for column SUBJECT_ID in MIR_SAE table.
   3.31       2023/07/05  mgupta     33. HLP-5551: Increase MIR_SAE_CUSTOM eventClassification field size to 100 char.
   3.3        2023/05/25  ndongre    32. HLP-4347: Increase MIR_SAE_CUSTOM fields to 4,000 CHAR																						   
   3.2        2023/02/22  lomaxd     31. HLP-3081: Increase GMM DATAELEMENT_VALUE to 4,000 CHAR - adjust truncation length of custom values.
   3.1        2023/02/22  lomaxd     30. HLP-3482: Sort GMDN CT Codes, putting those in the MHRA Collection at the top - moved to MIR_CODING
   3.03       2023/02/14  lomaxd     29. HLP-3482: Added preservation of the order of GMDN CT terms in the report.
   3.03       2023/02/10  lomaxd     28. HLP-3605: Removeed ALLOW_CONTACT_FLAG from MIR_REPORTER_DETAILS level.  It is set for the Initial Reporter only.
   3.02       2023/02/03  mgupta     27. HLP-3449: Missing data from SAE CI records(Added one column in insert statement of MIR_SAE table)
   3.01       2022/12/02  lomaxd     26. HLP-3015: Removed delete before import
   3.0        2022/12/01  pgupta     25. HLP-3010: Updated IMPORT_CUSTOM_TAGS function for SAE custom tags import
   2.90       2022/11/24  lomaxd     24. HLP-2924: Delete any existing records under this MASTER_ID + REVISION which can cause constraint violations (1 record per case).
   2.89       2022/11/24  lomaxd     23. HLP-2625: Fail the case if custom tags fail to import.  They are critical to an SAE
   2.88       2022/11/23  lomaxd     23. HLP-2846: MIR_PMCFPMPF_ID, MIR_MFR_INV_CODE_CHOICE
   2.87       2022/11/17  lomaxd     22. HLP-2846: Fixed insert into GOM_MASTER_METADATA.  Call Sequence directly to avoid use of faulty trigger.
   2.86       2022/11/14  lomaxd     21. HLP-2625: Improved "safety features" around importing Contact Info, to avoid getting constraint error upon inserting a 2nd.
   2.85       2022/11/04  lomaxd     20. Made Root Causes + Mfr. Why Not Reportable CLOB to match DB.
   2.84       2022/11/04  lomaxd     19. HLP-2677: Split Import of GET_FLAG_VALUE into GET_FLAG_YNU_VALUE and GET_FLAG_YN_VALUE.
   2.83       2022/11/03  pgupta     18. HLP-2625: Removed investigational fields from SAE_DATA_INSERT_CALL. Imported SAE fields from wrapper in this package.
   2.82       2022/10/18  lomaxd     17. Try to avoid importing empty Contact Info Reporter + Reporter Details records. 
   2.81       2022/10/18  lomaxd     16. HLP-2405: Fixed commit/rollback bugs 
   2.8        2022/10/17  lomaxd     15. HLP-2405: Moved call to EVENT_MANAGEMENT to correct procedure (non-wrapper)
   2.71       2022/09/27  lomaxd     14. Comments only, clarifying FSCA fields
   2.7        2022/09/22  lomaxd     13. HLP-2324: Patient HCP 1.6.1 + 1.6.2 field extensions for MHRA
   2.6        2022/09/15  lomaxd     12. HLP-2290: Remove MASTER_ID + REVISION from MIR_REPORTER_DETAILS to avoid mismatched data
   2.5        2022/08/11  lomaxd     11. Removed MASTER_ID + REVISION from MIR_DEVICE_INFO_GMDN_CTS
   2.4        2022/07/26  lomaxd     10. HLP-1074: Changed <allowContact> to only be persisted in MIR_INITIAL_REPORTER_INFO 
   2.3        2022/07/20  lomaxd     9. Added check that MASTER_ID + REVISION are present
   2.22       2022/07/20  lomaxd     8. Fixed Custom fields bug (if no SAE tags, then exception was thrown).
   2.21       2022/07/04  lomaxd     7. Added Trim to Custom Tags
   2.2        2022/07/04  lomaxd     6. Added Custom Tags ingestion
   2.1        2022/06/07  lomaxd     5. Add Type parameter to CREATE_INITIAL_REVISION call
   2.0        2021/04/07  lomaxd     4. Tested import all vs. export all against schema.  Fixed validated version.
   1.2        2022/03/10  lomaxd     3. Added PatientHCP 1.6 fields
   1.1        2022/03/03  lomaxd     2. Added call to MIR Coding via EVENT_MANAGEMENT
   1.0        2021/08/09  lomaxd     1. Created this package
******************************************************************************/

   -- *************************************************** UTILITY CODE ***************************************************

    procedure write_log (
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is
    begin
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                 p_text);
    end write_log;

    procedure log_error (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_error, p_logtext);
    end log_error;

    procedure log_warn (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
    end log_warn;

    procedure log_info (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
    end log_info;

    procedure log_debug (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_debug, p_logtext);
    end log_debug;
   
   -- Counterpart in MIR_IMPORT_XML:  GET_FLAG_YNU_CODE
    function get_flag_ynu_value (
        p_string in varchar2
    ) return integer
        deterministic
    is

        v_input  varchar2(2000 char) := upper(trim(p_string));
        v_result integer := k_unknown;   -- Default to unknown
    begin
      -- Check for No/False
        if ( v_input like 'N%' )
        or ( v_input like 'F%' ) then
            v_result := k_no;
        end if;

      -- Check for Yes/True
        if ( v_input like 'Y%' )
        or ( v_input like 'T%' ) then
            v_result := k_yes;
        end if;

      -- Check for Unknown
        if ( v_input like 'U%' ) then
         --v_result := k_Unknown;   -- HLP-5720
            v_result := k_na;   -- HLP-5720
        end if;
        return v_result;
    end get_flag_ynu_value;
   
   -- Counterpart in MIR_IMPORT_XML:  GET_FLAG_YN_CODE
    function get_flag_yn_value (
        p_string in varchar2
    ) return integer
        deterministic
    is

        v_input  varchar2(2000 char) := upper(trim(p_string));
        v_result integer := null;   -- Default to NULL
    begin
      -- Check for No/False
        if ( v_input like 'N%' )
        or ( v_input like 'F%' ) then
            v_result := k_no;
        end if;

      -- Check for Yes/True
        if ( v_input like 'Y%' )
        or ( v_input like 'T%' ) then
            v_result := k_yes;
        end if;

        return v_result;
    end get_flag_yn_value;

    function to_number_no_err (
        p_string in varchar2
    ) return number
        deterministic
    is
        v_input  varchar2(2000 char) := trim(p_string);
        v_result number := null;   -- Default to unknown
    begin
        begin
            v_result := to_number ( v_input );
        exception
            when others then
                null;
        end;
        return v_result;
    end;

   -- *************************************************** MAIN CODE ***************************************************
   

   -- ****************************************************************** IMPORT MIR ******************************************************************

    function import_contact_info (
        p_xml       in xmltype,
        p_master_id in integer,
        p_revision  in integer
    ) return integer is

        v_contact_info_section_tag  varchar2(250 char);
        v_xpath_contact_info        varchar2(250 char);
        v_xpath_other               varchar2(250 char);
        v_xpath_mfr                 varchar2(250 char);
        v_xpath_ar                  varchar2(250 char);
        v_mfr_reporter_details_pk   integer;
        v_auth_reporter_details_pk  integer;
        v_other_reporter_details_pk integer;
        v_row_count                 integer;
        v_contact_info_pk           integer;
        cond                        integer;
    begin
      
      
      -- Build the section tag, which must be one of:
      -- reporterMfr
      -- reporterAR
      -- reporterOther
      --v_contact_info_section_tag := CASE p_Reporter_Details_Type_ID
                                       --WHEN k_RD_TYPE_Mfr THEN 'reporterMfr'
                                       --WHEN k_RD_TYPE_AR THEN 'reporterAR'
                                       --WHEN k_RD_TYPE_Other THEN 'reporterOther' ELSE 'reporterOther'
                                    --END;

        select
            case
                when existsnode(p_xml, '/incident/admin_info/contact_info/reporterMfr') = 1   then
                    'reporterMfr'
                when existsnode(p_xml, '/incident/admin_info/contact_info/reporterAR') = 1    then
                    'reporterAR'
                when existsnode(p_xml, '/incident/admin_info/contact_info/reporterOther') = 1 then
                    'reporterOther'
                when existsnode(p_xml, '/incident/admin_info/contact_info/reporterUKRP') = 1  then
                    'reporterUKRP'
                else
                    'reporterOther'
            end
        into v_contact_info_section_tag
        from
            dual;

        cond :=
            case v_contact_info_section_tag
                when 'reporterMfr'  then
                    k_rd_type_mfr
                when 'reporterAR'   then
                    k_rd_type_ar
                when 'reporterUKRP' then
                    k_rd_type_ukrp
                else
                    k_rd_type_other
            end;

        log_debug('IMPORT_CONTACT_INFO',
                  'BEGIN, for type: ' || to_char(v_contact_info_section_tag));

      -- Build xpath as one variable, because we can't hardcode the concatenation inside the XMLTABLE expression!
        v_xpath_contact_info := '/incident/admin_info/contact_info/' || v_contact_info_section_tag;
        v_xpath_other := v_xpath_contact_info || '/reporterDetails';
        v_xpath_mfr := v_xpath_contact_info || '/mfrDetails';
        v_xpath_ar := v_xpath_contact_info || '/arDetails';

      -- Reporter Mfr/AR/Other -> [Other] Reporter Details
        insert into mir_reporter_details tgt (
            tgt.mir_reporter_details_id,
            tgt.org_name, 
         --TGT.SINGLE_REG_NUM,   -- Not in reporter* 
            tgt.contact_first_name,
            tgt.contact_last_name,
            tgt.address,
            tgt.street,
            tgt.street_num,
            tgt.city,
            tgt.country,
            tgt.po_box,
            tgt.postcode,
            tgt.phone,
            tgt.email_address,
            tgt.mir_reporter_details_type_id
         --TGT.MAP_ORG_ENTITIES_ID   
        )
            select
                seq_mir_reporter_details_pk.nextval mir_reporter_details_id,
                trim(src.org_name)                  org_name, 
         --TRIM(SRC.SINGLE_REG_NUM)                 SINGLE_REG_NUM,   -- Not in reporter* 
                trim(src.contact_first_name)        contact_first_name,
                trim(src.contact_last_name)         contact_last_name,
                trim(src.address)                   address,
                trim(src.street)                    street,
                trim(src.street_num)                street_num,
                trim(src.city)                      city,
                substr(
                    trim(src.country),
                    1,
                    2
                )                                   country,  -- One of the data files contained 'World' 
                trim(src.po_box)                    po_box,
                trim(src.postcode)                  postcode,
                trim(src.phone)                     phone,
                trim(src.email_address)             email_address,
                k_rd_type_other                     mir_reporter_details_type_id 
         --SRC.MAP_ORG_ENTITIES_ID                  MAP_ORG_ENTITIES_ID,
            from
                dual x,
                xmltable ( v_xpath_other
                        passing p_xml
                    columns
                        org_name varchar2(4000 char) path 'reporterOrgName',
                  --SINGLE_REG_NUM       VARCHAR2 (4000 CHAR) PATH 'mfrSRN',
                        contact_first_name varchar2(4000 char) path 'reporterContactPersonFirstName',
                        contact_last_name varchar2(4000 char) path 'reporterContactPersonSecondName',
                        address varchar2(4000 char) path 'reporterOrgAddress',
                        street varchar2(4000 char) path 'reporterOrgStreet',
                        street_num varchar2(4000 char) path 'reporterOrgStreetNum',
                        city varchar2(4000 char) path 'reporterOrgCity',
                        country varchar2(4000 char) path 'reporterOrgCountry',
                        po_box varchar2(4000 char) path 'reporterOrgPOBox',
                        postcode varchar2(4000 char) path 'reporterOrgPostcode',
                        phone varchar2(4000 char) path 'reporterOrgPhone',
                        email_address varchar2(4000 char) path 'reporterOrgEmailAddress'
                )    src
            where
                    existsnode(p_xml, v_xpath_other) > 0
                and -- Only if a field is populated
                 ( trim(src.org_name) is not null
                      or trim(src.contact_first_name) is not null
                      or trim(src.contact_last_name) is not null
                      or trim(src.address) is not null
                      or trim(src.street) is not null
                      or trim(src.street_num) is not null
                      or trim(src.city) is not null
                      or substr(
                    trim(src.country),
                    1,
                    2
                ) is not null
                      or trim(src.po_box) is not null
                      or trim(src.postcode) is not null
                      or trim(src.phone) is not null
                      or trim(src.email_address) is not null );
      --RETURNING MIR_REPORTER_DETAILS_ID INTO v_other_reporter_details_pk;
        v_row_count := sql%rowcount;
        if v_row_count > 0 then
            v_other_reporter_details_pk := seq_mir_reporter_details_pk.currval;
        end if;
        log_debug('IMPORT_CONTACT_INFO',
                  'Master_ID='
                  || to_char(p_master_id)
                  || ', v_other_reporter_details_pk='
                  || to_char(v_other_reporter_details_pk));

      -- Reporter Mfr/AR/Other -> Manufacturer Reporter Details
        insert into mir_reporter_details tgt (
            tgt.mir_reporter_details_id,
            tgt.org_name,
            tgt.single_reg_num,
            tgt.contact_first_name,
            tgt.contact_last_name,
            tgt.address,
            tgt.street,
            tgt.street_num,
            tgt.city,
            tgt.country,
            tgt.po_box,
            tgt.postcode,
            tgt.phone,
            tgt.email_address,
            tgt.mir_reporter_details_type_id
         --TGT.MAP_ORG_ENTITIES_ID   
        )
            select
                seq_mir_reporter_details_pk.nextval mir_reporter_details_id,
                trim(src.org_name)                  org_name,
                trim(single_reg_num)                single_reg_num,
                trim(src.contact_first_name)        contact_first_name,
                trim(src.contact_last_name)         contact_last_name,
                trim(src.address)                   address,
                trim(src.street)                    street,
                trim(src.street_num)                street_num,
                trim(src.city)                      city,
                substr(
                    trim(src.country),
                    1,
                    2
                )                                   country,  -- One of the data files contained 'World' 
                trim(src.po_box)                    po_box,
                trim(src.postcode)                  postcode,
                trim(src.phone)                     phone,
                trim(src.email_address)             email_address,
                k_rd_type_mfr                       mir_reporter_details_type_id 
         --SRC.MAP_ORG_ENTITIES_ID
            from
                dual x,
                xmltable ( v_xpath_mfr
                        passing p_xml
                    columns
                        org_name varchar2(4000 char) path 'mfrName',
                        single_reg_num varchar2(4000 char) path 'mfrSRN',
                        contact_first_name varchar2(4000 char) path 'mfrContactPersonFirstName',
                        contact_last_name varchar2(4000 char) path 'mfrContactPersonSecondName',
                        address varchar2(4000 char) path 'mfrAddress',
                        street varchar2(4000 char) path 'mfrOrgStreet',
                        street_num varchar2(4000 char) path 'mfrOrgStreetNum',
                        city varchar2(4000 char) path 'mfrCity',
                        country varchar2(4000 char) path 'mfrCountry',
                        po_box varchar2(4000 char) path 'mfrOrgPOBox',
                        postcode varchar2(4000 char) path 'mfrPostcode',
                        phone varchar2(4000 char) path 'mfrPhone',
                        email_address varchar2(4000 char) path 'mfrEmailAddress'
                )    src
            where
                    existsnode(p_xml, v_xpath_mfr) > 0
                and -- Only if a field is populated
                 ( trim(src.org_name) is not null
                      or trim(src.single_reg_num) is not null
                      or trim(src.contact_first_name) is not null
                      or trim(src.contact_last_name) is not null
                      or trim(src.address) is not null
                      or trim(src.street) is not null
                      or trim(src.street_num) is not null
                      or trim(src.city) is not null
                      or substr(
                    trim(src.country),
                    1,
                    2
                ) is not null
                      or trim(src.po_box) is not null
                      or trim(src.postcode) is not null
                      or trim(src.phone) is not null
                      or trim(src.email_address) is not null );

        v_row_count := sql%rowcount;
        if v_row_count > 0 then
            v_mfr_reporter_details_pk := seq_mir_reporter_details_pk.currval;
        end if;
        log_debug('IMPORT_CONTACT_INFO',
                  'Master_ID='
                  || to_char(p_master_id)
                  || ', v_mfr_reporter_details_pk='
                  || v_mfr_reporter_details_pk);

      -- Reporter Mfr/AR/Other -> Authorised Reporter Details
        insert into mir_reporter_details tgt (
            tgt.mir_reporter_details_id,
            tgt.org_name,
            tgt.single_reg_num,
            tgt.contact_first_name,
            tgt.contact_last_name,
            tgt.address,
            tgt.street,
            tgt.street_num,
            tgt.city,
            tgt.country,
            tgt.po_box,
            tgt.postcode,
            tgt.phone,
            tgt.email_address,
            tgt.mir_reporter_details_type_id
         --TGT.MAP_ORG_ENTITIES_ID   
        )
            select
                seq_mir_reporter_details_pk.nextval mir_reporter_details_id,
                trim(src.org_name)                  org_name,
                trim(single_reg_num)                single_reg_num,
                trim(src.contact_first_name)        contact_first_name,
                trim(src.contact_last_name)         contact_last_name,
                trim(src.address)                   address,
                trim(src.street)                    street,
                trim(src.street_num)                street_num,
                trim(src.city)                      city,
                substr(
                    trim(src.country),
                    1,
                    2
                )                                   country,  -- One of the data files contained 'World' 
                trim(src.po_box)                    po_box,
                trim(src.postcode)                  postcode,
                trim(src.phone)                     phone,
                trim(src.email_address)             email_address,
                k_rd_type_ar                        mir_reporter_details_type_id
         --SRC.MAP_ORG_ENTITIES_ID
            from
                dual x,
                xmltable ( v_xpath_ar
                        passing p_xml
                    columns
                        org_name varchar2(4000 char) path 'ARName',
                        single_reg_num varchar2(4000 char) path 'ARSRN',
                        contact_first_name varchar2(4000 char) path 'ARContactPersonFirstName',
                        contact_last_name varchar2(4000 char) path 'ARContactPersonSecondName',
                        address varchar2(4000 char) path 'ARAddress',
                        street varchar2(4000 char) path 'ARStreet',
                        street_num varchar2(4000 char) path 'ARStreetNum',
                        city varchar2(4000 char) path 'ARCity',
                        country varchar2(4000 char) path 'ARCountry',
                        po_box varchar2(4000 char) path 'ARPOBox',
                        postcode varchar2(4000 char) path 'ARPostCode',
                        phone varchar2(4000 char) path 'ARPhone',
                        email_address varchar2(4000 char) path 'AREmailAddress'
                )    src
            where
                    existsnode(p_xml, v_xpath_ar) > 0
                and -- Only if a field is populated
                 ( trim(src.org_name) is not null
                      or trim(src.single_reg_num) is not null
                      or trim(src.contact_first_name) is not null
                      or trim(src.contact_last_name) is not null
                      or trim(src.address) is not null
                      or trim(src.street) is not null
                      or trim(src.street_num) is not null
                      or trim(src.city) is not null
                      or substr(
                    trim(src.country),
                    1,
                    2
                ) is not null
                      or trim(src.po_box) is not null
                      or trim(src.postcode) is not null
                      or trim(src.phone) is not null
                      or trim(src.email_address) is not null );

        v_row_count := sql%rowcount;
        if v_row_count > 0 then
            v_auth_reporter_details_pk := seq_mir_reporter_details_pk.currval;
        end if;
        log_debug('IMPORT_CONTACT_INFO',
                  'Master_ID='
                  || to_char(p_master_id)
                  || ', v_auth_reporter_details_pk='
                  || v_auth_reporter_details_pk);
      

      -- Contact Info
      -- Important:  Create only 1 MIR_CONTACT_INFO_REPORTER record!
      --v_contact_info_pk := SEQ_MIR_CONTACT_INFO_REPORTER_PK.nextVal;
        insert into mir_contact_info_reporter tgt (
            tgt.mir_contact_info_reporter_id,
            tgt.master_id,
            tgt.revision,
            tgt.mir_contact_info_auth_rep_details_id,
            tgt.mir_contact_info_mfr_rep_details_id,
            tgt.mir_contact_info_other_rep_details_id,
            tgt.status_reporter,
            tgt.mir_reporter_details_type_id,
            tgt.other_reporter_type_text
        )
            select
                seq_mir_contact_info_reporter_pk.nextval mir_contact_info_reporter_id,
                p_master_id                              master_id,
                p_revision                               revision,
                v_auth_reporter_details_pk               mir_contact_info_auth_rep_details_id,
                v_mfr_reporter_details_pk                mir_contact_info_mfr_rep_details_id,
                v_other_reporter_details_pk              mir_contact_info_other_rep_details_id,
                trim(src.status_reporter)                status_reporter,
                cond                                     mir_reporter_details_type_id,
                trim(src.reporter_other_text)            reporter_other_text
            from
                dual x,
                xmltable ( v_xpath_contact_info
                        passing p_xml
                    columns
                        status_reporter varchar2(4000 char) path 'statusReporter',
                        reporter_other_text varchar2(4000 char) path 'reporterOtherText'
                )    src
      --WHERE EXISTSNODE (p_XML, v_xpath_contact_info) > 0
            where
                ( 0 = 1 )
                or ( v_auth_reporter_details_pk is not null )
                or ( v_mfr_reporter_details_pk is not null )
                or ( v_other_reporter_details_pk is not null );

        if sql%rowcount > 0 then
            v_contact_info_pk := seq_mir_contact_info_reporter_pk.currval;
        end if;
        log_debug('IMPORT_CONTACT_INFO',
                  'Master_ID='
                  || to_char(p_master_id)
                  || ', v_contact_info_pk='
                  || to_char(v_contact_info_pk)
                  || ' (Contact Info kind: '
                  || v_contact_info_section_tag
                  || ')');

        return v_contact_info_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_CONTACT_INFO',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_contact_info;

    function import_admin_info (
        p_xml       in xmltype,
        p_master_id in integer,
        p_revision  in integer
    ) return integer is
        v_row_count         integer;
        v_admin_info_pk     integer;
        v_contact_info_pk   integer;
        status_reporer_info integer;

      -- Delete later
      --v_xpath_contact_info          INTEGER;
    begin
        log_debug('IMPORT_ADMIN_INFO', 'BEGIN');

--      BEGIN
--         v_xpath_contact_info := '/incident/admin_info/contact_info/reporterMfr';
--         SELECT 1
--         INTO   v_mfr_reporter_details_pk
--         FROM   DUAL X,
--                XMLTABLE(v_xpath_contact_info
--                  PASSING p_XML
--                  COLUMNS
--                     STATUS_REPORTER       VARCHAR2 (4000 CHAR) PATH 'statusReporter',
--                     REPORTER_OTHER_TEXT   VARCHAR2 (4000 CHAR) PATH 'reporterOtherText'
--                  ) SRC
--         WHERE EXISTSNODE (p_XML, v_xpath_contact_info) > 0;
--         LOG_DEBUG ('IMPORT_ADMIN_INFO', 'DL DEBUG, found contact_info/reporterMfr: ' || to_char(v_mfr_reporter_details_pk));
--      EXCEPTION
--         WHEN OTHERS THEN
--            NULL;
--      END;
--
--      BEGIN
--         v_xpath_contact_info := '/incident/admin_info/contact_info/reporterAR';
--         SELECT 1
--         INTO   v_auth_reporter_details_pk
--         FROM   DUAL X,
--                XMLTABLE(v_xpath_contact_info
--                  PASSING p_XML
--                  COLUMNS
--                     STATUS_REPORTER       VARCHAR2 (4000 CHAR) PATH 'statusReporter',
--                     REPORTER_OTHER_TEXT   VARCHAR2 (4000 CHAR) PATH 'reporterOtherText'
--                  ) SRC
--         WHERE EXISTSNODE (p_XML, v_xpath_contact_info) > 0;
--         LOG_DEBUG ('IMPORT_ADMIN_INFO', 'DL DEBUG, found contact_info/reporterAR: ' || to_char(v_auth_reporter_details_pk));
--      EXCEPTION
--         WHEN OTHERS THEN
--            NULL;
--      END;
--
--      BEGIN
--         v_xpath_contact_info := '/incident/admin_info/contact_info/reporterOther';
--         SELECT 1
--         INTO   v_other_reporter_details_pk
--         FROM   DUAL X,
--                XMLTABLE(v_xpath_contact_info
--                  PASSING p_XML
--                  COLUMNS
--                     STATUS_REPORTER       VARCHAR2 (4000 CHAR) PATH 'statusReporter',
--                     REPORTER_OTHER_TEXT   VARCHAR2 (4000 CHAR) PATH 'reporterOtherText'
--                  ) SRC
--         WHERE EXISTSNODE (p_XML, v_xpath_contact_info) > 0;
--         LOG_DEBUG ('IMPORT_ADMIN_INFO', 'DL DEBUG, found contact_info/reporterOther: ' || to_char(v_other_reporter_details_pk));
--      EXCEPTION
--         WHEN OTHERS THEN
--            NULL;
--      END;

        begin
            select
                mir_admin_info_id
            into v_admin_info_pk
            from
                mir_admin_info
            where
                    master_id = p_master_id
                and revision = p_revision;

        exception
            when no_data_found then
                v_admin_info_pk := null;
        end;

        if v_admin_info_pk is null then
            v_contact_info_pk := import_contact_info(
                p_xml       => p_xml,
                p_master_id => p_master_id,
                p_revision  => p_revision
            );

            if v_contact_info_pk is not null then
                select
                    mir_reporter_details_type_id
                into status_reporer_info
                from
                    mir_contact_info_reporter
                where
                    mir_contact_info_reporter_id = v_contact_info_pk;

            end if;
          
          -- Admin Info
            insert into mir_admin_info tgt (
                tgt.mir_admin_info_id,
                tgt.master_id,
                tgt.revision,
                tgt.mir_contact_info_rep_ar_id,
                tgt.mir_contact_info_rep_mfr_id,
                tgt.mir_contact_info_rep_other_id,
                tgt.nca_name,
                tgt.nca_eudamed_num,
                tgt.nca_ref_num,
                tgt.eudamed_ref_num,
                tgt.report_date,
                tgt.adverse_event_date_from,
                tgt.adverse_event_date_to,
                tgt.mfr_awareness_date,
                tgt.report_type,
                tgt.report_next_date,
                tgt.event_classification,
                tgt.mfr_ref_num
            )
                select
                    seq_mir_admin_info_pk.nextval     mir_admin_info_id,
                    p_master_id                       master_id,
                    p_revision                        revision,
                    case
                        when status_reporer_info in ( 2, 5 ) then
                            v_contact_info_pk
                        else
                            null
                    end                               mir_contact_info_rep_ar_id,
                    case
                        when status_reporer_info = 1 then
                            v_contact_info_pk
                        else
                            null
                    end                               mir_contact_info_rep_mfr_id,
                    case
                        when status_reporer_info = 3 then
                            v_contact_info_pk
                        else
                            null
                    end                               mir_contact_info_rep_other_id,
                    trim(src.nca_name)                nca_name,
                    trim(src.nca_eudamed_num)         nca_eudamed_num,
                    trim(src.nca_ref_num)             nca_ref_num,
                    trim(src.ref_num_eudamed)         ref_num_eudamed,
                    trim(src.report_date)             report_date,
                    trim(src.adverse_event_date_from) adverse_event_date_from,
                    trim(src.adverse_event_date_to)   adverse_event_date_to,
                    trim(src.mfr_awareness_date)      mfr_awareness_date,
                    trim(src.report_type)             report_type,
                    trim(src.report_next_date)        report_next_date,
                    trim(src.event_classification)    event_classification,
                    trim(src.mfr_ref)                 mfr_ref
                from
                    dual x,
                    xmltable ( '/incident/admin_info'
                            passing p_xml
                        columns
                            nca_name varchar2(4000 char) path 'ncaName',
                            nca_eudamed_num varchar2(4000 char) path 'ncaEudamedNum',
                            nca_ref_num varchar2(4000 char) path 'ncaReportNo',
                            ref_num_eudamed varchar2(4000 char) path 'refNumEudamed',
                            report_date date path 'reportDate',
                            adverse_event_date_from date path 'adverseEventDateFrom',
                            adverse_event_date_to date path 'adverseEventDateTo',
                            mfr_awareness_date date path 'mfrAwarenessDate',
                            report_type varchar2(4000 char) path 'reportType',
                            report_next_date date path 'reportNextDate',
                            event_classification varchar2(4000 char) path 'eventClassification',
                            mfr_ref varchar2(4000 char) path 'mfrRef'
                    )    src;

            v_row_count := sql%rowcount;
            if v_row_count > 0 then
                v_admin_info_pk := seq_mir_admin_info_pk.currval;
            end if;
    
          -- List Items
          -- N.B. All these diddly little tables don't have MASTER_ID + REVISION
    
          -- 1. ncaRefMultiDev + ncaRefMultiDevLI
            insert into mir_nca_ref_multi_dev tgt (
                tgt.mir_nca_ref_multi_dev_id,
                tgt.mir_admin_info_id,
                tgt.nca_ref_multi_dev_value
            )
                select
                    seq_mir_nca_ref_multi_dev_pk.nextval mir_nca_ref_multi_dev_id,
                    v_admin_info_pk                      mir_admin_info_id,
                    src2.nca_ref_multi_dev_value         nca_ref_multi_dev_value  -- Trim below!
                from
                    (
                        select
                            trim(src.nca_ref_multi_dev_value) nca_ref_multi_dev_value
                        from
                            dual x,
                            xmltable ( '/incident/admin_info'
                                    passing p_xml
                                columns
                                    nca_ref_multi_dev_value varchar2(4000 char) path 'ncaRefMultiDev'
                            )    src
                        union
                        select
                            trim(src.nca_ref_multi_dev_value) nca_ref_multi_dev_value
                        from
                            dual x,
                            xmltable ( '/incident/admin_info/ncaRefMultiDevLI'
                                    passing p_xml
                                columns
                                    nca_ref_multi_dev_value varchar2(4000 char) path '.'
                            )    src
                    ) src2
                where
                    src2.nca_ref_multi_dev_value is not null;   
          
          -- 2. eudamedRefMultiDev + eudamedRefMultiDevlI
            insert into mir_eudamed_ref_multi_dev tgt (
                tgt.mir_eudamed_ref_multi_dev_id,
                tgt.mir_admin_info_id,
                tgt.eudamed_ref_multi_dev_value
            )
                select
                    seq_mir_eudamed_ref_multi_dev_pk.nextval mir_eudamed_ref_multi_dev_id,
                    v_admin_info_pk                          mir_admin_info_id,
                    src2.eudamed_ref_multi_dev_value         eudamed_ref_multi_dev_value  -- Trim below!
                from
                    (
                        select
                            trim(src.eudamed_ref_multi_dev_value) eudamed_ref_multi_dev_value
                        from
                            dual x,
                            xmltable ( '/incident/admin_info'
                                    passing p_xml
                                columns
                                    eudamed_ref_multi_dev_value varchar2(4000 char) path 'eudamedRefMultiDev'
                            )    src
                        union
                        select
                            trim(src.eudamed_ref_multi_dev_value) eudamed_ref_multi_dev_value
                        from
                            dual x,
                            xmltable ( '/incident/admin_info/eudamedRefMultiDevLI'
                                    passing p_xml
                                columns
                                    eudamed_ref_multi_dev_value varchar2(4000 char) path '.'
                            )    src
                    ) src2
                where
                    src2.eudamed_ref_multi_dev_value is not null;   
    
          -- 3. mfrRefMultiDev + mfrRefMultiDevLI
            insert into mir_mfr_ref_multi_dev tgt (
                tgt.mir_mfr_ref_multi_dev_id,
                tgt.mir_admin_info_id,
                tgt.mfr_ref_multi_dev_value
            )
                select
                    seq_mir_mfr_ref_multi_dev_pk.nextval mir_mfr_ref_multi_dev_id,
                    v_admin_info_pk                      mir_admin_info_id,
                    src2.mfr_ref_multi_dev_value         mfr_ref_multi_dev_value  -- Trim below!
                from
                    (
                        select
                            trim(src.mfr_ref_multi_dev_value) mfr_ref_multi_dev_value
                        from
                            dual x,
                            xmltable ( '/incident/admin_info'
                                    passing p_xml
                                columns
                                    mfr_ref_multi_dev_value varchar2(4000 char) path 'mfrRefMultiDev'
                            )    src
                        union
                        select
                            trim(src.mfr_ref_multi_dev_value) mfr_ref_multi_dev_value
                        from
                            dual x,
                            xmltable ( '/incident/admin_info/mfrRefMultiDevLI'
                                    passing p_xml
                                columns
                                    mfr_ref_multi_dev_value varchar2(4000 char) path '.'
                            )    src
                    ) src2
                where
                    src2.mfr_ref_multi_dev_value is not null;   
    
          -- FSCA references
    
          -- 4. ncaRefFSCA + ncaRefFSCALI
          -- Equivalent to FSCA_NCA_COORDINATING in an FSCA report (do not populate for MIR)
            insert into mir_nca_ref_fsca tgt (
                tgt.mir_nca_ref_fsca_id,
                tgt.mir_admin_info_id,
                tgt.nca_ref_fsca_value
            )
                select
                    seq_mir_nca_ref_fsca_pk.nextval mir_nca_ref_fsca_id,
                    v_admin_info_pk                 mir_admin_info_id,
                    src2.nca_ref_fsca_value         nca_ref_fsca_value  -- Trim below!
                from
                    (
                        select
                            trim(src.nca_ref_fsca_value) nca_ref_fsca_value
                        from
                            dual x,
                            xmltable ( '/incident/admin_info'
                                    passing p_xml
                                columns
                                    nca_ref_fsca_value varchar2(4000 char) path 'ncaRefFSCA'
                            )    src
                        union
                        select
                            trim(src.nca_ref_fsca_value) nca_ref_fsca_value
                        from
                            dual x,
                            xmltable ( '/incident/admin_info/ncaRefFSCALI'
                                    passing p_xml
                                columns
                                    nca_ref_fsca_value varchar2(4000 char) path '.'
                            )    src
                    ) src2
                where
                    src2.nca_ref_fsca_value is not null;   
          
          -- 5. eudamedRefFSCA + eudamedRefFSCAlI
          -- Equivalent to FSCA_INCIDENCE_REF_NUM in an FSCA report (do not populate for MIR)
            insert into mir_eudamed_ref_fsca tgt (
                tgt.mir_eudamed_ref_fsca_id,
                tgt.mir_admin_info_id,
                tgt.eudamed_ref_fsca_value
            )
                select
                    seq_mir_eudamed_ref_fsca_pk.nextval mir_eudamed_ref_fsca_id,
                    v_admin_info_pk                     mir_admin_info_id,
                    src2.eudamed_ref_fsca_value         eudamed_ref_fsca_value  -- Trim below!
                from
                    (
                        select
                            trim(src.eudamed_ref_fsca_value) eudamed_ref_fsca_value
                        from
                            dual x,
                            xmltable ( '/incident/admin_info'
                                    passing p_xml
                                columns
                                    eudamed_ref_fsca_value varchar2(4000 char) path 'eudamedRefFSCA'
                            )    src
                        union
                        select
                            trim(src.eudamed_ref_fsca_value) eudamed_ref_fsca_value
                        from
                            dual x,
                            xmltable ( '/incident/admin_info/eudamedRefFSCALI'
                                    passing p_xml
                                columns
                                    eudamed_ref_fsca_value varchar2(4000 char) path '.'
                            )    src
                    ) src2
                where
                    src2.eudamed_ref_fsca_value is not null;   
    
          -- 6. mfrRefFSCA + mfrRefFSCALI
          -- Equivalent to FSCA_MFR_INTERNAL_NUM in an FSCA report (do not populate for MIR)
          -- In MIR it can be a list (as well as single, so it goes to MIR_MFR_REF_FSCA)
            insert into mir_mfr_ref_fsca tgt (
                tgt.mir_mfr_ref_fsca_id,
                tgt.mir_admin_info_id,
                tgt.mfr_ref_fsca_value
            )
                select
                    seq_mir_mfr_ref_fsca_pk.nextval mir_mfr_ref_fsca_id,
                    v_admin_info_pk                 mir_admin_info_id,
                    src2.mfr_ref_fsca_value         mfr_ref_fsca_value  -- Trim below!
                from
                    (
                        select
                            trim(src.mfr_ref_fsca_value) mfr_ref_fsca_value
                        from
                            dual x,
                            xmltable ( '/incident/admin_info'
                                    passing p_xml
                                columns
                                    mfr_ref_fsca_value varchar2(4000 char) path 'mfrRefFSCA'
                            )    src
                        union
                        select
                            trim(src.mfr_ref_fsca_value) mfr_ref_fsca_value
                        from
                            dual x,
                            xmltable ( '/incident/admin_info/mfrRefFSCALI'
                                    passing p_xml
                                columns
                                    mfr_ref_fsca_value varchar2(4000 char) path '.'
                            )    src
                    ) src2
                where
                    src2.mfr_ref_fsca_value is not null;   
          
          -- Not FSCA references
    
          -- 7 'psrId',
            insert into mir_psr_id tgt (
                tgt.mir_psr_id_id,
                tgt.mir_admin_info_id,
                tgt.psrid_value
            )
                select
                    seq_mir_psr_id_pk.nextval mir_psr_id_id,
                    v_admin_info_pk           mir_admin_info_id,
                    src2.psrid_value          psrid_value  -- Trim below!
                from
                    (
                        select
                            trim(src.psrid_value) psrid_value
                        from
                            dual x,
                            xmltable ( '/incident/admin_info'
                                    passing p_xml
                                columns
                                    psrid_value varchar2(4000 char) path 'psrId'
                            )    src
                        union
                        select
                            trim(src.psrid_value) psrid_value
                        from
                            dual x,
                            xmltable ( '/incident/admin_info/psrIdLI'
                                    passing p_xml
                                columns
                                    psrid_value varchar2(4000 char) path '.'
                            )    src
                    ) src2
                where
                    src2.psrid_value is not null;   
          
          -- 8 'pmcfpmpfId',
            insert into mir_pmcfpmpf_id tgt (
                tgt.mir_pmcfpmpf_id_id,
                tgt.mir_admin_info_id,
                tgt.pmcfpmpfid_value
            )
                select
                    seq_mir_pmcfpmpf_id_pk.nextval mir_pmcfpmpf_id_id,
                    v_admin_info_pk                mir_admin_info_id,
                    src2.pmcfpmpfid_value          pmcfpmpfid_value  -- Trim below!
                from
                    (
                        select
                            trim(src.pmcfpmpfid_value) pmcfpmpfid_value
                        from
                            dual x,
                            xmltable ( '/incident/admin_info'
                                    passing p_xml
                                columns
                                    pmcfpmpfid_value varchar2(4000 char) path 'pmcfpmpfId'
                            )    src
                        union
                        select
                            trim(src.pmcfpmpfid_value) pmcfpmpfid_value
                        from
                            dual x,
                            xmltable ( '/incident/admin_info/pmcfpmpfIdLI'
                                    passing p_xml
                                columns
                                    pmcfpmpfid_value varchar2(4000 char) path '.'
                            )    src
                    ) src2
                where
                    src2.pmcfpmpfid_value is not null;

        end if;

        return v_admin_info_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_ADMIN_INFO',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_admin_info;

    function import_patient_info (
        p_xml       in xmltype,
        p_master_id in integer,
        p_revision  in integer
    ) return integer is
        v_row_count       integer;
        v_patient_info_pk integer;
    begin
        log_debug('IMPORT_PATIENT_INFO', 'BEGIN');
        begin
            select
                mir_patient_info_id
            into v_patient_info_pk
            from
                mir_patient_info
            where
                    master_id = p_master_id
                and revision = p_revision;

        exception
            when no_data_found then
                v_patient_info_pk := null;
        end;

        if v_patient_info_pk is null then
          -- Patient Info
            insert into mir_patient_info tgt (
                tgt.mir_patient_info_id,
                tgt.master_id,
                tgt.revision,
                tgt.imdrf_missing_code_health_effect,
                tgt.age_years,
                tgt.age_months,
                tgt.age_days,
                tgt.gender,
                tgt.mass_kg,
                tgt.patient_prior_medication_narrative,
                tgt.breast_capsulectomy_flag,   -- Patient HCP 1.6.1
                tgt.implant_leftright,   -- Patient HCP 1.6.2
                tgt.incision_site,   -- Patient HCP 1.6.2
                tgt.muscle_placement   -- Patient HCP 1.6.2
            )
                select
                    seq_mir_patient_info_pk.nextval                  mir_patient_info_id,
                    p_master_id                                      master_id,
                    p_revision                                       revision,
                    trim(src.imdrf_missing_code_health_effect)       imdrf_missing_code_health_effect,
                    trim(src.age_years)                              age_years,
                    trim(src.age_months)                             age_months,
                    trim(src.age_days)                               age_days,
                    trim(src.gender)                                 gender,
                    to_number_no_err(replace(
                        upper(trim(src.mass_kg)),
                        'KG',
                        ''
                    ))                                               mass_kg,
                    trim(src.patient_prior_medication_narrative)     patient_prior_medication_narrative,
                    get_flag_ynu_value(src.breast_capsulectomy_flag) breast_capsulectomy_flag,   -- Patient HCP 1.6.1
                    trim(src.implant_leftright)                      implant_leftright,   -- Patient HCP 1.6.2
                    trim(src.incision_site)                          incision_site,   -- Patient HCP 1.6.2
                    trim(src.muscle_placement)                       muscle_placement   -- Patient HCP 1.6.2
                from
                    dual x,
                    xmltable ( '/incident/incident_info/patient_info'
                            passing p_xml
                        columns
                            imdrf_missing_code_health_effect varchar2(4000 char) path 'imdrfMissingCodeHealthEffect',
                            age_years number path 'patientAgeAtEvent/numYears',
                            age_months number path 'patientAgeAtEvent/numMonths',
                            age_days number path 'patientAgeAtEvent/numDays',
                            gender varchar2(4000 char) path 'Gender',  -- upper case G
                            mass_kg varchar2(4000 char) path 'massKG',
                            patient_prior_medication_narrative clob path 'patientPriorMedication',
                            breast_capsulectomy_flag varchar2(4000 char) path 'breastCapsulectomy',   -- Patient HCP 1.6.1
                            implant_leftright varchar2(4000 char) path 'implantLR',   -- Patient HCP 1.6.2
                            incision_site varchar2(4000 char) path 'brIncisionSite',   -- Patient HCP 1.6.2
                            muscle_placement varchar2(4000 char) path 'brPlacement'   -- Patient HCP 1.6.2
                    )    src;

            v_row_count := sql%rowcount;
            if v_row_count > 0 then
                v_patient_info_pk := seq_mir_patient_info_pk.currval;
            end if;      
          
          
          -- Patient Info code choice for imdrfClinicalCodeChoiceX
          -- Repeating child records - no MASTER_ID + REVISION
            insert into mir_patient_info_code_choice tgt (
                tgt.mir_patient_info_code_choice_id,
                tgt.mir_patient_info_id,
                tgt.mir_patient_info_choice_value,
                tgt.mir_patient_info_choice_type_id,
                tgt.seq_significance
            )
                select
                    seq_mir_patient_info_code_choice_pk.nextval mir_patient_info_code_choice_id,
                    v_patient_info_pk                           mir_patient_info_id,
                    src2.mir_patient_info_choice_value          mir_patient_info_choice_value,
                    k_picc_type_clinical                        mir_patient_info_choice_type_id,
                    src2.seq_significance                       seq_significance
                from
                    (
                        select
                            trim(mir_patient_info_choice_value) mir_patient_info_choice_value,
                            1                                   seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/incident_info/patient_info'
                                    passing p_xml
                                columns
                                    mir_patient_info_choice_value varchar2(4000 char) path 'imdrfClinicalCodeChoice1'
                            )    src
                        union all
                        select
                            trim(mir_patient_info_choice_value) mir_patient_info_choice_value,
                            2                                   seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/incident_info/patient_info'
                                    passing p_xml
                                columns
                                    mir_patient_info_choice_value varchar2(4000 char) path 'imdrfClinicalCodeChoice2'
                            )    src
                        union all
                        select
                            trim(mir_patient_info_choice_value) mir_patient_info_choice_value,
                            3                                   seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/incident_info/patient_info'
                                    passing p_xml
                                columns
                                    mir_patient_info_choice_value varchar2(4000 char) path 'imdrfClinicalCodeChoice3'
                            )    src
                        union all
                        select
                            trim(mir_patient_info_choice_value) mir_patient_info_choice_value,
                            4                                   seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/incident_info/patient_info'
                                    passing p_xml
                                columns
                                    mir_patient_info_choice_value varchar2(4000 char) path 'imdrfClinicalCodeChoice4'
                            )    src
                        union all
                        select
                            trim(mir_patient_info_choice_value) mir_patient_info_choice_value,
                            5                                   seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/incident_info/patient_info'
                                    passing p_xml
                                columns
                                    mir_patient_info_choice_value varchar2(4000 char) path 'imdrfClinicalCodeChoice5'
                            )    src
                        union all
                        select
                            trim(mir_patient_info_choice_value) mir_patient_info_choice_value,
                            6                                   seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/incident_info/patient_info'
                                    passing p_xml
                                columns
                                    mir_patient_info_choice_value varchar2(4000 char) path 'imdrfClinicalCodeChoice6'
                            )    src
                    ) src2
                where
                    mir_patient_info_choice_value is not null;
          
          
          -- Patient Info code choice for imdrfHealthCodeChoiceX
          -- Repeating child records - no MASTER_ID + REVISION
            insert into mir_patient_info_code_choice tgt (
                tgt.mir_patient_info_code_choice_id,
                tgt.mir_patient_info_id,
                tgt.mir_patient_info_choice_value,
                tgt.mir_patient_info_choice_type_id,
                tgt.seq_significance
            )
                select
                    seq_mir_patient_info_code_choice_pk.nextval mir_patient_info_code_choice_id,
                    v_patient_info_pk                           mir_patient_info_id,
                    src2.mir_patient_info_choice_value          mir_patient_info_choice_value,
                    k_picc_type_health                          mir_patient_info_choice_type_id,
                    src2.seq_significance                       seq_significance
                from
                    (
                        select
                            trim(mir_patient_info_choice_value) mir_patient_info_choice_value,
                            1                                   seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/incident_info/patient_info'
                                    passing p_xml
                                columns
                                    mir_patient_info_choice_value varchar2(4000 char) path 'imdrfHealthCodeChoice1'
                            )    src
                        union all
                        select
                            trim(mir_patient_info_choice_value) mir_patient_info_choice_value,
                            2                                   seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/incident_info/patient_info'
                                    passing p_xml
                                columns
                                    mir_patient_info_choice_value varchar2(4000 char) path 'imdrfHealthCodeChoice2'
                            )    src
                        union all
                        select
                            trim(mir_patient_info_choice_value) mir_patient_info_choice_value,
                            3                                   seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/incident_info/patient_info'
                                    passing p_xml
                                columns
                                    mir_patient_info_choice_value varchar2(4000 char) path 'imdrfHealthCodeChoice3'
                            )    src
                        union all
                        select
                            trim(mir_patient_info_choice_value) mir_patient_info_choice_value,
                            4                                   seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/incident_info/patient_info'
                                    passing p_xml
                                columns
                                    mir_patient_info_choice_value varchar2(4000 char) path 'imdrfHealthCodeChoice4'
                            )    src
                        union all
                        select
                            trim(mir_patient_info_choice_value) mir_patient_info_choice_value,
                            5                                   seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/incident_info/patient_info'
                                    passing p_xml
                                columns
                                    mir_patient_info_choice_value varchar2(4000 char) path 'imdrfHealthCodeChoice5'
                            )    src
                        union all
                        select
                            trim(mir_patient_info_choice_value) mir_patient_info_choice_value,
                            6                                   seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/incident_info/patient_info'
                                    passing p_xml
                                columns
                                    mir_patient_info_choice_value varchar2(4000 char) path 'imdrfHealthCodeChoice6'
                            )    src
                    ) src2
                where
                    mir_patient_info_choice_value is not null;

        end if;

        return v_patient_info_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_PATIENT_INFO',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_patient_info;

    function import_clinical_event_info (
        p_xml       in xmltype,
        p_master_id in integer,
        p_revision  in integer
    ) return integer is
        v_row_count              integer;
        v_clinical_event_info_pk integer;
    begin
        log_debug('IMPORT_CLINICAL_EVENT_INFO', 'BEGIN');
        begin
            select
                mir_clinical_event_info_id
            into v_clinical_event_info_pk
            from
                mir_clinical_event_info
            where
                    master_id = p_master_id
                and revision = p_revision;

        exception
            when no_data_found then
                v_clinical_event_info_pk := null;
        end;

        if v_clinical_event_info_pk is null then
          -- Clinical Event Info
            insert into mir_clinical_event_info tgt (
                tgt.mir_clinical_event_info_id,
                tgt.master_id,
                tgt.revision,
                tgt.event_description_narrative,
                tgt.imdrf_code_missing,
                tgt.num_patients_involved,
                tgt.current_dev_loc,   -- 2 New enumeration values in PatientHCP 1.6.1
                tgt.current_dev_loc_other_text,
                tgt.dev_operator_at_event,
                tgt.dev_operator_at_event_other,
                tgt.dev_usage,
                tgt.dev_usage_other,
                tgt.patient_remedial_action,
                tgt.corona_confirmed_flag,   -- Patient HCP 1.6    
                tgt.devices_involved,   -- Patient HCP 1.6         
                tgt.mfr_contacted_flag,   -- Patient HCP 1.6       
                tgt.covid_test_confirmed_flag,   -- Patient HCP 1.6
                tgt.covid_test_details,   -- Patient HCP 1.6       
                tgt.injury_status,   -- Patient HCP 1.6            
                tgt.mp_supplier,   -- Patient HCP 1.6              
                tgt.summary_flag,   -- Patient HCP 1.6
                tgt.summary_count,   -- Patient HCP 1.6
                tgt.event_procedure_type       -- Patient HCP 1.6.1        
            )
                select
                    seq_mir_clinical_event_info_pk.nextval           mir_clinical_event_info_id,
                    p_master_id                                      master_id,
                    p_revision                                       revision,
                    trim(src.event_description_narrative)            event_description_narrative,
                    trim(src.imdrf_code_missing)                     imdrf_code_missing,
                    trim(src.num_patients_involved)                  num_patients_involved,
                    trim(src.current_dev_loc)                        current_dev_loc,
                    trim(src.current_dev_loc_other_text)             current_dev_loc_other_text,
                    trim(src.dev_operator_at_event)                  dev_operator_at_event,
                    trim(src.dev_operator_at_event_other)            dev_operator_at_event_other,
                    trim(src.dev_usage)                              dev_usage,
                    trim(src.dev_usage_other)                        dev_usage_other,
                    trim(src.patient_remedial_action)                patient_remedial_action,
                    get_flag_ynu_value(src.corona_confirmed_flag)    corona_confirmed_flag,   -- Patient HCP 1.6
                    trim(src.devices_involved)                       devices_involved,   -- Patient HCP 1.6     
                    get_flag_yn_value(src.mfr_contacted_flag)        mfr_contacted_flag,   -- Patient HCP 1.6     
                    get_flag_yn_value(src.covid_test_confirmed_flag) covid_test_confirmed_flag,   -- Patient HCP 1.6
                    trim(src.covid_test_details)                     covid_test_details,   -- Patient HCP 1.6       
                    trim(src.injury_status)                          injury_status,   -- Patient HCP 1.6         
                    trim(src.mp_supplier)                            mp_supplier,   -- Patient HCP 1.6          
                    get_flag_yn_value(src.summary_flag)              summary_flag,   -- Patient HCP 1.6
                    trim(src.summary_count)                          summary_count,   -- Patient HCP 1.6
                    trim(src.event_procedure_type)                   event_procedure_type   -- Patient HCP 1.6.1
                from
                    dual x,
                    xmltable ( '/incident/incident_info/clinical_event_info'
                            passing p_xml
                        columns
                            event_description_narrative clob path 'eventDescription',
                            imdrf_code_missing varchar2(4000 char) path 'imdrfCodeMissing',
                            num_patients_involved number path 'numPatientsInvolved',
                            current_dev_loc varchar2(4000 char) path 'currentDeviceLocation',
                            current_dev_loc_other_text varchar2(4000 char) path 'currentDeviceLocationOtherText',
                            dev_operator_at_event varchar2(4000 char) path 'deviceOperatorAtEvent',
                            dev_operator_at_event_other varchar2(4000 char) path 'deviceOperatorAtEventOther',
                            dev_usage varchar2(4000 char) path 'deviceUsage',
                            dev_usage_other varchar2(4000 char) path 'deviceUsageOther',
                            patient_remedial_action clob path 'patientRemedialAction',
                            corona_confirmed_flag varchar2(4000 char) path 'CoronaConfirmed',   -- Patient HCP 1.6
                            devices_involved number path 'DevicesInvolved',   -- Patient HCP 1.6
                            mfr_contacted_flag varchar2(4000 char) path 'mfrContacted',   -- Patient HCP 1.6
                            covid_test_confirmed_flag varchar2(4000 char) path 'CovidTestConfirmed',   -- Patient HCP 1.6
                            covid_test_details varchar2(4000 char) path 'CovidTestDetails',   -- Patient HCP 1.6
                            injury_status varchar2(4000 char) path 'InjuryStatus',   -- Patient HCP 1.6
                            mp_supplier varchar2(4000 char) path 'mpSupplier',   -- Patient HCP 1.6
                            summary_flag varchar2(4000 char) path 'Summary',   -- Patient HCP 1.6
                            summary_count number path 'SummaryCount',   -- Patient HCP 1.6
                            event_procedure_type varchar2(4000 char) path 'eventProcedureType'   -- Patient HCP 1.6.1
                    )    src;

            v_row_count := sql%rowcount;
            if v_row_count > 0 then
                v_clinical_event_info_pk := seq_mir_clinical_event_info_pk.currval;
            end if;      
          
          
          -- Clinical Event code choice for imdrfCodeChoiceX
          -- Repeating child records - no MASTER_ID + REVISION
            insert into mir_clinical_event_info_code_choice tgt (
                tgt.mir_clinical_event_info_code_choice_id,
                tgt.mir_clinical_event_info_id,
                tgt.imdrf_code_choice_value,
                tgt.seq_significance
            )
                select
                    seq_mir_clinical_event_info_code_choice_pk.nextval mir_clinical_event_info_code_choice_id,
                    v_clinical_event_info_pk                           mir_clinical_event_info_id,
                    src2.imdrf_code_choice_value                       imdrf_code_choice_value,
                    seq_significance                                   seq_significance
                from
                    (
                        select
                            trim(imdrf_code_choice_value) imdrf_code_choice_value,
                            1                             seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/incident_info/clinical_event_info'
                                    passing p_xml
                                columns
                                    imdrf_code_choice_value varchar2(4000 char) path 'imdrfCodeChoice1'
                            )    src
                        union all
                        select
                            trim(imdrf_code_choice_value) imdrf_code_choice_value,
                            2                             seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/incident_info/clinical_event_info'
                                    passing p_xml
                                columns
                                    imdrf_code_choice_value varchar2(4000 char) path 'imdrfCodeChoice2'
                            )    src
                        union all
                        select
                            trim(imdrf_code_choice_value) imdrf_code_choice_value,
                            3                             seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/incident_info/clinical_event_info'
                                    passing p_xml
                                columns
                                    imdrf_code_choice_value varchar2(4000 char) path 'imdrfCodeChoice3'
                            )    src
                        union all
                        select
                            trim(imdrf_code_choice_value) imdrf_code_choice_value,
                            4                             seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/incident_info/clinical_event_info'
                                    passing p_xml
                                columns
                                    imdrf_code_choice_value varchar2(4000 char) path 'imdrfCodeChoice4'
                            )    src
                        union all
                        select
                            trim(imdrf_code_choice_value) imdrf_code_choice_value,
                            5                             seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/incident_info/clinical_event_info'
                                    passing p_xml
                                columns
                                    imdrf_code_choice_value varchar2(4000 char) path 'imdrfCodeChoice5'
                            )    src
                        union all
                        select
                            trim(imdrf_code_choice_value) imdrf_code_choice_value,
                            6                             seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/incident_info/clinical_event_info'
                                    passing p_xml
                                columns
                                    imdrf_code_choice_value varchar2(4000 char) path 'imdrfCodeChoice6'
                            )    src
                    ) src2
                where
                    imdrf_code_choice_value is not null;

        end if;

        return v_clinical_event_info_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_CLINICAL_EVENT_INFO',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_clinical_event_info;

    function import_initial_reporter_info (
        p_xml       in xmltype,
        p_master_id in integer,
        p_revision  in integer
    ) return integer is
        v_row_count                integer;
        v_reporter_details_pk      integer;
        v_initial_reporter_info_pk integer;
    begin
        log_debug('IMPORT_INITIAL_REPORTER_INFO', 'BEGIN');
        begin
            select
                mir_initial_reporter_info_id
            into v_initial_reporter_info_pk
            from
                mir_initial_reporter_info
            where
                    master_id = p_master_id
                and revision = p_revision;

        exception
            when no_data_found then
                v_initial_reporter_info_pk := null;
        end;

        if v_initial_reporter_info_pk is null then
          -- First create the Reporter Details record
            insert into mir_reporter_details tgt (
                tgt.mir_reporter_details_id,
                tgt.mir_reporter_details_type_id,
                tgt.org_name,
                tgt.parent_org_name,   -- Patient HCP 1.6.1
                tgt.contact_first_name,
                tgt.contact_last_name,
                tgt.address,
                tgt.phone,
                tgt.email_address,
                tgt.country,
                tgt.street,
                tgt.street_num,
                tgt.city,
                tgt.po_box,
                tgt.postcode,
                tgt.alt_contact_first_name,   -- Patient HCP 1.6.1
                tgt.alt_contact_last_name,   -- Patient HCP 1.6.1
                tgt.alt_email,   -- Patient HCP 1.6.1
                tgt.alt_phone,   -- Patient HCP 1.6.1
                tgt.inform_mdso_flag   -- Patient HCP 1.6.1
            )
                select
                    seq_mir_reporter_details_pk.nextval     mir_reporter_details_id,
                    k_rd_type_initial_reporter              mir_reporter_details_type_id,
                    trim(src.org_name)                      org_name,
                    trim(src.parent_org_name)               parent_org_name,   -- Patient HCP 1.6.1
                    trim(src.contact_first_name)            contact_first_name,
                    trim(src.contact_last_name)             contact_last_name,
                    trim(src.address)                       address,
                    trim(src.phone)                         phone,
                    trim(src.email_address)                 email_address,
                    trim(src.country)                       country,
                    trim(src.street)                        street,
                    trim(src.street_num)                    street_num,
                    trim(src.city)                          city,
                    trim(src.po_box)                        po_box,
                    trim(src.postcode)                      postcode,
                    trim(src.alt_contact_first_name)        alt_contact_first_name,   -- Patient HCP 1.6.1
                    trim(src.alt_contact_last_name)         alt_contact_last_name,   -- Patient HCP 1.6.1
                    trim(src.alt_email)                     alt_email,   -- Patient HCP 1.6.1
                    trim(src.alt_phone)                     alt_phone,   -- Patient HCP 1.6.1
                    get_flag_yn_value(src.inform_mdso_flag) inform_mdso_flag   -- Patient HCP 1.6.1
                from
                    dual x,
                    xmltable ( '/incident/incident_info/initial_reporter_info'
                            passing p_xml
                        columns
                            org_name varchar2(4000 char) path 'healthcareFacilityName',
                            parent_org_name varchar2(4000 char) path 'healthcareFacilityParentName',   -- Patient HCP 1.6.1
                            contact_first_name varchar2(4000 char) path 'healthcareFacilityContactPersonFirstName',
                            contact_last_name varchar2(4000 char) path 'healthcareFacilityContactPersonSecondName',
                            address varchar2(4000 char) path 'healthcareFacilityAddress',
                            phone varchar2(4000 char) path 'healthcareFacilityPhone',
                            email_address varchar2(4000 char) path 'healthcareFacilityEmail',
                            country varchar2(4000 char) path 'healthcareFacilityCountry',
                            street varchar2(4000 char) path 'healthcareFacilityStreet',
                            street_num varchar2(4000 char) path 'healthcareFacilityStreetNum',
                            city varchar2(4000 char) path 'healthcareFacilityCity',
                            po_box varchar2(4000 char) path 'healthcareFacilityPOBox',
                            postcode varchar2(4000 char) path 'healthcareFacilityPostcode',
                            alt_contact_first_name varchar2(4000 char) path 'altContactPersonFirstName',   -- Patient HCP 1.6.1
                            alt_contact_last_name varchar2(4000 char) path 'altContactPersonSecondName',   -- Patient HCP 1.6.1
                            alt_email varchar2(4000 char) path 'altContactPersonEmail',   -- Patient HCP 1.6.1
                            alt_phone varchar2(4000 char) path 'altContactPersonPhone',   -- Patient HCP 1.6.1
                            inform_mdso_flag varchar2(4000 char) path 'informMDSO'    -- Patient HCP 1.6.1
                    )    src;

            v_row_count := sql%rowcount;
            if v_row_count > 0 then
                v_reporter_details_pk := seq_mir_reporter_details_pk.currval;
            end if;   
             
          
          -- Initial Reporter Info / Healthcare Facility Info record
            insert into mir_initial_reporter_info tgt (
                tgt.mir_initial_reporter_info_id,
                tgt.master_id,
                tgt.revision,
                tgt.initial_reporter_role,
                tgt.initial_reporter_role_other,
                tgt.hc_fac_report_num,
                tgt.allow_contact_flag,
                tgt.mir_reporter_details_id
            )
                select
                    seq_mir_initial_reporter_info_pk.nextval mir_initial_reporter_info_id,
                    p_master_id                              master_id,
                    p_revision                               revision,
                    trim(src.initial_reporter_role)          initial_reporter_role,
                    trim(src.initial_reporter_role_other)    initial_reporter_role_other,
                    trim(src.hc_fac_report_num)              hc_fac_report_num,
                    get_flag_yn_value(allow_contact_flag)    allow_contact_flag,
                    v_reporter_details_pk                    mir_reporter_details_id
                from
                    dual x,
                    xmltable ( '/incident/incident_info/initial_reporter_info'
                            passing p_xml
                        columns
                            hc_fac_report_num varchar2(4000 char) path 'healthcareFacilityRepNum',
                            initial_reporter_role varchar2(4000 char) path 'initialReporterRole',
                            initial_reporter_role_other varchar2(4000 char) path 'initialReporterRoleOther',
                            allow_contact_flag varchar2(4000 char) path 'allowContact'   -- Patient HCP 1.6
                    )    src;

            v_row_count := sql%rowcount;
            if v_row_count > 0 then
                v_initial_reporter_info_pk := seq_mir_initial_reporter_info_pk.currval;
            end if;
        end if;

        return v_initial_reporter_info_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_INITIAL_REPORTER_INFO',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_initial_reporter_info;

    function import_device_class_mdr (
        p_xml       in xmltype,
        p_master_id in integer,
        p_revision  in integer
    ) return integer is
        v_row_count           integer;
        v_device_class_mdr_pk integer;
    begin
        log_debug('IMPORT_DEVICE_CLASS_MDR', 'BEGIN');
      
      -- Device Class IVDR
        insert into mir_device_class_mdr tgt (
            tgt.mir_device_class_mdr_id,
            tgt.master_id,
            tgt.revision,
            tgt.implantable_flag,
            tgt.active_device_flag,
            tgt.intended_to_admin_flag,
            tgt.sterile_conditions_flag,
            tgt.measuring_function_flag,
            tgt.reusable_flag,
            tgt.software_flag,
            tgt.systems_flag,
            tgt.procedure_packs_flag,
            tgt.custom_made_flag,
            tgt.non_medical_flag
        )
            select
                seq_mir_device_class_mdr_pk.nextval            mir_device_class_mdr_id,
                p_master_id,
                p_revision,
                get_flag_yn_value(src.implantable_flag)        implantable_flag,
                get_flag_yn_value(src.active_device_flag)      active_device_flag,
                get_flag_yn_value(src.intended_to_admin_flag)  intended_to_admin_flag,
                get_flag_yn_value(src.sterile_conditions_flag) sterile_conditions_flag,
                get_flag_yn_value(src.measuring_function_flag) measuring_function_flag,
                get_flag_yn_value(src.reusable_flag)           reusable_flag,
                get_flag_yn_value(src.software_flag)           software_flag,
                get_flag_yn_value(src.systems_flag)            systems_flag,
                get_flag_yn_value(src.procedure_packs_flag)    procedure_packs_flag,
                get_flag_yn_value(src.custom_made_flag)        custom_made_flag,
                get_flag_yn_value(src.non_medical_flag)        non_medical_flag
            from
                dual x,
                xmltable ( '/incident/device_info/deviceClassMDRType'
                        passing p_xml
                    columns
                        implantable_flag varchar2(4000 char) path 'implantable',
                        active_device_flag varchar2(4000 char) path 'activedevice',
                        intended_to_admin_flag varchar2(4000 char) path 'intendedtoadminister',
                        sterile_conditions_flag varchar2(4000 char) path 'sterileconditions',
                        measuring_function_flag varchar2(4000 char) path 'measuringfunction',
                        reusable_flag varchar2(4000 char) path 'reusable',
                        software_flag varchar2(4000 char) path 'software',
                        systems_flag varchar2(4000 char) path 'systems',
                        procedure_packs_flag varchar2(4000 char) path 'procedurepacks',
                        custom_made_flag varchar2(4000 char) path 'custommade',
                        non_medical_flag varchar2(4000 char) path 'non-medical'
                )    src;

        v_row_count := sql%rowcount;
        if v_row_count > 0 then
            v_device_class_mdr_pk := seq_mir_device_class_mdr_pk.currval;
        end if;
        return v_device_class_mdr_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_DEVICE_CLASS_MDR',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_device_class_mdr;

    function import_device_class_ivdr (
        p_xml       in xmltype,
        p_master_id in integer,
        p_revision  in integer
    ) return integer is
        v_row_count            integer;
        v_device_class_ivdr_pk integer;
    begin
        log_debug('IMPORT_DEVICE_CLASS_IVDR', 'BEGIN');
      
      -- Device Class IVDR
        insert into mir_device_class_ivdr tgt (
            tgt.mir_device_class_ivdr_id,
            tgt.master_id,
            tgt.revision,
            tgt.self_testing_flag,
            tgt.near_patient_testing_flag,
            tgt.professional_testing_flag,
            tgt.companion_diagnostics_flag,
            tgt.reagent_flag,
            tgt.software_flag,
            tgt.instrument_flag,
            tgt.sterile_conditions_flag
        )
            select
                seq_mir_device_class_ivdr_pk.nextval              mir_device_class_ivdr_id,
                p_master_id,
                p_revision,
                get_flag_yn_value(src.self_testing_flag)          self_testing_flag,
                get_flag_yn_value(src.near_patient_testing_flag)  near_patient_testing_flag,
                get_flag_yn_value(src.professional_testing_flag)  professional_testing_flag,
                get_flag_yn_value(src.companion_diagnostics_flag) companion_diagnostics_flag,
                get_flag_yn_value(src.reagent_flag)               reagent_flag,
                get_flag_yn_value(src.software_flag)              software_flag,
                get_flag_yn_value(src.instrument_flag)            instrument_flag,
                get_flag_yn_value(src.sterile_conditions_flag)    sterile_conditions_flag
            from
                dual x,
                xmltable ( '/incident/device_info/deviceClassIVDRType'
                        passing p_xml
                    columns
                        self_testing_flag varchar2(4000 char) path 'selftesting',
                        near_patient_testing_flag varchar2(4000 char) path 'nearpatienttesting',
                        professional_testing_flag varchar2(4000 char) path 'professionaltesting',
                        companion_diagnostics_flag varchar2(4000 char) path 'companiondiagnostics',
                        reagent_flag varchar2(4000 char) path 'reagent',
                        software_flag varchar2(4000 char) path 'software',
                        instrument_flag varchar2(4000 char) path 'instrument',
                        sterile_conditions_flag varchar2(4000 char) path 'sterileconditions'
                )    src;

        v_row_count := sql%rowcount;
        if v_row_count > 0 then
            v_device_class_ivdr_pk := seq_mir_device_class_ivdr_pk.currval;
        end if;
        return v_device_class_ivdr_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_DEVICE_CLASS_IVDR',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_device_class_ivdr;

   -- TODO: TRIM FROM HERE

    function import_device_info (
        p_xml       in xmltype,
        p_master_id in integer,
        p_revision  in integer
    ) return integer is

        v_device_class_mdr_pk              integer;
        v_device_class_ivdr_pk             integer;
        v_distribution_all_val             varchar2(2000 char);
        v_distribution_other_countries_val varchar2(2000 char);
        v_nomenclature_ct_reported         varchar2(2000 char);
        v_row_count                        integer;
        v_device_info_pk                   integer;
    begin
        log_debug('IMPORT_DEVICE_INFO', 'BEGIN');
        begin
            select
                mir_device_info_id
            into v_device_info_pk
            from
                mir_device_info
            where
                    master_id = p_master_id
                and revision = p_revision;

        exception
            when no_data_found then
                v_device_info_pk := null;
        end;

        if v_device_info_pk is null then
          -- Get 1:1 child types
            v_device_class_mdr_pk := import_device_class_mdr(
                p_xml       => p_xml,
                p_master_id => p_master_id,
                p_revision  => p_revision
            );

            v_device_class_ivdr_pk := import_device_class_ivdr(
                p_xml       => p_xml,
                p_master_id => p_master_id,
                p_revision  => p_revision
            );
    
          -- Initial Reporter Info
            insert into mir_device_info tgt (
                tgt.mir_device_info_id,
                tgt.master_id,
                tgt.revision,
                tgt.mir_device_class_ivdr_id,
                tgt.mir_device_class_mdr_id,
                tgt.udi_di,
                tgt.udi_pi,
                tgt.udi_di_basic,
                tgt.udi_di_unit_use,
                tgt.udi_issuing_entity,
                tgt.nomenclature_system,
                tgt.nomenclature_system_other,
                tgt.nomenclature_code,
                tgt.nomenclature_ct,   -- Patient HCP 1.6.1
                tgt.trademark_name,
                tgt.dev_description,
                tgt.model_num,
                tgt.catalog_ref_num,
                tgt.serial_num,
                tgt.lot_batch_num,
                tgt.dev_software_ver,
                tgt.dev_firmware_ver,
                tgt.dev_mfr_date,
                tgt.dev_expiry_date,
                tgt.implanted_date_from,
                tgt.implanted_date_to,
                tgt.explanted_date_from,
                tgt.explanted_date_to,
                tgt.implant_facility_name,
                tgt.explant_facility_name,
                tgt.br_implant_surgeon,   -- Patient HCP 1.6.1
                tgt.br_explant_surgeon,   -- Patient HCP 1.6.1
                tgt.explant_indication,   -- Patient HCP 1.6.2
                tgt.implant_duration_years,
                tgt.implant_duration_days,
                tgt.implant_duration_months,
                tgt.dev_market_date_year,
                tgt.dev_market_date_month,
                tgt.dev_market_date_type,
                tgt.dev_class,
                tgt.dev_class_mdd,
                tgt.dev_class_ivdd,
                tgt.dev_class_mdr,
                tgt.dev_class_ivdr,
                tgt.dev_accessories,
                tgt.dev_associated,
                tgt.breast_ipi,
                tgt.covid_related_flag,   -- Patient HCP 1.6
                tgt.ce_mark,   -- Patient HCP 1.6
                tgt.ivd_device_desc,   -- Patient HCP 1.6
                tgt.product_name,   -- Patient HCP 1.6
                tgt.device_last_maintained_date,   -- Patient HCP 1.6.1
                tgt.implant_filler,   -- Patient HCP 1.6.2
                tgt.implant_profile,   -- Patient HCP 1.6.2
                tgt.implant_volume   -- Patient HCP 1.6.2
            )
                select
                    seq_mir_device_info_pk.nextval            mir_device_info_id,
                    p_master_id                               master_id,
                    p_revision                                revision,
                    v_device_class_ivdr_pk                    mir_device_class_ivdr_id,
                    v_device_class_mdr_pk                     mir_device_class_mdr_id,
                    trim(src.udi_di),
                    trim(src.udi_pi),
                    trim(src.udi_di_basic),
                    trim(src.udi_di_unit_use),
                    trim(src.udi_issuing_entity),
                    trim(src.nomenclature_system),
                    trim(src.nomenclature_system_other),
                    trim(src.nomenclature_code),
                    trim(src.nomenclature_ct),   -- Patient HCP 1.6.1
                    trim(src.brand_name),   -- TRADEMARK_NAME
                    trim(src.dev_description),
                    trim(src.model_num),
                    trim(src.catalog_ref_num),
                    trim(src.serial_num),
                    trim(src.lot_batch_num),
                    trim(src.dev_software_ver),
                    trim(src.dev_firmware_ver),
                    src.dev_mfr_date,
                    src.dev_expiry_date,
                    src.implanted_date_from,
                    src.implanted_date_to,
                    src.explanted_date_from,
                    src.explanted_date_to,
                    trim(src.implant_facility_name),
                    trim(src.explant_facility_name),
                    trim(src.br_implant_surgeon),   -- Patient HCP 1.6
                    trim(src.br_explant_surgeon),   -- Patient HCP 1.6
                    trim(src.explant_indication),   -- Patient HCP 1.6.2
                    src.implant_duration_years,
                    src.implant_duration_days,
                    src.implant_duration_months,
                    src.dev_market_date_year,
                    src.dev_market_date_month,
                    trim(src.dev_market_date_type),
                    trim(src.dev_class),
                    trim(src.dev_class_mdd),
                    trim(src.dev_class_ivdd),
                    trim(src.dev_class_mdr),
                    trim(src.dev_class_ivdr),
                    trim(src.dev_accessories),
                    trim(src.dev_associated),
                    trim(src.breast_ipi),
                    get_flag_yn_value(src.covid_related_flag) covid_related_flag,   -- Patient HCP 1.6
                    trim(src.ce_mark),   -- Patient HCP 1.6
                    trim(src.ivd_device_desc),   -- Patient HCP 1.6
                    trim(src.product_name),   -- Patient HCP 1.6
                    src.device_last_maintained_date,   -- Patient HCP 1.6.1
                    trim(src.implant_filler),   -- Patient HCP 1.6.2
                    trim(src.implant_profile),   -- Patient HCP 1.6.2
                    trim(src.implant_volume)   -- Patient HCP 1.6.2
                from
                    dual x,
                    xmltable ( '/incident/device_info'
                            passing p_xml
                        columns
                            udi_di varchar2(4000 char) path 'udiDI',
                            udi_pi varchar2(4000 char) path 'udiPI',
                            udi_di_basic varchar2(4000 char) path 'udiDIBasic',
                            udi_di_unit_use varchar2(4000 char) path 'udiDIUnitUse',
                            udi_issuing_entity varchar2(4000 char) path 'udiIssueEntity',
                            nomenclature_system varchar2(4000 char) path 'nomenclatureSystem',
                            nomenclature_system_other varchar2(4000 char) path 'nomenclatureSystemOther',
                            nomenclature_code varchar2(4000 char) path 'nomenclatureCode',
                            nomenclature_ct varchar2(4000 char) path 'nomenclatureCollectiveTerm',   -- Patient HCP 1.6.1
                            brand_name varchar2(4000 char) path 'brandName',
                            dev_description varchar2(4000 char) path 'deviceDescription',
                            model_num varchar2(4000 char) path 'modelNum',
                            catalog_ref_num varchar2(4000 char) path 'catalogNum',
                            serial_num varchar2(4000 char) path 'serialNum',
                            lot_batch_num varchar2(4000 char) path 'batchNum',
                            dev_software_ver varchar2(4000 char) path 'deviceSoftwareVer',
                            dev_firmware_ver varchar2(4000 char) path 'deviceFirmwareVer',
                            dev_mfr_date date path 'deviceMfrDate',
                            dev_expiry_date date path 'deviceExpiryDate',
                            implanted_date_from date path 'ImplantedDateFrom',
                            implanted_date_to date path 'ImplantedDateTo',
                            explanted_date_from date path 'ExplantedDateFrom',
                            explanted_date_to date path 'ExplantedDateTo',
                            implant_duration_years number path 'implantDuration/numYears',
                            implant_duration_months number path 'implantDuration/numMonths',
                            implant_duration_days number path 'implantDuration/numDays',
                            implant_facility_name varchar2(4000 char) path 'implantFacilityName',
                            explant_facility_name varchar2(4000 char) path 'explantFacilityName',
                            br_implant_surgeon varchar2(4000 char) path 'BRSurgeonImplant',   -- Patient HCP 1.6
                            br_explant_surgeon varchar2(4000 char) path 'BRSurgeonRemove',   -- Patient HCP 1.6
                            explant_indication varchar2(4000 char) path 'explantIndication',   -- Patient HCP 1.6.2
                            breast_ipi varchar2(4000 char) path 'Breast_IPI',   -- Patient HCP 1.6
                            dev_market_date_type varchar2(4000 char) path 'deviceMarketDateType',
                            dev_market_date_year number path 'deviceMarketDate/year',
                            dev_market_date_month number path 'deviceMarketDate/month',
                            dev_class varchar2(4000 char) path 'deviceClass',
                            dev_class_mdd varchar2(4000 char) path 'deviceClassMDD',
                            dev_class_ivdd varchar2(4000 char) path 'deviceClassIVDD',
                            dev_class_mdr varchar2(4000 char) path 'deviceClassMDR',
                            dev_class_ivdr varchar2(4000 char) path 'deviceClassIVDR',
                            dev_accessories varchar2(4000 char) path 'deviceAccessories',
                            dev_associated varchar2(4000 char) path 'deviceAssociated',
                            covid_related_flag varchar2(4000 char) path 'CovidRelated',   -- Patient HCP 1.6
                            ce_mark varchar2(4000 char) path 'CEMark',   -- Patient HCP 1.6
                            ivd_device_desc varchar2(4000 char) path 'IVDDeviceDesc',   -- Patient HCP 1.6
                            product_name varchar2(4000 char) path 'productName[1]',   -- Patient HCP 1.6   -- TODO:  Allow multiple
                            device_last_maintained_date date path 'deviceLastMaintained',   -- Patient HCP 1.6.1
                            implant_filler varchar2(4000 char) path 'brFiller',   -- Patient HCP 1.6.2
                            implant_profile varchar2(4000 char) path 'brImplantProfile',   -- Patient HCP 1.6.2
                            implant_volume varchar2(4000 char) path 'brVolume'   -- Patient HCP 1.6.2
                    )    src;

            v_row_count := sql%rowcount;
            if v_row_count > 0 then
                v_device_info_pk := seq_mir_device_info_pk.currval;
            end if;
    
          -- Collect the GMDN CT Codes from unofficial child custom tag: GMDN_CT_CODES
          -- Insert before nomenclatureCollectiveTerm tag, because these GMDN Codes may be accompanied by GMDN IDs
            insert into mir_device_info_gmdn_cts tgt (
                tgt.mir_device_info_gmdn_cts_id,
                tgt.mir_device_info_id,
                tgt.gmdn_ct_id,
                tgt.gmdn_ct_code,
                tgt.seq_significance
            )
                select
                    seq_mir_device_info_gmdn_cts_pk.nextval mir_device_info_gmdn_cts_id,
                    v_device_info_pk                        mir_device_info_id,
                    src2.gmdn_ct_id                         gmdn_ct_id,
                    src2.gmdn_ct_code                       gmdn_ct_code,
                    src2.seq_significance                   seq_significance
                from
                    (
                        select
                            src.gmdn_ct_id                gmdn_ct_id,
                            upper(trim(src.gmdn_ct_code)) gmdn_ct_code,
                --ROWNUM                          SEQ_SIGNIFICANCE
                            seq_significance              seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/device_info/GMDN_CT_CODES/GMDN_CT_CODE'
                                    passing p_xml
                                columns
                                    gmdn_ct_id number path 'GMDN_CT_ID',
                                    gmdn_ct_code varchar2(4000 char) path 'GMDN_CT_CODE',
                                    seq_significance for ordinality
                            )    src
                    ) src2
                where
                    src2.gmdn_ct_code is not null;  
    
          -- ============= Patient HCP 1.6.1 =============
    
          -- Get the reported nomenclatureCollectiveTerm string to parse
            begin
             -- Fetch nomenclatureCT (just received in the XML)
                select
                    di.nomenclature_ct
                into v_nomenclature_ct_reported
                from
                    mir_device_info di
                where
                    di.mir_device_info_id = v_device_info_pk;
    
             -- Clean nomenclatureCT
                if v_nomenclature_ct_reported is not null then
                    v_nomenclature_ct_reported := replace(v_nomenclature_ct_reported, ';', ',');
                    v_nomenclature_ct_reported := replace(v_nomenclature_ct_reported, '|', ',');
                    v_nomenclature_ct_reported := replace(v_nomenclature_ct_reported, ',,', ',');
                    v_nomenclature_ct_reported := halo_db_util.clean_str(p_term => v_nomenclature_ct_reported);
                end if;

            exception
                when others then
                    v_nomenclature_ct_reported := null;
            end;
    
          -- Collect the GMDN CT Codes from new official tag: nomenclatureCollectiveTerm if populated
            if v_nomenclature_ct_reported is not null then
    
             -- Split if it's a comma-separated list
                if instr(v_nomenclature_ct_reported, ',') > 0 then
    
                -- Insert all new GMDN Codes
                    insert into mir_device_info_gmdn_cts tgt (
                        tgt.mir_device_info_gmdn_cts_id,
                        tgt.mir_device_info_id,
                        tgt.gmdn_ct_code,
                        tgt.seq_significance
                    )
                        select
                            seq_mir_device_info_gmdn_cts_pk.nextval mir_device_info_gmdn_cts_id,
                            v_device_info_pk                        mir_device_info_id,
                            src2.gmdn_ct_code                       gmdn_ct_code,
                            src2.seq_significance                   seq_significance
                        from
                            (
                   -- Get all new distinct GMDN Codes for insertion
                                select
                                    upper(trim(src3.gmdn_ct_code)) gmdn_ct_code,
                                    src3.seq_significance          seq_significance
                                from
                                    (
                      -- Split comma-separated list
                                        select
                                            level                                                        as id,
                                            regexp_substr(v_nomenclature_ct_reported, '[^,]+', 1, level) as gmdn_ct_code,
                                            rownum                                                       seq_significance
                                        from
                                            dual
                                        connect by
                                            regexp_substr(v_nomenclature_ct_reported, '[^,]+', 1, level) is not null
                                    ) src3
                            ) src2
                        where
                            not exists (
                   -- Dont insert duplicated by GMDN Code
                                select
                                    1
                                from
                                    mir_device_info_gmdn_cts tgt2
                                where
                                        tgt2.mir_device_info_id = v_device_info_pk
                                    and tgt2.gmdn_ct_code = src2.gmdn_ct_code
                            );
    
             -- Not a list
                else
    
                -- Insert single CT code if it doesn't exist already
                    insert into mir_device_info_gmdn_cts tgt (
                        tgt.mir_device_info_gmdn_cts_id,
                        tgt.mir_device_info_id,
                        tgt.gmdn_ct_code,
                        tgt.seq_significance
                    )
                        select
                            seq_mir_device_info_gmdn_cts_pk.nextval mir_device_info_gmdn_cts_id,
                            v_device_info_pk                        mir_device_info_id,
                            v_nomenclature_ct_reported              gmdn_ct_code,
                            1                                       seq_significance
                        from
                            dual
                        where
                            not exists (
                                select
                                    1
                                from
                                    mir_device_info_gmdn_cts tgt2
                                where
                                        tgt2.mir_device_info_id = v_device_info_pk
                                    and tgt2.gmdn_ct_code = v_nomenclature_ct_reported
                            );

                end if;
            end if;
    
          -- HLP-3482: Sort GMDN CT Codes, putting those in the MHRA Collection at the top
            mir_coding.sort_gmdn_cts(p_mir_device_info_id => v_device_info_pk);
    
          -- Get 1:1 Distribution fields
            select
                trim(src.distribution_all_countries_flag),
                trim(src.distribution_other_countries)
            into
                v_distribution_all_val,
                v_distribution_other_countries_val
            from
                dual x,
                xmltable ( '/incident/device_info'
                        passing p_xml
                    columns
                        distribution_all_countries_flag varchar2(4000 char) path 'distribution/distribution_all',  -- 1:1, but in MIR only, not FSCA
                        distribution_other_countries varchar2(4000 char) path 'distribution/otherCountries'  -- 1:1, but in MIR only, not FSCA
                )    src;
    
          -- Distribution Countries ("distributionEEA")
          -- No MASTER_ID + REVISION
            insert into mir_dev_distrib_country tgt (
                tgt.mir_dev_distrib_country_id,
                tgt.mir_device_info_id,
                tgt.country_value,
                tgt.country_region_type_id
            )
                select
                    seq_mir_dev_distrib_country_pk.nextval mir_dev_distrib_country_id,
                    v_device_info_pk                       mir_device_info_id,
                    src2.country_value                     country_value,
                    k_crt_inside_eea                       country_region_type_id
                from
                    (
                        select
                            src.country_value
                        from
                            dual x,
                            xmltable ( '/incident/device_info/distribution/distributionEEA'
                                    passing p_xml
                                columns
                                    country_value varchar2(4000 char) path '.'
                            )    src
                    ) src2
                where
                    src2.country_value is not null;  
    
    
          -- Distribution All for MIR
            insert into mir_device_info_distrib tgt (
                tgt.mir_device_info_distrib_id,
                tgt.mir_device_info_id,
                tgt.distrib_outside_eu,
                tgt.distrib_all_countries_flag
            )
                select
                    seq_mir_device_info_distrib_pk.nextval mir_device_info_distrib_id,
                    v_device_info_pk                       mir_device_info_id,
                    v_distribution_all_val                 distrib_outside_eu,
                    1                                      distrib_all_countries_flag
                from
                    dual;
    
    
          -- Distribution Countries ("otherCountriesLI") - Should be short country codes only
          -- No MASTER_ID + REVISION
            insert into mir_dev_distrib_country tgt (
                tgt.mir_dev_distrib_country_id,
                tgt.mir_device_info_id,
                tgt.country_value,
                tgt.country_region_type_id
            )
                select
             --SEQ_MIR_DISTRIBUTION_COUNTRY_PK.nextVal  MIR_DEV_DISTRIB_COUNTRY_ID,
                    seq_mir_dev_distrib_country_pk.nextval mir_dev_distrib_country_id,
                    v_device_info_pk                       mir_device_info_id,
                    src2.country_value                     country_value,
                    k_crt_outside_eea                      country_region_type_id
                from
                    (
                        select
                            src.country_value
                        from
                            dual x,
                            xmltable ( '/incident/device_info/distribution/otherCountriesLI'
                                    passing p_xml
                                columns
                                    country_value varchar2(4000 char) path '.'
                            )    src
             -- Combine with the 1:1 field from above
                        union
                        select
                            v_distribution_other_countries_val
                        from
                            dual
                    ) src2
                where
                    src2.country_value is not null;  
        
    
          -- Certificate Numbers ("nbCertNum")
          -- No MASTER_ID + REVISION
            insert into mir_dev_nb_cert_num tgt (
                tgt.mir_dev_nb_cert_num_id,
                tgt.mir_device_info_id,
                tgt.nb_cert_num_value
            )
                select
                    seq_mir_dev_nb_cert_num_pk.nextval mir_dev_nb_cert_num_id,
                    v_device_info_pk                   mir_device_info_id,
                    src2.nb_cert_num_value             nb_cert_num_value
                from
                    (
                        select
                            src.nb_cert_num_value
                        from
                            dual x,
                            xmltable ( '/incident/device_info'
                                    passing p_xml
                                columns
                                    nb_cert_num_value varchar2(4000 char) path 'nbCertNum'
                            )    src
             -- Combine with nbCertNumLI
                        union
                        select
                            src.nb_cert_num_value
                        from
                            dual x,
                            xmltable ( '/incident/device_info/nbCertNumLI'
                                    passing p_xml
                                columns
                                    nb_cert_num_value varchar2(4000 char) path '.'
                            )    src
             -- Combine with nbCertNum2
                        union
                        select
                            src.nb_cert_num_value
                        from
                            dual x,
                            xmltable ( '/incident/device_info'
                                    passing p_xml
                                columns
                                    nb_cert_num_value varchar2(4000 char) path 'nbCertNum2'
                            )    src
             -- Combine with nbCertNum2LI
                        union
                        select
                            src.nb_cert_num_value
                        from
                            dual x,
                            xmltable ( '/incident/device_info/nbCertNum2LI'
                                    passing p_xml
                                columns
                                    nb_cert_num_value varchar2(4000 char) path '.'
                            )    src
                    ) src2
                where
                    src2.nb_cert_num_value is not null;  
    
    
          -- ID Numbers ("nbIdNum")
          -- No MASTER_ID + REVISION
            insert into mir_dev_nb_id_num tgt (
                tgt.mir_dev_nb_id_num_id,
                tgt.mir_device_info_id,
                tgt.nb_id_num_value
            )
                select
                    seq_mir_dev_nb_id_num_pk.nextval mir_dev_nb_id_num_id,
                    v_device_info_pk                 mir_device_info_id,
                    src2.nb_id_num_value             nb_id_num_value
                from
                    (
                        select
                            src.nb_id_num_value
                        from
                            dual x,
                            xmltable ( '/incident/device_info'
                                    passing p_xml
                                columns
                                    nb_id_num_value varchar2(4000 char) path 'nbIdNum'
                            )    src
             -- Combine with nbIdNum2
                        union
                        select
                            src.nb_id_num_value
                        from
                            dual x,
                            xmltable ( '/incident/device_info'
                                    passing p_xml
                                columns
                                    nb_id_num_value varchar2(4000 char) path 'nbIdNum2'
                            )    src
                    ) src2
                where
                    src2.nb_id_num_value is not null;
          
          -- "UKABIdNum"
            insert into mir_dev_ukab_id_num tgt (
                tgt.mir_dev_ukab_id_num_id,
                tgt.mir_device_info_id,
                tgt.ukab_id_num_value
            )
                select
                    seq_mir_dev_ukab_id_num_pk.nextval mir_dev_ukab_id_num_id,
                    v_device_info_pk                   mir_device_info_id,
                    src.ukab_id_num_value              ukab_id_num_value
                from
                    dual x,
                    xmltable ( '/incident/device_info'
                            passing p_xml
                        columns
                            ukab_id_num_value varchar2(4000 char) path 'UKABIdNum'
                    )    src
                where
                    src.ukab_id_num_value is not null;
		  		  

 		   -- "UKABCertNum"		  
            insert into mir_dev_ukab_cert_num tgt (
                tgt.mir_dev_ukab_cert_num_id,
                tgt.mir_device_info_id,
                tgt.ukab_cert_num_value
            )
                select
                    seq_mir_dev_ukab_cert_num_pk.nextval mir_dev_ukab_cert_num_id,
                    v_device_info_pk                     mir_device_info_id,
                    src2.ukab_cert_num_value             ukab_cert_num_value
                from
                    (
                        select
                            src.ukab_cert_num_value
                        from
                            dual x,
                            xmltable ( '/incident/device_info'
                                    passing p_xml
                                columns
                                    ukab_cert_num_value varchar2(4000 char) path 'UKABCertNum'
                            )    src
             -- combine with UKABCertNumLI
                        union
                        select
                            src.ukab_cert_num_value
                        from
                            dual x,
                            xmltable ( '/incident/device_info/UKABCertNumLI'
                                    passing p_xml
                                columns
                                    ukab_cert_num_value varchar2(4000 char) path '.'
                            )    src
                    ) src2
                where
                    src2.ukab_cert_num_value is not null;

        end if;

        return v_device_info_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_DEVICE_INFO',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_device_info;

    function import_mfr_invest_similar_incidents_time_period (
        p_xml              in xmltype,
        p_time_period_type in integer,
        p_master_id        in integer,
        p_revision         in integer
    ) return integer is
        v_time_period_section_tag varchar2(250 char);
        v_xpath                   varchar2(250 char);
        v_row_count               integer;
        v_similar_incidents_pk    integer;
    begin
        log_debug('IMPORT_MFR_INVEST_SIMILAR_INCIDENTS_TIME_PERIOD', 'BEGIN');

      -- Build the section tag, which must be one of: 'timePeriodN', 'timePeriodN-1', 'timePeriodN-2', 'timePeriodN-3'
        v_time_period_section_tag :=
            case p_time_period_type
                when k_sid_type_time_period_0 then
                    'timePeriodN'
                when k_sid_type_time_period_1 then
                    'timePeriodN-1'
                when k_sid_type_time_period_2 then
                    'timePeriodN-2'
                when k_sid_type_time_period_3 then
                    'timePeriodN-3'
                else
                    'reporterOther'
            end;

      -- Build xpath as one variable, because we can't hardcode the concatenation inside the XMLTABLE expression!
        v_xpath := '/incident/mfr_invest/similarIncidents/' || v_time_period_section_tag;

      -- Manufacturer Investigation Similar Incidents
        insert into mir_similar_incidents_period tgt (
            tgt.mir_similar_incidents_period_id,
            tgt.master_id,
            tgt.revision,
            tgt.start_date,
            tgt.end_date,
            tgt.country_sim_inc,
            tgt.eea_ch_tr_sim_inc,
            tgt.world_sim_inc,
            tgt.country_sim_dev,
            tgt.eea_ch_tr_sim_dev,
            tgt.world_sim_dev,
            tgt.mir_similar_incidents_period_type_id
        )
            select
                seq_mir_similar_incidents_period_pk.nextval mir_similar_incidents_period_id,
                p_master_id                                 master_id,
                p_revision                                  revision,
                src.start_date                              start_date,
                src.end_date                                end_date,
                src.country_sim_inc                         country_sim_inc,
                src.eea_ch_tr_sim_inc                       eea_ch_tr_sim_inc,
                src.world_sim_inc                           world_sim_inc,
                src.country_sim_dev                         country_sim_dev,
                src.eea_ch_tr_sim_dev                       eea_ch_tr_sim_dev,
                src.world_sim_dev                           world_sim_dev,
                p_time_period_type                          mir_similar_incidents_period_type_id
            from
                dual x,
                xmltable ( v_xpath
                        passing p_xml
                    columns
                        start_date date path 'startDate',
                        end_date date path 'endDate',
                        country_sim_inc number path 'countrySimInc',
                        eea_ch_tr_sim_inc number path 'eeaChTrSimInc',
                        world_sim_inc number path 'worldSimInc',
                        country_sim_dev number path 'countrySimDev',
                        eea_ch_tr_sim_dev number path 'eeaChTrSimDev',
                        world_sim_dev number path 'worldSimDev'
                )    src;

        v_row_count := sql%rowcount;
        if v_row_count > 0 then
            v_similar_incidents_pk := seq_mir_similar_incidents_period_pk.currval;
        end if;
        return v_similar_incidents_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_MFR_INVEST_SIMILAR_INCIDENTS_TIME_PERIOD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_mfr_invest_similar_incidents_time_period;

    function import_mfr_invest_similar_incidents (
        p_xml       in xmltype,
        p_master_id in integer,
        p_revision  in integer
    ) return integer is
        v_time_period_n0_pk    integer;
        v_time_period_n1_pk    integer;
        v_time_period_n2_pk    integer;
        v_time_period_n3_pk    integer;
        v_row_count            integer;
        v_similar_incidents_pk integer;
    begin
        log_debug('IMPORT_MFR_INVEST_SIMILAR_INCIDENTS', 'BEGIN');
      
      -- Get the Similar Incidents Devices Time periods
        v_time_period_n0_pk := import_mfr_invest_similar_incidents_time_period(
            p_xml              => p_xml,
            p_time_period_type => k_sid_type_time_period_0,
            p_master_id        => p_master_id,
            p_revision         => p_revision
        );

        v_time_period_n1_pk := import_mfr_invest_similar_incidents_time_period(
            p_xml              => p_xml,
            p_time_period_type => k_sid_type_time_period_1,
            p_master_id        => p_master_id,
            p_revision         => p_revision
        );

        v_time_period_n2_pk := import_mfr_invest_similar_incidents_time_period(
            p_xml              => p_xml,
            p_time_period_type => k_sid_type_time_period_2,
            p_master_id        => p_master_id,
            p_revision         => p_revision
        );

        v_time_period_n3_pk := import_mfr_invest_similar_incidents_time_period(
            p_xml              => p_xml,
            p_time_period_type => k_sid_type_time_period_3,
            p_master_id        => p_master_id,
            p_revision         => p_revision
        );

      -- Manufacturer Investigation Similar Incidents
        insert into mir_similar_incidents tgt (
            tgt.mir_similar_incidents_id,
            tgt.master_id,
            tgt.revision,
            tgt.mir_time_period_sid_id,
            tgt.mir_time_period_n1_sid_id,
            tgt.mir_time_period_n2_sid_id,
            tgt.mir_time_period_n3_sid_id,
            tgt.similar_inc_imdrf_codes_annex_a_flag,
            tgt.similar_inc_imdrf_codes_annex_c_flag,
            tgt.similar_inc_other_repg_codes_flag,
            tgt.similar_inc_other_repg_codes_text,
            tgt.similar_inc_md_codes_choice1_code,
            tgt.similar_inc_md_codes_choice1_term,
            tgt.similar_inc_root_cause_codes_choice1_code,
            tgt.similar_inc_root_cause_codes_choice1_term,
            tgt.similar_inc_other_in_house_codes,
            tgt.similar_inc_other_in_house_codes_text,
            tgt.similar_variant,
            tgt.similar_variant_details,
            tgt.number_based_on,
            tgt.number_based_on_other_narrative,
            tgt.how_were_determined
        )
            select
                seq_mir_similar_incidents_pk.nextval mir_similar_incidents_id,
                p_master_id                          master_id,
                p_revision                           revision,
                v_time_period_n0_pk                  mir_time_period_sid_id,
                v_time_period_n1_pk                  mir_time_period_n1_sid_id,
                v_time_period_n2_pk                  mir_time_period_n2_sid_id,
                v_time_period_n3_pk                  mir_time_period_n3_sid_id,
                get_flag_yn_value(src.similar_inc_imdrf_codes_annex_a_flag),
                get_flag_yn_value(src.similar_inc_imdrf_codes_annex_c_flag),
                get_flag_yn_value(src.similar_inc_other_repg_codes_flag),
                src.similar_inc_other_repg_codes_text,
                src.similar_inc_md_codes_choice1_code,
                src.similar_inc_md_codes_choice1_term,
                src.similar_inc_root_cause_codes_choice1_code,
                src.similar_inc_root_cause_codes_choice1_term,
                get_flag_yn_value(src.similar_inc_other_in_house_codes),
                src.similar_inc_other_in_house_codes_text,
                src.similar_variant,
                src.similar_variant_details,
                src.number_based_on,
                src.number_based_on_other_narrative,
                src.how_were_determined
            from
                dual x,
                xmltable ( '/incident/mfr_invest/similarIncidents'
                        passing p_xml
                    columns
                        similar_inc_imdrf_codes_annex_a_flag varchar2(4000 char) path 'similarIncImdrfCodesAnnexA',
                        similar_inc_imdrf_codes_annex_c_flag varchar2(4000 char) path 'similarIncImdrfCodesAnnexC',
                        similar_inc_other_repg_codes_flag varchar2(4000 char) path 'similarIncOtherReportingCodes',
                        similar_inc_other_repg_codes_text varchar2(4000 char) path 'similarIncOtherReportingCodesText',
                        similar_inc_md_codes_choice1_code varchar2(4000 char) path 'similarIncMdCodesChoice1Code',
                        similar_inc_md_codes_choice1_term varchar2(4000 char) path 'similarIncMdCodesChoice1Term',
                        similar_inc_root_cause_codes_choice1_code varchar2(4000 char) path 'similarIncRootCouseCodesChoice1Code',
                        similar_inc_root_cause_codes_choice1_term varchar2(4000 char) path 'similarIncRootCouseCodesChoice1Term',
                        similar_inc_other_in_house_codes varchar2(4000 char) path 'similarIncOtherInHouseCodes',
                        similar_inc_other_in_house_codes_text varchar2(4000 char) path 'similarIncOtherInHouseCodesText',
                        similar_variant varchar2(4000 char) path 'similarVariant',
                        similar_variant_details varchar2(4000 char) path 'similarVariantDetails',
                        number_based_on varchar2(4000 char) path 'numberBasedOn',
                        number_based_on_other_narrative clob path 'numberBasedOnOther',
                        how_were_determined varchar2(4000 char) path 'howWereDetermined'
                )    src;

        v_row_count := sql%rowcount;
        if v_row_count > 0 then
            v_similar_incidents_pk := seq_mir_similar_incidents_pk.currval;
        end if;
        return v_similar_incidents_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_MFR_INVEST_SIMILAR_INCIDENTS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_mfr_invest_similar_incidents;

    function import_mfr_invest (
        p_xml       in xmltype,
        p_master_id in integer,
        p_revision  in integer
    ) return integer is
        v_similar_incidents_pk integer;
        v_row_count            integer;
        v_mfr_investigation_pk integer;
        l_clob_lenght          number;
    begin
        log_debug('IMPORT_MFR_INVEST', 'BEGIN');
        begin
            select
                mir_mfr_investigation_id
            into v_mfr_investigation_pk
            from
                mir_mfr_investigation
            where
                    master_id = p_master_id
                and revision = p_revision;

        exception
            when no_data_found then
                v_mfr_investigation_pk := null;
        end;

        if v_mfr_investigation_pk is null then
          -- Get similar incidents sub section
            v_similar_incidents_pk := import_mfr_invest_similar_incidents(p_xml, p_master_id, p_revision);
          
          -- Device Class IVDR
            insert into mir_mfr_investigation tgt (
                tgt.mir_mfr_investigation_id,
                tgt.master_id,
                tgt.revision,
                tgt.mir_similar_incidents_id,
                tgt.mfr_prelim_analysis,
                tgt.mfr_initial_correc_action_narrative,
                tgt.further_investigation_narrative,
                tgt.root_causes,
                tgt.mfr_why_not_reportable,
                tgt.root_cause_confirmed,
                tgt.risk_ass_reviewed,
                tgt.rationale_no_review,
                tgt.risk_ass_adequate,
                tgt.risk_ass_results,
                tgt.imdrf_missing_code_cause_inv_narrative,
                tgt.imdrf_missing_comp_codes_narrative,
                tgt.corrective_action_narrative,
                tgt.corrective_action_schedule_narrative,
                tgt.mfr_final_comments_narrative
            )
                select
                    seq_mir_mfr_investigation_pk.nextval mir_mfr_investigation_id,
                    p_master_id                          master_id,
                    p_revision                           revision,
                    v_similar_incidents_pk               mir_similar_incidents_id,
                    src.mfr_prelim_analysis,
                    src.mfr_initial_correc_action_narrative,
                    src.further_investigation_narrative,
                    src.root_causes,
                    src.mfr_why_not_reportable,
                    src.root_cause_confirmed,
                    src.risk_ass_reviewed,
                    src.rationale_no_review,
                    src.risk_ass_adequate,
                    src.risk_ass_results,
                    src.imdrf_missing_code_cause_inv_narrative,
                    src.imdrf_missing_comp_codes_narrative,
                    src.corrective_action_narrative,
                    src.corrective_action_schedule_narrative,
                    src.mfr_final_comments_narrative
                from
                    dual x,
                    xmltable ( '/incident/mfr_invest'
                            passing p_xml
                        columns
                            mfr_prelim_analysis clob path 'manufacturersPrelimAnalysis',
                            mfr_initial_correc_action_narrative clob path 'manufacturersInitialCorrecAction',
                            further_investigation_narrative clob path 'furtherInvestigations',
                            root_causes clob path 'rootCauses',
                            mfr_why_not_reportable clob path 'manufacturersWhyNotReportable',
                            root_cause_confirmed varchar2(4000 char) path 'rootCauseConfirmed',
                            risk_ass_reviewed varchar2(4000 char) path 'riskAssReviewed',
                            rationale_no_review varchar2(4000 char) path 'rationaleNoReview',
                            risk_ass_adequate varchar2(4000 char) path 'riskAssAdequate',
                            risk_ass_results varchar2(4000 char) path 'riskAssResults',
                            imdrf_missing_code_cause_inv_narrative clob path 'imdrfMissingCodeCauseInvestigation',
                            imdrf_missing_comp_codes_narrative clob path 'imdrfMissingComponentCodes',
                            corrective_action_narrative clob path 'correctiveAction',
                            corrective_action_schedule_narrative clob path 'correctiveActionSchedule',
                            mfr_final_comments_narrative clob path 'manufacturersFinalComments'
                    )    src;

            v_row_count := sql%rowcount;
            if v_row_count > 0 then
                v_mfr_investigation_pk := seq_mir_mfr_investigation_pk.currval;
            end if;      
    
    
          -- Type Investigation code choice for imdrfTypeInvestigationCodeChoice1-8
          -- Repeating child records
            insert into mir_mfr_inv_code_choice tgt (
                tgt.mir_mfr_inv_code_choice_id,
                tgt.mir_mfr_investigation_id,
                tgt.mir_mfr_inv_code_choice_value,
                tgt.mir_mfr_inv_code_choice_type_id,
                tgt.seq_significance
            )
                select
                    seq_mir_mfr_inv_code_choice_pk.nextval mir_mfr_inv_code_choice_id,
                    v_mfr_investigation_pk                 mir_mfr_investigation_id,
                    src2.mir_mfr_inv_code_choice_value     mir_mfr_inv_code_choice_value,
                    k_micc_type_investigation              mir_mfr_inv_code_choice_type_id,
                    src2.seq_significance                  seq_significance
                from
                    (
                        select
                            mir_mfr_inv_code_choice_value,
                            1 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfTypeInvestigationCodeChoice1'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            2 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfTypeInvestigationCodeChoice2'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            3 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfTypeInvestigationCodeChoice3'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            4 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfTypeInvestigationCodeChoice4'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            5 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfTypeInvestigationCodeChoice5'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            6 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfTypeInvestigationCodeChoice6'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            7 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfTypeInvestigationCodeChoice7'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            8 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfTypeInvestigationCodeChoice8'
                            )    src
                    ) src2
                where
                    mir_mfr_inv_code_choice_value is not null;
    
    
          -- Type Investigation code choice for imdrfInvestigationFindingsCodeChoice1-6
          -- Repeating child records
            insert into mir_mfr_inv_code_choice tgt (
                tgt.mir_mfr_inv_code_choice_id,
                tgt.mir_mfr_investigation_id,
                tgt.mir_mfr_inv_code_choice_value,
                tgt.mir_mfr_inv_code_choice_type_id,
                tgt.seq_significance
            )
                select
                    seq_mir_mfr_inv_code_choice_pk.nextval mir_mfr_inv_code_choice_id,
                    v_mfr_investigation_pk                 mir_mfr_investigation_id,
                    src2.mir_mfr_inv_code_choice_value     mir_mfr_inv_code_choice_value,
                    k_micc_type_inv_findings               mir_mfr_inv_code_choice_type_id,
                    src2.seq_significance                  seq_significance
                from
                    (
                        select
                            mir_mfr_inv_code_choice_value,
                            1 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfInvestigationFindingsCodeChoice1'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            2 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfInvestigationFindingsCodeChoice2'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            3 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfInvestigationFindingsCodeChoice3'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            4 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfInvestigationFindingsCodeChoice4'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            5 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfInvestigationFindingsCodeChoice5'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            6 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfInvestigationFindingsCodeChoice6'
                            )    src
                    ) src2
                where
                    mir_mfr_inv_code_choice_value is not null;
    
    
          -- Type Investigation code choice for imdrfInvestigationConclusionCodeChoice1-6
          -- Repeating child records
            insert into mir_mfr_inv_code_choice tgt (
                tgt.mir_mfr_inv_code_choice_id,
                tgt.mir_mfr_investigation_id,
                tgt.mir_mfr_inv_code_choice_value,
                tgt.mir_mfr_inv_code_choice_type_id,
                tgt.seq_significance
            )
                select
                    seq_mir_mfr_inv_code_choice_pk.nextval mir_mfr_inv_code_choice_id,
                    v_mfr_investigation_pk                 mir_mfr_investigation_id,
                    src2.mir_mfr_inv_code_choice_value     mir_mfr_inv_code_choice_value,
                    k_micc_type_inv_conclusion             mir_mfr_inv_code_choice_type_id,
                    src2.seq_significance                  seq_significance
                from
                    (
                        select
                            mir_mfr_inv_code_choice_value,
                            1 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfInvestigationConclusionCodeChoice1'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            2 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfInvestigationConclusionCodeChoice2'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            3 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfInvestigationConclusionCodeChoice3'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            4 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfInvestigationConclusionCodeChoice4'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            5 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfInvestigationConclusionCodeChoice5'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            6 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfInvestigationConclusionCodeChoice6'
                            )    src
                    ) src2
                where
                    mir_mfr_inv_code_choice_value is not null;
    
    
          -- Type Investigation code choice for imdrfComponentCodeChoice1-6
          -- Repeating child records
            insert into mir_mfr_inv_code_choice tgt (
                tgt.mir_mfr_inv_code_choice_id,
                tgt.mir_mfr_investigation_id,
                tgt.mir_mfr_inv_code_choice_value,
                tgt.mir_mfr_inv_code_choice_type_id,
                tgt.seq_significance
            )
                select
                    seq_mir_mfr_inv_code_choice_pk.nextval mir_mfr_inv_code_choice_id,
                    v_mfr_investigation_pk                 mir_mfr_investigation_id,
                    src2.mir_mfr_inv_code_choice_value     mir_mfr_inv_code_choice_value,
                    k_micc_type_component                  mir_mfr_inv_code_choice_type_id,
                    src2.seq_significance
                from
                    (
                        select
                            mir_mfr_inv_code_choice_value,
                            1 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfComponentCodeChoice1'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            2 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfComponentCodeChoice2'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            3 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfComponentCodeChoice3'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            4 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfComponentCodeChoice4'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            5 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfComponentCodeChoice5'
                            )    src
                        union all
                        select
                            mir_mfr_inv_code_choice_value,
                            6 seq_significance
                        from
                            dual x,
                            xmltable ( '/incident/mfr_invest'
                                    passing p_xml
                                columns
                                    mir_mfr_inv_code_choice_value varchar2(4000 char) path 'imdrfComponentCodeChoice6'
                            )    src
                    ) src2
                where
                    mir_mfr_inv_code_choice_value is not null;

        end if;

        return v_mfr_investigation_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_MFR_INVEST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_mfr_invest;

    function import_custom_tags (
        p_xml       in xmltype,
        p_master_id in integer,
        p_revision  in integer
    ) return integer is

        l_query_mirsae     varchar2(4000 char) := 'SELECT ';
        l_query_saebatch   varchar2(4000 char) := 'SELECT ';
        type mir_sae_custom is record (
                status                                        varchar2(10 char),
                countrycode                                   varchar2(60 char),
                subjectidcode                                 varchar2(100 char),   -- HLP-5705
                saeidcode                                     varchar2(100 char),
                saeordd                                       varchar2(50 char),
                ageofpatientondateofeventonset                number,
                relationshiptoproceduresponsorassessment      varchar2(4000 char),   -- HLP-4347
                relationshiptoprocedureinvestigatorassessment varchar2(4000 char),   -- HLP-4347
                relationshiptodevicesponsorassessment         varchar2(4000 char),   -- HLP-4347
                relationshiptodeviceinvestigatorassessment    varchar2(4000 char),   -- HLP-4347
                unanticipatedseriousadversedeviceeffect       varchar2(50 char),
                investigationaarm                             varchar2(50 char),
                eventstatus                                   varchar2(50 char),
                dateofeventresolution                         varchar2(20 char),
                eventclassification                           varchar2(100 char)   -- HLP-5551
        );
        type sae_batch_custom is record (
                eudamedid                     varchar2(50 char),
                clinicalinvestigationtype     number,
                clinicaltitle                 varchar2(4000 char),
                cipnumber                     varchar2(50 char),
                reportingperiod               varchar2(20 char),
                reportingperiodannual         varchar2(50 char),
                irasid                        varchar2(255 char),
                mhraclinicalno                varchar2(50 char),
                msncaref                      varchar2(4000 char),
                refmemberstate                varchar2(255 char),
                numpatientsenrolledtotal      number,
                numpatientsenrolledpercountry varchar2(4000 char),
                numdevicesusedtotal           number,
                numdevicesusedpercountry      varchar2(4000 char),
                dateofreport                  varchar2(20 char),
                devicetype                    varchar2(255 char),
                devicemodel                   varchar2(300 char)
        );
        l_mir_sae_custom   mir_sae_custom;
        l_sae_batch_custom sae_batch_custom;
        v_saem_count       integer := 0;
        v_saeb_count       integer := 0;
        v_result           integer := 0;
        v_custom_key       varchar2(4000 char);
        v_custom_value     varchar2(4000 char);
    begin
        l_query_mirsae := 'SELECT ';
        l_query_saebatch := 'SELECT ';
        for c_custom in (
            select
                substr(
                    trim(field_name),
                    1,
                    255
                )                     field_name,
                substr(
                    trim(field_value),
                    1,
                    4000
                )                     field_value,   -- HLP-3081: Increase GMM DATAELEMENT_VALUE to 4,000 CHAR
                trim(field_attribute) field_attribute
            from
                xmltable ( '/incident/custom/*'
                        passing p_xml
                    columns
                        field_name varchar2(4000) path 'name(.)',
                        field_value varchar2(4000) path '.',
                        field_attribute varchar2(4000) path '@system[1]'
                )
        ) loop
         -- Put the name/value pairs into variables to avoid type errors
            v_custom_key := trim(c_custom.field_name);
            v_custom_value := trim(c_custom.field_value);
            log_debug('IMPORT_CUSTOM_TAGS',
                      'For masterid '
                      || p_master_id
                      || ' Custom tags detected, Name='
                      || v_custom_key
                      || ', Value='
                      || substr(v_custom_value, 0, 100));

            if c_custom.field_attribute = 'SAEM' then

            -- MIR_SAE fields
                l_query_mirsae := l_query_mirsae
                                  || ' '''
                                  || c_custom.field_value
                                  || ''' '
                                  || c_custom.field_name
                                  || ',';

                v_saem_count := v_saem_count + 1;
            elsif c_custom.field_attribute = 'SAEB' then

            -- SAE_BATCH fields
                l_query_saebatch := l_query_saebatch
                                    || ' '''
                                    || c_custom.field_value
                                    || ''' '
                                    || c_custom.field_name
                                    || ',';

                v_saeb_count := v_saeb_count + 1;
            else
                begin
                    insert into gom_master_metadata (
                        id,
                        score_type,
                        master_id,
                        master_revision,
                        dataelement_name,
                        dataelement_value,
                        create_time
                    ) values ( gom_master_metadata_seq.nextval,
                               4,
                               p_master_id,
                               p_revision,
                               c_custom.field_name,
                               c_custom.field_value,
                               current_timestamp );

                exception
                    when others then
                        log_error('IMPORT_CUSTOM_TAGS',
                                  'For masterid '
                                  || p_master_id
                                  || ' GOM_MASTER_METADATA Insert failed. '
                                  || sqlerrm
                                  || chr(13)
                                  || chr(10)
                                  || dbms_utility.format_error_backtrace());

                        raise;
                end;
            end if;

        end loop;   

      -- Only get MIR_SAE CUSTOM object if there are some key/value pairs for it
        if v_saem_count > 0 then
            log_debug('IMPORT_CUSTOM_TAGS', 'For masterid '
                                            || p_master_id
                                            || ' MIR_SAE Custom tags detected, running query: '
                                            || l_query_mirsae);
            begin
                execute immediate rtrim(l_query_mirsae, ',')
                                  || ' FROM DUAL'
                into l_mir_sae_custom;
            exception
                when others then
                    log_error('IMPORT_CUSTOM_TAGS',
                              'For masterid '
                              || p_master_id
                              || ' MIR_SAE Execute Immediate failed. '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());

                    raise;
            end;

            begin
                insert into mir_sae (
                --MIR_SAE_ID,
                    master_id,
                    revision,
                    status,
                    subject_id,
                    country_code,
                    sae_id_code,
                    sae_dd,
                    patient_onset_age,
                    procedure_sponsor_assessment,
                    procedure_inv_assessment,
                    device_sponsor_assessment,
                    device_inv_assessment,
                    unanticipated_sade,
                    investigation_arm,
                    event_status,
                    event_resolution_date,
                    event_classification
                ) values (
                --1,                                                                      -- MIR_SAE_ID,   (NUMBER)
                 p_master_id,                                                            -- MASTER_ID,   (NUMBER)
                           p_revision,                                                             -- REVISION,   (NUMBER)
                           l_mir_sae_custom.status,                                                -- STATUS,
                           l_mir_sae_custom.subjectidcode,                                         -- SUBJECT_ID,   (NUMBER)
                           l_mir_sae_custom.countrycode,                                           -- COUNTRY_CODE,
                           l_mir_sae_custom.saeidcode,                                             -- SAE_ID_CODE,
                           l_mir_sae_custom.saeordd,                                               -- SAE_DD,
                           l_mir_sae_custom.ageofpatientondateofeventonset,                        -- PATIENT_ONSET_AGE,   (NUMBER)
                           l_mir_sae_custom.relationshiptoproceduresponsorassessment,              -- PROCEDURE_SPONSOR_ASSESSMENT,
                           l_mir_sae_custom.relationshiptoprocedureinvestigatorassessment,         -- PROCEDURE_INV_ASSESSMENT,
                           l_mir_sae_custom.relationshiptodevicesponsorassessment,                 -- DEVICE_SPONSOR_ASSESSMENT,
                           l_mir_sae_custom.relationshiptodeviceinvestigatorassessment,            -- DEVICE_INV_ASSESSMENT,
                           l_mir_sae_custom.unanticipatedseriousadversedeviceeffect,               -- UNANTICIPATED_SADE,
                           l_mir_sae_custom.investigationaarm,                                     -- INVESTIGATION_ARM,
                           l_mir_sae_custom.eventstatus,                                           -- EVENT_STATUS,
                           to_date(l_mir_sae_custom.dateofeventresolution, 'yyyy-mm-dd'),              -- EVENT_RESOLUTION_DATE
                           l_mir_sae_custom.eventclassification );
            --COMMIT;
            exception
                when others then
                    log_error('IMPORT_CUSTOM_TAGS',
                              'For Master_id '
                              || p_master_id
                              || ' MIR_SAE Insert failed. '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());

                    raise;
            end;

        end if;                

      -- Only get SAE_BATCH CUSTOM object if there are some key/value pairs for it
        if v_saeb_count > 0 then
            log_debug('IMPORT_CUSTOM_TAGS', 'For Master_id '
                                            || p_master_id
                                            || ' SAE_BATCH Custom tags detected, running query: '
                                            || l_query_saebatch);
            begin
                execute immediate rtrim(l_query_saebatch, ',')
                                  || ' FROM DUAL'
                into l_sae_batch_custom;
            exception
                when others then
                    log_error('IMPORT_CUSTOM_TAGS',
                              'For Master_id '
                              || p_master_id
                              || ' SAE_BATCH Execute Immediate failed. '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());

                    raise;
            end;

            begin
                insert into sae_batch (
                    master_id,
                    revision,
                    gbni_clinical_investigation,
                    eudamed_id,
                    ci_title,
                    cip_number,  
                --REPORT_TYPE,
                    reporting_period_quarter,
                    reporting_period_annual,
                    iras_project_id,
                    mhra_ci_id,
                --ORG_NAME,
                --CONTACT_FIRST_NAME,
                --CONTACT_LAST_NAME,
                --CONTACT_EMAIL,
                    reference_numbers,
                    reference_member_states,
                    patient_enrolled_to_date,
                    devices_used_to_date,
                    devices_used_to_date_per_country,
                    patient_enrolled_to_date_per_country,
                    report_date,
                    device_type,
                    model_num
                ) values ( p_master_id,
                           p_revision,
                           l_sae_batch_custom.clinicalinvestigationtype,
                           case
                               when l_sae_batch_custom.eudamedid = 'None' then
                                   null
                               else
                                   l_sae_batch_custom.eudamedid
                           end,
                           l_sae_batch_custom.clinicaltitle,
                           l_sae_batch_custom.cipnumber,
                --sae_rec.reporttype,
                           case
                               when l_sae_batch_custom.reportingperiod = 'None' then
                                   null
                               else
                                   l_sae_batch_custom.reportingperiod
                           end,
                           case
                               when l_sae_batch_custom.reportingperiodannual = 'None' then
                                   null
                               else
                                   l_sae_batch_custom.reportingperiodannual
                           end,
                           l_sae_batch_custom.irasid,
                           l_sae_batch_custom.mhraclinicalno,
                --sae_rec.reporterorgname,
                --sae_rec.reportercontactpersonfirstname,
                --sae_rec.reportercontactpersonsecondname,
                --sae_rec.reporterorgemailaddress,
                           l_sae_batch_custom.msncaref,
                           l_sae_batch_custom.refmemberstate,
                           l_sae_batch_custom.numpatientsenrolledtotal,
                           l_sae_batch_custom.numdevicesusedtotal,
                           l_sae_batch_custom.numdevicesusedpercountry,
                           l_sae_batch_custom.numpatientsenrolledpercountry,
                           to_date(l_sae_batch_custom.dateofreport, 'yyyymmdd'),
                           l_sae_batch_custom.devicetype,
                           l_sae_batch_custom.devicemodel );
            --COMMIT;
            exception
                when others then
                    log_error('IMPORT_CUSTOM_TAGS',
                              'For Master_id '
                              || p_master_id
                              || ' SAE_BATCH Insert failed. '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());

                    raise;
            end;

        end if;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_CUSTOM_TAGS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
         -- HLP-2625: Fail the case if custom tags fail to import.  They are critical to an SAE.
            raise;
    end import_custom_tags;

    function import_mir_incident (
        p_xml       in xmltype,
        p_master_id in integer,
        p_revision  in integer
    ) return integer is

        v_custom_tag_count         integer;
        v_admin_info_pk            integer;
        v_device_info_pk           integer;
        v_patient_info_pk          integer;
        v_clinical_event_info_pk   integer;
        v_initial_reporter_info_pk integer;
        v_mfr_investigation_pk     integer;
        v_incident_pk              integer;
        v_row_count                integer;
    begin
        log_debug('IMPORT_MIR_INCIDENT', 'BEGIN');

      -- Savepoint, in case of error
        savepoint before_mir_import;

      -- Check we have MASTER_ID + REVISION
        if p_master_id is null
           or p_revision is null then
            raise_application_error(k_ex_no_master_id_and_revision,
                                    'Master_ID ('
                                    || to_char(p_master_id)
                                    || ') or Revision ('
                                    || to_char(p_revision)
                                    || ') is absent!');
        end if;

      -- Overwrite/replace existing records - I.E. Delete anything against this MASTER_ID + REVISION *first* to avoid constraint violation errors
      --MIR_MANAGEMENT.DELETE_MIR (p_Master_ID => p_Master_ID, p_Revision => p_Revision);

      -- Do custom tags first (more likely to fail)
        v_custom_tag_count := import_custom_tags(
            p_xml       => p_xml,
            p_master_id => p_master_id,
            p_revision  => p_revision
        );

      -- Build child sections
        v_admin_info_pk := import_admin_info(
            p_xml       => p_xml,
            p_master_id => p_master_id,
            p_revision  => p_revision
        );

        v_device_info_pk := import_device_info(
            p_xml       => p_xml,
            p_master_id => p_master_id,
            p_revision  => p_revision
        );

        v_clinical_event_info_pk := import_clinical_event_info(
            p_xml       => p_xml,
            p_master_id => p_master_id,
            p_revision  => p_revision
        );

        v_patient_info_pk := import_patient_info(
            p_xml       => p_xml,
            p_master_id => p_master_id,
            p_revision  => p_revision
        );

        v_initial_reporter_info_pk := import_initial_reporter_info(
            p_xml       => p_xml,
            p_master_id => p_master_id,
            p_revision  => p_revision
        );

        v_mfr_investigation_pk := import_mfr_invest(
            p_xml       => p_xml,
            p_master_id => p_master_id,
            p_revision  => p_revision
        );

      -- Create the Incident
        insert into mir_incident tgt (
            tgt.mir_incident_id,
            tgt.master_id,
            tgt.revision,
            tgt.mir_admin_info_id,
            tgt.mir_device_info_id,
            tgt.mir_mfr_investigation_id,
            tgt.mir_patient_info_id,
            tgt.mir_clinical_event_info_id,
            tgt.mir_initial_reporter_info_id,
            tgt.version,
            tgt.creation_date,
            tgt.form_language, 
         --TGT.GOM_PROCESS_MASTER_ID, 
            tgt.additional_comments_narrative,
            tgt.created_date
        )
            select
                seq_mir_incident_pk.nextval             mir_incident_id,
                p_master_id                             master_id,
                p_revision                              revision,
                v_admin_info_pk                         mir_admin_info_id,
                v_device_info_pk                        mir_device_info_id,
                v_mfr_investigation_pk                  mir_mfr_investigation_id,
                v_patient_info_pk                       mir_patient_info_id,
                v_clinical_event_info_pk                mir_clinical_event_info_id,
                v_initial_reporter_info_pk              mir_initial_reporter_info_id,
                trim(src.version), 
         --TO_TIMESTAMP(REPLACE('SRC.CREATED_DATE', 'T', ' '), 'RRRR-MM-DD HH24:MI:SS'),  -- Format always 2021-04-09T11:12:47 ? - didn't work
                substr(
                    trim(src.creation_date),
                    1,
                    19
                )                                       creation_date,   -- HLP-6252
                trim(src.form_language)                 form_language,
                trim(src.additional_comments_narrative) additional_comments_narrative,
                current_timestamp                       created_date
            from
                dual x,
                xmltable ( '/incident'
                        passing p_xml
                    columns
                        version varchar2(4000 char) path '@version',
               --CREATED_DATE                    TIMESTAMP(6)         PATH '@sCreateTimeStamp',
                        creation_date varchar2(4000 char) path '@sCreateTimeStamp',
                        form_language varchar2(4000 char) path '@sFormLanguage',
               --GOM_PROCESS_MASTER_ID           NUMBER               PATH 'GOM_PROCESS_MASTER_ID',
                        additional_comments_narrative clob path 'other_reporting_info/AdditionalComments'
                )    src;

        v_row_count := sql%rowcount;
        if v_row_count > 0 then
            v_incident_pk := seq_mir_incident_pk.currval;
        end if;
        log_info('IMPORT_MIR_INCIDENT',
                 'Imported v_Incident_pk=' || to_char(v_incident_pk));

      -- No errors - Commit the imported incident
      --COMMIT;   -- HLP-6252
      
      -- Notify event-driven framework of new incident
      -- (for coding, etc. but since HLP-2405, coding upon ingestion is disabled)
        begin
            event_management.mir_created(p_master_id, p_revision);
        exception
            when others then
            -- Log Error
                log_error('IMPORT_MIR_INCIDENT',
                          'Unhandled exception when calling EVENT_MANAGEMENT.MIR_CREATED: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        return v_incident_pk;
    exception
        when others then
         -- Log Error

            log_error('IMPORT_MIR_INCIDENT',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_mir_incident;

    function import_mir (
        p_xml       in xmltype,
        p_master_id in integer,
        p_revision  in integer
    ) return integer is
        v_incident_pk integer;
    begin
        log_debug('IMPORT_MIR', 'BEGIN');
        v_incident_pk := import_mir_incident(p_xml, p_master_id, p_revision);
        return v_incident_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_MIR',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_mir;

   -- Overloaded with p_XML as CLOB
    function import_mir (
        p_xml       in clob,
        p_master_id in integer,
        p_revision  in integer
    ) return integer is
        v_xml         xmltype;
        v_incident_pk integer;
        l_xml         clob;
    begin
        log_debug('IMPORT_MIR', 'BEGIN');
        l_xml := gom_reduce_xml_clob(p_xml);
        v_xml := xmltype(l_xml);
        v_incident_pk := import_mir(v_xml, p_master_id, p_revision);
        return v_incident_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_MIR',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_mir;
    
   -- Wrapper for IMPORT_MIR, without Master_ID + Revision
    function import_mir (
        p_xml in clob
    ) return integer is
        v_xml         xmltype;
        v_master_id   integer;
        v_incident_pk integer;
        l_xml         clob;
    begin
        log_debug('IMPORT_MIR', 'BEGIN');
        l_xml := gom_reduce_xml_clob(p_xml);
        v_xml := xmltype(l_xml);

      -- Get Master + Revision
        v_master_id := halo.master.create_initial_revision(
            p_core_process_id => 8,
            p_master_type_id  => master.k_mt_mir_id,
            p_wf_id           => 1501,
            p_title           => 'MIR Imported from XML',
            p_description     => 'MIR Imported from XML',
            p_product_id      => null,
            p_source_key      => null
        );

      -- Call function above
        v_incident_pk := import_mir(
            p_xml       => v_xml,
            p_master_id => v_master_id,
            p_revision  => 1
        );

        return v_incident_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_MIR',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_mir;

    function import_halo_mir_msg (
        p_xml       in xmltype,
        p_master_id in integer,
        p_revision  in integer
    ) return integer is
        v_incident_xml xmltype;
        v_incident_pk  integer;
    begin
        log_debug('IMPORT_HALO_MIR_MSG', 'BEGIN');
        select
            extract(p_xml, '/HALO_message/MIR_messages/incident')
        into v_incident_xml
        from
            dual;

      --SELECT
      --   SEQ_MIR_INCIDENT_PK.nextVal   MIR_INCIDENT_ID, 
      --   v_admin_info_pk               MIR_ADMIN_INFO_ID, 
      --   v_device_info_pk              MIR_DEVICE_INFO_ID, 
      --   v_mfr_investigation_pk        MIR_MFR_INVESTIGATION_ID, 
      --   v_patient_info_pk             MIR_PATIENT_INFO_ID, 
      --   v_clinical_event_info_pk      MIR_CLINICAL_EVENT_INFO_ID, 
      --   v_initial_reporter_info_pk    MIR_INITIAL_REPORTER_INFO_ID, 
      --   SRC.VERSION, 
      --   --TO_TIMESTAMP(REPLACE('SRC.CREATED_TIMESTAMP', 'T', ' '), 'RRRR-MM-DD HH24:MI:SS'),  -- Format always 2021-04-09T11:12:47 ? - didn't work
      --   SRC.CREATED_TIMESTAMP,
      --   SRC.FORM_LANGUAGE, 
      --   --SRC.GOM_PROCESS_MASTER_ID, 
      --   SRC.ADDITIONAL_COMMENTS_NARRATIVE
      --FROM   DUAL X,
      --    XMLTABLE('/HALO_message/MIR_messages'
      --      PASSING p_XML
      --      COLUMNS
      --         VERSION                         VARCHAR2 (4000 CHAR)   PATH '@version',
      --         --CREATED_TIMESTAMP               TIMESTAMP(6)           PATH '@sCreateTimeStamp',
      --         CREATED_TIMESTAMP               VARCHAR2 (4000 CHAR)   PATH '@sCreateTimeStamp',
      --         FORM_LANGUAGE                   VARCHAR2 (4000 CHAR)   PATH '@sFormLanguage',
      --         --GOM_PROCESS_MASTER_ID           NUMBER                 PATH 'GOM_PROCESS_MASTER_ID',
      --         ADDITIONAL_COMMENTS_NARRATIVE   CLOB                   PATH 'other_reporting_info/AdditionalComments'
      --      ) SRC;
      --v_row_count := SQL%ROWCOUNT;            
      --IF v_row_count > 0 THEN
      --   v_incident_pk := SEQ_MIR_INCIDENT_PK.currVal;
      --END IF;
        v_incident_pk := import_mir_incident(
            p_xml       => v_incident_xml,
            p_master_id => p_master_id,
            p_revision  => p_revision
        );

        return v_incident_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_HALO_MIR_MSG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_halo_mir_msg;

   -- Wrapper with p_XML as CLOB
    function import_halo_mir_msg (
        p_xml       in clob,
        p_master_id in integer,
        p_revision  in integer
    ) return integer is
        v_xml         xmltype;
        v_incident_pk integer;
    begin
        log_debug('IMPORT_HALO_MIR_MSG', 'BEGIN');
        v_xml := xmltype(p_xml);
        v_incident_pk := import_halo_mir_msg(v_xml, p_master_id, p_revision);
        return v_incident_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_HALO_MIR_MSG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_halo_mir_msg;

   -- Wrapper for IMPORT_HALO_MIR_MSG, without Master_ID + Revision
    function import_halo_mir_msg (
        p_xml in clob
    ) return integer is
        v_master_id   integer;
        v_incident_pk integer;
    begin
        log_debug('IMPORT_HALO_MIR_MSG', 'BEGIN');
      
      -- Get Master + Revision
        v_master_id := halo.master.create_initial_revision(
            p_core_process_id => 8,
            p_master_type_id  => master.k_mt_mir_id,
            p_wf_id           => 1501,
            p_title           => 'MIR Imported from XML',
            p_description     => 'MIR Imported from XML',
            p_product_id      => null,
            p_source_key      => null
        );

      -- Call function above
        v_incident_pk := import_halo_mir_msg(
            p_xml       => p_xml,
            p_master_id => v_master_id,
            p_revision  => 1
        );

        return v_incident_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_HALO_MIR_MSG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_halo_mir_msg;

   -- Wrapper to fetch the CLOB message from a given URL
    function import_halo_mir_msg_from_url (
        p_url       in varchar2,
        p_master_id in integer,
        p_revision  in integer
    ) return integer is
        v_incident_pk integer;
        v_clob_xml    clob;
    begin
        log_debug('IMPORT_HALO_MIR_MSG_FROM_URL', 'BEGIN, from URL: ' || p_url);
      
      -- Get the CLOB from the URL
        v_clob_xml := halo_db_util.get_clob_from_url(p_url);
      
      -- Invoke the import, pass the XML
        v_incident_pk := import_halo_mir_msg(v_clob_xml, p_master_id, p_revision);
        return v_incident_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_HALO_MIR_MSG_FROM_URL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_halo_mir_msg_from_url;

   -- Wrapper to fetch the URL from a JSON(URL)
    function import_halo_mir_msg_from_json_url (
        p_json_url  in varchar2,
        p_master_id in integer,
        p_revision  in integer
    ) return integer is
        v_incident_pk integer;
        v_url         varchar2(2000 char);
    begin
        log_debug('IMPORT_HALO_MIR_MSG_FROM_JSON_URL', 'BEGIN, from URL: ' || p_json_url);
      
      -- Get value from presigned_url
        v_url := halo_db_util.get_json_value(p_json_url, 'presigned_url');

      -- Now call the import from plain URL wrapper
        v_incident_pk := import_halo_mir_msg_from_url(p_json_url, p_master_id, p_revision);
        return v_incident_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_HALO_MIR_MSG_FROM_JSON_URL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_halo_mir_msg_from_json_url;

end mir_import_xml;
/

