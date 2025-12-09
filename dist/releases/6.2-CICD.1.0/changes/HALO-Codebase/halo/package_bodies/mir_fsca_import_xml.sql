-- liquibase formatted sql
-- changeset HALO:1764324779373 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\mir_fsca_import_xml.sql
-- sqlcl_snapshot src/database/halo/package_bodies/mir_fsca_import_xml.sql:null:870d7979b0abb4c4ba18c76206950b2b11133610:create

create or replace package body halo.mir_fsca_import_xml as
/******************************************************************************
   NAME:       MIR_FSCA_IMPORT_XML
   PURPOSE:    Import of MIRs in XML format
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.7        2023/10/03  VK         15. HLP-6531: Updated the CREATION_DATE insert to limit it to column length
   2.6        2022/12/02  lomaxd     14. Added missing DELETE_FSCA call and call to event-driven trigger.
   2.52       2022/11/07  lomaxd     13. HLP-2470: Fixed wrong sequence SEQ_MIR_FSCA_DEVICE_INFO_DISTRIB_PK (deprecated) instead of SEQ_MIR_DEVICE_INFO_DISTRIB_PK (new/shared)
   2.51       2022/10/18  lomaxd     12. HLP-2405: Fixed commit/rollback bugs
   2.5        2022/10/17  lomaxd     11. HLP-2405: Added missing call to EVENT_MANAGEMENT for coding.
   2.41       2022/10/15  lomaxd     10. HLP-2467: BUGFIX: Removed extraneous commit from ADMIN_INFO section.
   2.4        2022/09/23  lomaxd     9. HLP-2290: Remove MASTER_ID + REVISION from MIR_REPORTER_DETAILS 
   2.3        2022/07/20  lomaxd     8. Added check that MASTER_ID + REVISION are present.
   2.22       2022/07/20  lomaxd     7. Fixed Custom fields bug (if no SAE tags, then exception was thrown).
   2.21       2022/07/04  lomaxd     6. Added Trim to Custom Tags
   2.2        2022/07/04  lomaxd     5. Added Custom Tags ingestion
   2.1        2022/06/07  lomaxd     4. Add Type parameter to CREATE_INITIAL_REVISION call
   2.0        2021/04/07  lomaxd     3. Tested import all vs. export all against schema.  Fixed validated version.
   1.1        2021/11/03  lomaxd     2. Updated long text fields in /fsca/fscaDesc to CLOB
   1.0        2021/08/18  lomaxd     1. Created this package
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
    end;

    procedure log_error (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_error, p_logtext);
    end;

    procedure log_warn (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
    end;

    procedure log_info (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
    end;

    procedure log_debug (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_debug, p_logtext);
    end;

    function get_flag_value (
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
            v_result := k_unknown;
        end if;
        return v_result;
    end;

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

    function import_contact_info (
        p_xml                      in xmltype,
        p_reporter_details_type_id in integer,
        p_master_id                in number,
        p_revision                 in number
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
    begin
        log_debug('IMPORT_CONTACT_INFO',
                  'BEGIN, for type: ' || to_char(p_reporter_details_type_id));
      
      -- Build the section tag, which must be one of:
      -- reporterMfr
      -- reporterAR
      -- reporterOther
        v_contact_info_section_tag :=
            case p_reporter_details_type_id
                when k_rd_type_mfr   then
                    'reporterMfr'
                when k_rd_type_ar    then
                    'reporterAR'
                when k_rd_type_other then
                    'reporterOther'
                else
                    'reporterOther'
            end;

      -- Build xpath as one variable, because we can't hardcode the concatenation inside the XMLTABLE expression!
        v_xpath_contact_info := '/fsca/contact_info/' || v_contact_info_section_tag;
        v_xpath_other := v_xpath_contact_info || '/ncpDetails';   -- FSCA
        v_xpath_mfr := v_xpath_contact_info || '/mfrDetails';
        v_xpath_ar := v_xpath_contact_info || '/arDetails';

      -- Reporter Mfr/AR/Other -> [NCP] Reporter Details   -- FSCA
        insert into mir_reporter_details tgt (
            tgt.mir_reporter_details_id,
            tgt.org_name,
            tgt.contact_last_name,
            tgt.address,
            tgt.city,
            tgt.country,
            tgt.postcode,
            tgt.phone,
            tgt.fax,
            tgt.email_address,
            tgt.mir_reporter_details_type_id
        )
            select
                seq_mir_reporter_details_pk.nextval mir_reporter_details_id,
                trim(src.org_name)                  org_name,
                trim(src.contact_last_name)         contact_last_name,
                trim(src.address)                   address,
                trim(src.city)                      city,
                trim(substr(
                    trim(src.country),
                    1,
                    2
                ))                                  country,  -- One of the data files contained 'World' 
                trim(src.postcode)                  postcode,
                trim(src.phone)                     phone,
                trim(src.fax)                       fax,
                trim(src.email_address)             email_address,
                k_rd_type_other                     mir_reporter_details_type_id
            from
                dual x,
                xmltable ( v_xpath_other
                        passing p_xml
                    columns
                        org_name varchar2(4000 char) path 'ncpName',   -- FSCA
                        contact_last_name varchar2(4000 char) path 'ncpContactPerson',   -- FSCA
                        address varchar2(4000 char) path 'ncpAddress',   -- FSCA
                        city varchar2(4000 char) path 'ncpCity',   -- FSCA
                        country varchar2(4000 char) path 'ncpCountry',   -- FSCA
                        postcode varchar2(4000 char) path 'ncpPostcode',   -- FSCA
                        phone varchar2(4000 char) path 'ncpPhone',   -- FSCA
                        fax varchar2(4000 char) path 'ncpFax',   -- FSCA
                        email_address varchar2(4000 char) path 'ncpEmail'   -- FSCA
                )    src;

        v_row_count := sql%rowcount;
        if v_row_count > 0 then
            v_other_reporter_details_pk := seq_mir_reporter_details_pk.currval;
        end if;
        log_debug('IMPORT_CONTACT_INFO',
                  'v_other_reporter_details_pk=' || to_char(v_other_reporter_details_pk));

      -- Reporter Mfr/AR/Other -> Manufacturer Reporter Details
        insert into mir_reporter_details tgt (
            tgt.mir_reporter_details_id,
            tgt.org_name,
            tgt.contact_last_name,
            tgt.address,
            tgt.city,
            tgt.country,
            tgt.postcode,
            tgt.phone,
            tgt.fax,
            tgt.email_address,
            tgt.mir_reporter_details_type_id
        )
            select
                seq_mir_reporter_details_pk.nextval mir_reporter_details_id,
                trim(src.org_name)                  org_name,
                trim(src.contact_last_name)         contact_last_name,
                trim(src.address)                   address,
                trim(src.city)                      city,
                trim(substr(
                    trim(src.country),
                    1,
                    2
                ))                                  country,  -- One of the data files contained 'World' 
                trim(src.postcode)                  postcode,
                trim(src.phone)                     phone,
                trim(src.fax)                       fax,
                trim(src.email_address)             email_address,
                k_rd_type_mfr                       mir_reporter_details_type_id
            from
                dual x,
                xmltable ( v_xpath_mfr
                        passing p_xml
                    columns
                        org_name varchar2(4000 char) path 'mfrName',
                        contact_last_name varchar2(4000 char) path 'mfrContactName',
                        address varchar2(4000 char) path 'mfrAddress',
                        city varchar2(4000 char) path 'mfrCity',
                        country varchar2(4000 char) path 'mfrCountry',
                        postcode varchar2(4000 char) path 'mfrPostcode',
                        phone varchar2(4000 char) path 'mfrPhone',
                        fax varchar2(4000 char) path 'mfrFax',
                        email_address varchar2(4000 char) path 'mfrEmailAddress'
                )    src;

        v_row_count := sql%rowcount;
        if v_row_count > 0 then
            v_mfr_reporter_details_pk := seq_mir_reporter_details_pk.currval;
        end if;
        log_debug('IMPORT_CONTACT_INFO', 'v_mfr_reporter_details_pk=' || v_mfr_reporter_details_pk);

      -- Reporter Mfr/AR/Other -> Authorised Reporter Details
        insert into mir_reporter_details tgt (
            tgt.mir_reporter_details_id,
            tgt.org_name,
            tgt.contact_last_name,
            tgt.address,
            tgt.city,
            tgt.country,
            tgt.postcode,
            tgt.phone,
            tgt.fax,
            tgt.email_address,
            tgt.mir_reporter_details_type_id
        )
            select
                seq_mir_reporter_details_pk.nextval mir_reporter_details_id,
                trim(src.org_name)                  org_name,
                trim(src.contact_last_name)         contact_last_name,
                trim(src.address)                   address,
                trim(src.city)                      city,
                trim(substr(
                    trim(src.country),
                    1,
                    2
                ))                                  country,  -- One of the data files contained 'World' 
                trim(src.postcode)                  postcode,
                trim(src.phone)                     phone,
                trim(src.fax)                       fax,
                trim(src.email_address)             email_address,
                k_rd_type_ar                        mir_reporter_details_type_id 
         --SRC.MAP_ORG_ENTITIES_ID
            from
                dual x,
                xmltable ( v_xpath_ar
                        passing p_xml
                    columns
                        org_name varchar2(4000 char) path 'ARName',
                        contact_last_name varchar2(4000 char) path 'ARContactPerson',   -- FSCA
                        address varchar2(4000 char) path 'ARAddress',
                        city varchar2(4000 char) path 'ARCity',
                        country varchar2(4000 char) path 'ARCountry',
                        postcode varchar2(4000 char) path 'ARPostCode',
                        phone varchar2(4000 char) path 'ARPhone',
                        fax varchar2(4000 char) path 'ARFax',
                        email_address varchar2(4000 char) path 'AREmailAddress'
                )    src;

        v_row_count := sql%rowcount;
        if v_row_count > 0 then
            v_auth_reporter_details_pk := seq_mir_reporter_details_pk.currval;
        end if;
        log_debug('IMPORT_CONTACT_INFO', 'v_auth_reporter_details_pk=' || v_auth_reporter_details_pk);
      

      -- Contact Info
      --v_contact_info_pk := SEQ_MIR_CONTACT_INFO_REPORTER_PK.nextVal;
        insert into mir_contact_info_reporter tgt (
            tgt.master_id,
            tgt.revision,
            tgt.mir_contact_info_reporter_id,
            tgt.mir_contact_info_auth_rep_details_id,
            tgt.mir_contact_info_mfr_rep_details_id,
            tgt.mir_contact_info_other_rep_details_id,
            tgt.status_reporter,
            tgt.mir_reporter_details_type_id,
            tgt.other_reporter_type_text
        )
            select
                p_master_id                              master_id,
                p_revision                               revision,
                seq_mir_contact_info_reporter_pk.nextval mir_contact_info_reporter_id,
                v_auth_reporter_details_pk               mir_contact_info_auth_rep_details_id,
                v_mfr_reporter_details_pk                mir_contact_info_mfr_rep_details_id,
                v_other_reporter_details_pk              mir_contact_info_other_rep_details_id,
                trim(src.status_reporter)                status_reporter,
                p_reporter_details_type_id               mir_reporter_details_type_id,
                trim(src.other_reporter_type_text)       other_reporter_type_text
            from
                dual x,
                xmltable ( v_xpath_contact_info
                        passing p_xml
                    columns
                        status_reporter varchar2(4000 char) path 'statusReporter',
                        other_reporter_type_text varchar2(4000 char) path 'reporterOtherText'   -- FSCA: Under contact_info/reporterOther only
                )    src;

        if sql%rowcount > 0 then
            v_contact_info_pk := seq_mir_contact_info_reporter_pk.currval;
        end if;
        log_debug('IMPORT_CONTACT_INFO', 'v_contact_info_pk=' || v_contact_info_pk);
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
        p_master_id in number,
        p_revision  in number
    ) return integer is
        v_mfr_reporter_details_pk   integer;
        v_auth_reporter_details_pk  integer;
        v_other_reporter_details_pk integer;
        v_row_count                 integer;
        v_admin_info_pk             integer;
    begin
        log_debug('IMPORT_ADMIN_INFO', 'BEGIN');

      -- Build Contact Info x3
        v_mfr_reporter_details_pk := import_contact_info(p_xml, k_rd_type_mfr, p_master_id, p_revision);
        v_auth_reporter_details_pk := import_contact_info(p_xml, k_rd_type_ar, p_master_id, p_revision);
        v_other_reporter_details_pk := import_contact_info(p_xml, k_rd_type_other, p_master_id, p_revision);   

      -- Admin Info
        insert into mir_admin_info tgt (
            tgt.master_id,
            tgt.revision,
            tgt.mir_admin_info_id,
            tgt.mir_contact_info_rep_ar_id,
            tgt.mir_contact_info_rep_mfr_id,
            tgt.mir_contact_info_rep_other_id,
            tgt.nca_name,
            tgt.report_type,
            tgt.report_date,
            tgt.fsca_mfr_internal_num,
            tgt.nca_ref_num,
            tgt.fsca_incidence_ref_num,
            tgt.fsca_nca_coordinating
        )
            select
                p_master_id                      master_id,
                p_revision                       revision,
                seq_mir_admin_info_pk.nextval    mir_admin_info_id,
                v_auth_reporter_details_pk       mir_contact_info_rep_ar_id,
                v_mfr_reporter_details_pk        mir_contact_info_rep_mfr_id,
                v_other_reporter_details_pk      mir_contact_info_rep_other_id,
                trim(src.nca_name)               nca_name,
                trim(src.report_type)            report_type,
                trim(src.report_date)            report_date,
                trim(src.fsca_mfr_internal_num)  fsca_mfr_internal_num,
                trim(src.nca_ref_num)            nca_ref_num,
                trim(src.fsca_incidence_ref_num) fsca_incidence_ref_num,
                trim(src.fsca_nca_coordinating)  fsca_nca_coordinating
            from
                dual x,
                xmltable ( '/fsca/summary'
                        passing p_xml
                    columns
                        nca_name varchar2(4000 char) path 'ncaName',
                        report_type varchar2(4000 char) path 'reportType',
                        report_date date path 'reportDate',
                        fsca_mfr_internal_num varchar2(4000 char) path 'mfrInternalNo',          -- FSCA: Added mfrInternalNo
                        nca_ref_num varchar2(4000 char) path 'ncaReportNo',
                        fsca_incidence_ref_num varchar2(4000 char) path 'ncaIncidenceReportNo',   -- FSCA: Added ncaIncidenceReportNo
                        fsca_nca_coordinating varchar2(4000 char) path 'ncaCoordinating'         -- FSCA: Added ncaCoordinating
                )    src;

        v_row_count := sql%rowcount;
        if v_row_count > 0 then
            v_admin_info_pk := seq_mir_admin_info_pk.currval;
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

    function import_device_info (
        p_xml       in xmltype,
        p_master_id in number,
        p_revision  in number
    ) return integer is
        v_row_count      integer;
        v_device_info_pk integer;
    begin
        log_debug('IMPORT_DEVICE_INFO', 'BEGIN');
      
      -- Device Info
        insert into mir_device_info tgt (
            tgt.master_id,
            tgt.revision,
            tgt.mir_device_info_id,
            tgt.nomenclature_system,
            tgt.nomenclature_code,
            tgt.nomenclature_code_text,
            tgt.trademark_name,
            tgt.model_num,
            tgt.catalog_ref_num,
            tgt.serial_num,
            tgt.lot_batch_num,
            tgt.dev_software_ver,
            tgt.dev_mfr_date,
            tgt.dev_expiry_date,
            tgt.dev_class,
            tgt.dev_accessories
        )
            select
                p_master_id                      master_id,
                p_revision                       revision,
                seq_mir_device_info_pk.nextval   mir_device_info_id,
                trim(src.nomenclature_system)    nomenclature_system,
                trim(src.nomenclature_code)      nomenclature_code,
                trim(src.nomenclature_code_text) nomenclature_code_text,
                trim(src.brand_name)             brand_name,
                trim(src.model_num)              model_num,
                trim(src.catalog_ref_num)        catalog_ref_num,
                trim(src.serial_num)             serial_num,
                trim(src.lot_batch_num)          lot_batch_num,
                trim(src.dev_software_ver)       dev_software_ver,
                trim(src.dev_mfr_date)           dev_mfr_date,
                trim(src.dev_expiry_date)        dev_expiry_date,
                nvl(
                    trim(src.dev_class),
                    'MISSING'
                )                                dev_class,
                trim(src.dev_accessories)        dev_accessories
            from
                dual x,
                xmltable ( '/fsca/deviceDetails'
                        passing p_xml
                    columns
                        nomenclature_system varchar2(4000 char) path 'nomenclatureSystem',
                        nomenclature_code varchar2(4000 char) path 'nomenclatureCode',
                        nomenclature_code_text varchar2(4000 char) path 'nomenclatureCodeDefinedInText',   -- FSCA: Added
                        brand_name varchar2(4000 char) path 'brandName',
                        model_num varchar2(4000 char) path 'modelNum',
                        catalog_ref_num varchar2(4000 char) path 'catalogNum',
                        serial_num varchar2(4000 char) path 'serialNum',
                        lot_batch_num varchar2(4000 char) path 'batchNum',
                        dev_software_ver varchar2(4000 char) path 'deviceSoftwareVer',
                        dev_mfr_date date path 'devicemfrDate',   -- FSCA: lower case mfr
                        dev_expiry_date date path 'deviceExpiryDate',
                        dev_class varchar2(4000 char) path 'deviceClass',
                        dev_accessories varchar2(4000 char) path 'deviceAccessories'
                )    src;

        v_row_count := sql%rowcount;
        if v_row_count > 0 then
            v_device_info_pk := seq_mir_device_info_pk.currval;
        end if;

      -- Distribution Countries ("distributionEEA")   -- FSCA: Repeatable at 3 levels.

        insert into mir_dev_distrib_country tgt (
            tgt.mir_dev_distrib_country_id,
            tgt.mir_device_info_id,
            tgt.country_value,
            tgt.country_region_type_id
        )
            select
                seq_mir_dev_distrib_country_pk.nextval mir_dev_distrib_country_id,
                v_device_info_pk                       mir_device_info_id,
                trim(src2.country_value)               country_value,
                k_crt_inside_eea                       country_region_type_id
            from
                (
                    select distinct
                        src.country_value
                    from
                        dual x,
                        xmltable ( '/fsca/fscaDistribution/distributionEEA'
                                passing p_xml
                            columns
                                country_value varchar2(4000 char) path '.'
                        )    src
                ) src2
            where
                src2.country_value is not null;  
         
      
      -- Distribution Countries ("otherCountriesLI")   -- FSCA:  Changed to distributionEUCandidates.  Repeatable at 3 levels.
        insert into mir_dev_distrib_country tgt (
            tgt.mir_dev_distrib_country_id,
            tgt.mir_device_info_id,
            tgt.country_value,
            tgt.country_region_type_id
        )
            select
                seq_mir_dev_distrib_country_pk.nextval mir_dev_distrib_country_id,
                v_device_info_pk                       mir_device_info_id,
                trim(src2.country_value)               country_value,
                k_crt_fsca_eu_candidate                country_region_type_id   -- FSCA: Added type EU Candidates
            from
                (
                    select distinct
                        src.country_value
                    from
                        dual x,
                        xmltable ( '/fsca/fscaDistribution/distributionEUCandidates'
                                passing p_xml
                            columns
                                country_value varchar2(4000 char) path '.'
                        )    src
                ) src2
            where
                src2.country_value is not null;  

      -- Distribution Countries ("distribution_all")   -- FSCA:  Added distribution_all.  Repeatable at 2 levels.
        insert into mir_device_info_distrib tgt (
            tgt.mir_device_info_distrib_id,
            tgt.mir_device_info_id,
            tgt.distrib_all_countries_flag
        )
            select
                seq_mir_device_info_distrib_pk.nextval mir_device_info_distrib_id,
                v_device_info_pk                       mir_device_info_id,
                nvl2(
                    trim(src2.distrib_all_countries_flag),
                    k_yes,
                    k_no
                )                                      distrib_all_countries_flag   -- <distribution_all>All EEA, Candidate Countries and Switzerland</distribution_all>
            from
                (
                    select distinct
                        src.distrib_all_countries_flag
                    from
                        dual x,
                        xmltable ( '/fsca/fscaDistribution/distribution_all'
                                passing p_xml
                            columns
                                distrib_all_countries_flag varchar2(4000 char) path '.'
                        )    src
                ) src2
            where
                src2.distrib_all_countries_flag is not null; 
      
      
      -- Distribution Countries ("distributionOutsideEU")   -- FSCA:  Added distributionOutsideEU.  Repeatable at 2 levels.
        insert into mir_device_info_distrib tgt (
            tgt.mir_device_info_distrib_id,
            tgt.mir_device_info_id,
            tgt.distrib_outside_eu
        )
            select
                seq_mir_device_info_distrib_pk.nextval mir_device_info_distrib_id,
                v_device_info_pk                       mir_device_info_id,
                trim(src2.distrib_outside_eu)          distrib_outside_eu
            from
                (
                    select distinct
                        src.distrib_outside_eu
                    from
                        dual x,
                        xmltable ( '/fsca/fscaDistribution/distributionOutsideEU'
                                passing p_xml
                            columns
                                distrib_outside_eu varchar2(4000 char) path '.'
                        )    src
                ) src2
            where
                src2.distrib_outside_eu is not null;    
      
      

      -- ID Numbers ("nbIdNum")
        insert into mir_dev_nb_id_num tgt (
            tgt.mir_dev_nb_id_num_id,
            tgt.mir_device_info_id,
            tgt.nb_id_num_value
        )
            select
                seq_mir_dev_nb_id_num_pk.nextval mir_dev_nb_id_num_id,
                v_device_info_pk                 mir_device_info_id,
                trim(src2.nb_id_num_value)       nb_id_num_value
            from
                (
                    select
                        src.nb_id_num_value
                    from
                        dual x,
                        xmltable ( '/fsca/deviceDetails'
                                passing p_xml
                            columns
                                nb_id_num_value varchar2(4000 char) path 'nbIdNum'
                        )    src
                ) src2
            where
                src2.nb_id_num_value is not null;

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

   -- Called by IMPORT_MIR_INCIDENT_FSCA
    function import_fsca (
        p_xml       in xmltype,
        p_master_id in number,
        p_revision  in number
    ) return integer is
        v_row_count integer;
        v_fsca_pk   integer;
    begin
        log_debug('IMPORT_FSCA', 'BEGIN');

      -- Savepoint, in case of error
        savepoint before_fsca_import;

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
      --MIR_MANAGEMENT.DELETE_FSCA (p_Master_ID => p_Master_ID, p_Revision => p_Revision);

      -- FSCA Desc
        insert into mir_fsca tgt (
            tgt.master_id,
            tgt.revision,
            tgt.mir_fsca_id,
            tgt.background,   -- Reserved word
            tgt.description,
            tgt.advice,
            tgt.progress,
            tgt.time_schedule,
            tgt.att_fsn_english_flag,
            tgt.att_fsn_nat_flag,
            tgt.att_fsn_other_flag,
            tgt.att_fsn_other_text,
            tgt.att_status,
            tgt.comments
        )
            select
                p_master_id                  master_id,
                p_revision                   revision,
                seq_mir_fsca_pk.nextval      mir_fsca_id,
                src.fsca_background          fsca_background,
                src.description              description,
                src.advice                   advice,
                src.progress                 progress,
                src.time_schedule            time_schedule,
                src.att_fsn_english_flag     att_fsn_english_flag,   -- Flag value is already 0 or 1  
                src.att_fsn_nat_flag         att_fsn_nat_flag,       -- Flag value is already 0 or 1
                src.att_fsn_other_flag       att_fsn_other_flag,     -- Flag value is already 0 or 1
                trim(src.att_fsn_other_text) att_fsn_other_text,
                trim(src.att_status)         att_status,
                src.comments                 comments
            from
                dual x,
                xmltable ( '/fsca/fscaDesc'
                        passing p_xml
                    columns
                        fsca_background clob path 'fscaBackground',  -- FSCA: Added
                        description clob path 'fscaDescription',  -- FSCA: Added
                        advice clob path 'fscaAdvice',  -- FSCA: Added
                        progress clob path 'fscaProgress',  -- FSCA: Added
                        time_schedule clob path 'fscaTimeSchedule',  -- FSCA: Added
                        att_fsn_english_flag number path 'fscaAttachmentFSNEnglish',  -- FSCA: Added, boolean FLAG
                        att_fsn_nat_flag number path 'fscaAttachmentFSNNational',  -- FSCA: Added, boolean FLAG
                        att_fsn_other_flag number path 'fscaAttachmentFSNOther',  -- FSCA: Added, boolean FLAG
                        att_fsn_other_text varchar2(4000 char) path 'fscaAttachmentOther',  -- FSCA: Added
                        att_status varchar2(4000 char) path 'fscaAttachmentStatus',  -- FSCA: Added
                        comments clob path 'fscaComments'  -- FSCA: Added
                )    src;

        v_row_count := sql%rowcount;
        if v_row_count > 0 then
            v_fsca_pk := seq_mir_fsca_pk.currval;
        end if;
        log_info('IMPORT_FSCA',
                 'Imported v_FSCA_pk=' || to_char(v_fsca_pk));

      -- No errors - Commit the imported incident
        commit;
      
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

        return v_fsca_pk;
    exception
        when others then
         -- Log Error
            rollback to before_fsca_import;
            log_error('IMPORT_FSCA',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_fsca;

    function import_custom_tags (
        p_xml       in xmltype,
        p_master_id in integer,
        p_revision  in integer
    ) return integer is

        l_query        varchar2(4000 char) := 'SELECT ';
        type sae_custom is record (
                status                                        varchar2(10),
                countrycode                                   varchar2(60),
                subjectidcode                                 number,
                saeidcode                                     varchar2(100),
                saeordd                                       varchar2(50),
                ageofpatientondateofeventonset                number,
                relationshiptoproceduresponsorassessment      varchar2(50),
                relationshiptoprocedureinvestigatorassessment varchar2(50),
                relationshiptodevicesponsorassessment         varchar2(50),
                relationshiptodeviceinvestigatorassessment    varchar2(50),
                unanticipatedseriousadversedeviceeffect       varchar2(50),
                investigationaarm                             varchar2(50),
                eventstatus                                   varchar2(50),
                dateofeventresolution                         date
        );
        l_sae_custom   sae_custom;
        v_sae_count    integer := 0;
        v_result       integer := 0;
        v_custom_key   varchar2(4000 char);
        v_custom_value varchar2(4000 char);
    begin
      -- Loop through custom fields
        for c_custom in (
            select
                trim(field_name)      field_name,
                trim(field_value)     field_value,
                trim(field_attribute) field_attribute
            from
                xmltable ( '/fsca/custom/*'
                        passing p_xml
                    columns
                        field_name varchar2(255) path 'name(.)',
                        field_value varchar2(255) path '.',
                        field_attribute varchar2(255) path '@system[1]'
                )
        ) loop
         -- Put the name/value pairs into variables to avoid type errors
            v_custom_key := trim(c_custom.field_name);
            v_custom_value := trim(c_custom.field_value);
            log_debug('IMPORT_CUSTOM_TAGS', 'Custom tags detected, Name='
                                            || v_custom_key
                                            || ', Value='
                                            || v_custom_value);
            if c_custom.field_attribute = 'SAE' then

            -- SAE field
                l_query := l_query
                           || ' '''
                           || c_custom.field_value
                           || ''' '
                           || c_custom.field_name
                           || ',';

                v_sae_count := v_sae_count + 1;
            else

            -- All other fields
                insert into gom_master_metadata (
                    master_id,
                    master_revision,
                    dataelement_name,
                    dataelement_value
                ) values ( p_master_id,
                           p_revision,
                           v_custom_key,
                           v_custom_value );

            end if;

        end loop;   

      -- Only get SAE CUSTOM object if there are some key/value pairs for it
        if v_sae_count > 0 then
            log_debug('IMPORT_CUSTOM_TAGS', 'SAE Custom tags detected, running query: ' || l_query);
            execute immediate rtrim(l_query, ',')
                              || ' FROM DUAL'
            into l_sae_custom;
            insert into mir_sae (
                mir_sae_id,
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
                event_resolution_date
            ) values ( 1,
                       p_master_id,
                       p_revision,
                       l_sae_custom.status,
                       l_sae_custom.subjectidcode,
                       l_sae_custom.countrycode,
                       l_sae_custom.saeidcode,
                       l_sae_custom.saeordd,
                       l_sae_custom.ageofpatientondateofeventonset,
                       l_sae_custom.relationshiptoproceduresponsorassessment,
                       l_sae_custom.relationshiptoprocedureinvestigatorassessment,
                       l_sae_custom.relationshiptodevicesponsorassessment,
                       l_sae_custom.relationshiptodeviceinvestigatorassessment,
                       l_sae_custom.unanticipatedseriousadversedeviceeffect,
                       l_sae_custom.investigationaarm,
                       l_sae_custom.eventstatus,
                       l_sae_custom.dateofeventresolution );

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

            return null;
    end import_custom_tags;

   -- Root
    function import_mir_incident_fsca (
        p_xml       in xmltype,
        p_master_id in number,
        p_revision  in number
    ) return integer is
        v_custom_tag_count integer;
        v_admin_info_pk    integer;
        v_device_info_pk   integer;
        v_fsca_pk          integer;
        v_incident_pk      integer;
        v_row_count        integer;
    begin
        log_debug('IMPORT_MIR_INCIDENT_FSCA', 'BEGIN');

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

      -- Do custom tags first (more likely to fail)
        v_custom_tag_count := import_custom_tags(
            p_xml       => p_xml,
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
      
      -- Build child sections
        v_admin_info_pk := import_admin_info(p_xml, p_master_id, p_revision);
        v_device_info_pk := import_device_info(p_xml, p_master_id, p_revision);
        v_fsca_pk := import_fsca(p_xml, p_master_id, p_revision);

      -- Create the Incident
        insert into mir_incident tgt (
            tgt.master_id,
            tgt.revision,
            tgt.mir_incident_id,
            tgt.mir_admin_info_id,
            tgt.mir_device_info_id,
            tgt.mir_fsca_id,
            tgt.version,
            tgt.creation_date,
            tgt.form_language,
            tgt.created_date
        )
            select
                p_master_id                 master_id,
                p_revision                  revision,
                seq_mir_incident_pk.nextval mir_incident_id,
                v_admin_info_pk             mir_admin_info_id,
                v_device_info_pk            mir_device_info_id,
                v_fsca_pk                   mir_fsca_id,
                trim(src.version)           version,
                substr(
                    trim(src.creation_date),
                    1,
                    19
                )                           creation_date,   -- HLP-6531
                trim(src.form_language)     form_language,
                current_timestamp           created_date
            from
                dual x,
                xmltable ( '/fsca'
                        passing p_xml
                    columns
                        version varchar2(4000 char) path '@version',
                        creation_date varchar2(4000 char) path '@sCreateTimeStamp',
                        form_language varchar2(4000 char) path '@sFormLanguage'
                )    src;

        v_row_count := sql%rowcount;
        if v_row_count > 0 then
            v_incident_pk := seq_mir_incident_pk.currval;
        end if;

      -- No errors - Commit the imported incident
        commit;
      
      -- Notify event-driven framework of new incident
      -- (for coding, etc. but since HLP-2405, coding upon ingestion is disabled)
        begin
            event_management.mir_fsca_created(p_master_id, p_revision);
        exception
            when others then
            -- Log Error
                log_error('IMPORT_MIR_INCIDENT_FSCA',
                          'Unhandled exception when calling EVENT_MANAGEMENT.MIR_FSCA_CREATED: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        log_debug('IMPORT_MIR_INCIDENT_FSCA', 'END');
        return v_incident_pk;
    exception
        when others then
         -- Log Error
            rollback to before_mir_import;
            log_error('IMPORT_MIR_INCIDENT_FSCA',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_mir_incident_fsca;

    function import_mir_fsca (
        p_xml       in xmltype,
        p_master_id in number,
        p_revision  in number
    ) return integer is
        v_incident_pk integer;
    begin
        v_incident_pk := import_mir_incident_fsca(p_xml, p_master_id, p_revision);
        return v_incident_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_MIR_FSCA',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_mir_fsca;

    function import_mir_fsca (
        p_xml       in clob,
        p_master_id in number,
        p_revision  in number
    ) return integer is
        v_xml         xmltype;
        v_incident_pk integer;
    begin
        v_xml := xmltype(p_xml);
        v_incident_pk := import_mir_fsca(v_xml, p_master_id, p_revision);
        return v_incident_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_MIR_FSCA',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_mir_fsca;
    
   -- Wrapper for IMPORT_MIR, without Master_ID + Revision
    function import_mir_fsca (
        p_xml in clob
    ) return integer is
        v_xml         xmltype;
        v_master_id   integer;
        v_incident_pk integer;
    begin
        log_debug('IMPORT_MIR_FSCA', 'BEGIN');
        v_xml := xmltype(p_xml);

      -- Get Master + Revision
        v_master_id := master.create_initial_revision(
            p_core_process_id => 8,
            p_master_type_id  => master.k_mt_mir_id,
            p_wf_id           => 1501,
            p_title           => 'MIR FSCA Imported from XML',
            p_description     => 'MIR FSCA Imported from XML',
            p_product_id      => null,
            p_source_key      => null
        );

      -- Call function above
        v_incident_pk := import_mir_fsca(
            p_xml       => v_xml,
            p_master_id => v_master_id,
            p_revision  => 1
        );

        log_debug('IMPORT_MIR_FSCA', 'END');
        return v_incident_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_MIR_FSCA',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_mir_fsca;

   -- Wrapper to fetch the CLOB message from a given URL
    function import_halo_fsca_msg_from_url (
        p_url       in varchar2,
        p_master_id in number,
        p_revision  in number
    ) return integer is
        v_incident_pk integer;
        v_clob_xml    clob;
    begin
        log_debug('IMPORT_HALO_FSCA_MSG_FROM_URL', 'BEGIN, from URL: ' || p_url);
      
      -- Get the CLOB from the URL
        v_clob_xml := halo_db_util.get_clob_from_url(p_url);
      
      -- Invoke the import, pass the XML
        v_incident_pk := import_mir_fsca(v_clob_xml, p_master_id, p_revision);
        return v_incident_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_HALO_FSCA_MSG_FROM_URL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_halo_fsca_msg_from_url;

   -- Wrapper to fetch the URL from a JSON(URL)
    function import_halo_fsca_msg_from_json_url (
        p_json_url  in varchar2,
        p_master_id in number,
        p_revision  in number
    ) return integer is
        v_incident_pk integer;
        v_url         varchar2(2000 char);
    begin
        log_debug('IMPORT_HALO_FSCA_MSG_FROM_JSON_URL', 'BEGIN, from URL: ' || p_json_url);
      
      -- Get value from presigned_url
        v_url := halo_db_util.get_json_value(p_json_url, 'presigned_url');

      -- Now call the import from plain URL wrapper
        v_incident_pk := import_halo_fsca_msg_from_url(p_json_url, p_master_id, p_revision);
        return v_incident_pk;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_HALO_FSCA_MSG_FROM_JSON_URL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end import_halo_fsca_msg_from_json_url;

end mir_fsca_import_xml;
/

