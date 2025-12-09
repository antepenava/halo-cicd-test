-- liquibase formatted sql
-- changeset HALO:1764324778628 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\mir_fsca_export_xml.sql
-- sqlcl_snapshot src/database/halo/package_bodies/mir_fsca_export_xml.sql:null:4e18a5e8477fd7d61a66c826eb23fa21128d534a:create

create or replace package body halo.mir_fsca_export_xml as
/******************************************************************************
   NAME:       MIR_FSCA_EXPORT_XML
   PURPOSE:    Export of FSCA MIRs in XML format
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.12       2024/07/29  GK         4. Changed the GET_CUSTOM_TAGS_XML_BY_PK function after changing the DATAELEMENT_VALUE column from VARCHAR2 to CLOB
   2.11       2022/07/04  lomaxd     3. Added Custom tag export - fixed silly bug
   2.1        2022/07/04  lomaxd     3. Added Custom tag export
   2.0        2022/04/07  lomaxd     2. Tested import all vs. export all against schema.  Fixed validated version.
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

    function get_flag_code (
        p_value in integer
    ) return varchar2
        deterministic
    is
        v_result varchar2(2000 char) := 'Unknown';   -- Default to unknown
    begin
      -- Check for No/False
        case p_value
            when k_no then
                v_result := 'No';
            when k_yes then
                v_result := 'Yes';
            else
                v_result := 'Unknown';
        end case;

        return v_result;
    end;

   -- *************************************************** MAIN CODE ***************************************************
      
   -- Get MIR Admin Info / Contact Info / * / Reporter Details section
    function get_reporter_details (
        p_reporter_details_id in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_REPORTER_DETAILS',
                  'BEGIN, for p_Reporter_Details_ID=' || to_char(p_reporter_details_id));

      -- MIR_REPORTER_DETAILS
        select
            xmlelement(
                "ncpDetails",
                xmlelement(
                    "ncpName",
                    m.org_name
                ),
                xmlelement(
                    "ncpContactPerson",
                    m.contact_last_name
                ),
                xmlelement(
                    "ncpAddress",
                    m.address
                ),
                xmlelement(
                    "ncpCity",
                    m.city
                ),
                xmlelement(
                    "ncpCountry",
                    m.country
                ),
                xmlelement(
                    "ncpPostcode",
                    m.postcode
                ),
                xmlelement(
                    "ncpPhone",
                    m.phone
                ),
                    case
                        when m.fax is not null then
                            xmlelement(
                                "ncpFax",
                                m.fax
                            )
                        else
                            null
                    end,
                xmlelement(
                    "ncpEmail",
                    m.email_address
                )
            )
        into v_result
        from
            mir_reporter_details m
        where
            m.mir_reporter_details_id = p_reporter_details_id;

        return v_result;
    exception
        when no_data_found then
         --LOG_WARN ('GET_REPORTER_DETAILS', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            return null;
        when others then
         -- Log Error
            log_error('GET_REPORTER_DETAILS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_reporter_details;

   -- Get MIR Admin Info / Contact Info / * / Mfr Details section
    function get_mfr_details (
        p_reporter_details_id in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_MFR_DETAILS',
                  'BEGIN, for p_Reporter_Details_ID=' || to_char(p_reporter_details_id));

      -- MIR_REPORTER_DETAILS
        select
            xmlelement(
                "mfrDetails",
                xmlelement(
                    "mfrName",
                    m.org_name
                ),
                xmlelement(
                    "mfrContactName",
                    m.contact_last_name
                ),
                xmlelement(
                    "mfrAddress",
                    m.address
                ),
                xmlelement(
                    "mfrCity",
                    m.city
                ),
                xmlelement(
                    "mfrCountry",
                    m.country
                ),
                xmlelement(
                    "mfrPostcode",
                    m.postcode
                ),
                xmlelement(
                    "mfrPhone",
                    m.phone
                ),
                    case
                        when m.fax is not null then
                            xmlelement(
                                "mfrFax",
                                m.fax
                            )
                        else
                            null
                    end,
                xmlelement(
                    "mfrEmailAddress",
                    m.email_address
                )
            )
        into v_result
        from
            mir_reporter_details m
        where
            m.mir_reporter_details_id = p_reporter_details_id;

        return v_result;
    exception
        when no_data_found then
         --LOG_WARN ('GET_MFR_DETAILS', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            return null;
        when others then
         -- Log Error
            log_error('GET_MFR_DETAILS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mfr_details;

   -- Get MIR Admin Info / Contact Info / * / AR Details section
    function get_ar_details (
        p_reporter_details_id in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_AR_DETAILS',
                  'BEGIN, for p_Reporter_Details_ID=' || to_char(p_reporter_details_id));

      -- MIR_REPORTER_DETAILS
        select
            xmlelement(
                "arDetails",
                xmlelement(
                    "ARContactPerson",
                    m.contact_last_name
                ),
                xmlelement(
                    "ARName",
                    m.org_name
                ),
                xmlelement(
                    "ARAddress",
                    m.address
                ),
                xmlelement(
                    "ARCity",
                    m.city
                ),
                xmlelement(
                    "ARCountry",
                    m.country
                ),
                xmlelement(
                    "ARPostCode",
                    m.postcode
                ),
                xmlelement(
                    "ARPhone",
                    m.phone
                ),
                    case
                        when m.fax is not null then
                            xmlelement(
                                "ARFax",
                                m.fax
                            )
                        else
                            null
                    end,
                xmlelement(
                    "AREmailAddress",
                    m.email_address
                )
            )
        into v_result
        from
            mir_reporter_details m
        where
            m.mir_reporter_details_id = p_reporter_details_id;

        return v_result;
    exception
        when no_data_found then
         --LOG_WARN ('GET_AR_DETAILS', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            return null;
        when others then
         -- Log Error
            log_error('GET_AR_DETAILS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_ar_details;

   -- Get MIR Admin Info / Contact Info section
   --FUNCTION GET_CONTACT_INFO (p_Contact_Info_ID IN NUMBER, p_Reporter_Details_Type_ID IN INTEGER) RETURN XMLTYPE IS
    function get_contact_info (
        p_admin_info_id in number
    ) return xmltype is

        v_mfr_ci_id   number;
        v_ar_ci_id    number;
        v_other_ci_id number;
        v_mfr_xml     xmltype;
        v_ar_xml      xmltype;
        v_other_xml   xmltype;
        v_result      xmltype;
    begin
        log_debug('GET_CONTACT_INFO',
                  'BEGIN, for p_Admin_Info_ID=' || to_char(p_admin_info_id));
      --LOG_DEBUG ('GET_CONTACT_INFO', 'BEGIN, for p_Contact_Info_ID=' || to_char(p_Contact_Info_ID));

      -- Get the 3 Contact Info IDs
        select
            a.mir_contact_info_rep_mfr_id,
            a.mir_contact_info_rep_ar_id,
            a.mir_contact_info_rep_other_id
        into
            v_mfr_ci_id,
            v_ar_ci_id,
            v_other_ci_id
        from
            mir_admin_info a
        where
            mir_admin_info_id = p_admin_info_id;

         
      -- MIR_CONTACT_INFO_REPORTER
        if v_mfr_ci_id is not null then
            select
                xmlelement(
                    "reporterMfr",
                    xmlelement(
                        "statusReporter",
                        m.status_reporter
                    ),
               --XMLElement("reporterOtherText", M.OTHER_REPORTER_TYPE_TEXT)   -- Not present under reporterMfr
                    get_reporter_details(m.mir_contact_info_other_rep_details_id),
                    get_mfr_details(m.mir_contact_info_mfr_rep_details_id),
                    get_ar_details(m.mir_contact_info_auth_rep_details_id)
                )
            into v_mfr_xml
            from
                mir_contact_info_reporter m
            where
                m.mir_contact_info_reporter_id = v_mfr_ci_id;

        end if;

        if v_ar_ci_id is not null then
            select
                xmlelement(
                    "reporterAR",
                    xmlelement(
                        "statusReporter",
                        m.status_reporter
                    ),
               --XMLElement("reporterOtherText", M.OTHER_REPORTER_TYPE_TEXT)   -- Not present under reporterAR
                    get_reporter_details(m.mir_contact_info_other_rep_details_id),
                    get_mfr_details(m.mir_contact_info_mfr_rep_details_id),
                    get_ar_details(m.mir_contact_info_auth_rep_details_id)
                )
            into v_ar_xml
            from
                mir_contact_info_reporter m
            where
                m.mir_contact_info_reporter_id = v_ar_ci_id;

        end if;

        if v_other_ci_id is not null then
            select
                xmlelement(
                    "reporterOther",
                    xmlelement(
                        "statusReporter",
                        m.status_reporter
                    ),
                    xmlelement(
                        "reporterOtherText",
                        m.other_reporter_type_text
                    ),   -- Only under reporterOther, N.B. different position to MIR
                    get_reporter_details(m.mir_contact_info_other_rep_details_id),
                    get_mfr_details(m.mir_contact_info_mfr_rep_details_id),
                    get_ar_details(m.mir_contact_info_auth_rep_details_id)
                )
            into v_other_xml
            from
                mir_contact_info_reporter m
            where
                m.mir_contact_info_reporter_id = v_other_ci_id;

        end if;

      -- Finally add Contact Info wrapper
        select
            xmlelement(
                "contact_info",
                v_mfr_xml,
                v_ar_xml,
                v_other_xml
            )
        into v_result
        from
            dual;

        return v_result;
    exception
        when no_data_found then
         --LOG_WARN ('GET_DEVICE_INFO', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            return null;
        when others then
         -- Log Error
            log_error('GET_CONTACT_INFO',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_contact_info;

   -- Get MIR Admin Info section
    function get_admin_info (
        p_admin_info_id in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ADMIN_INFO',
                  'BEGIN, for p_Admin_Info_ID=' || to_char(p_admin_info_id));

      -- MIR_ADMIN_INFO
        select
            xmlelement(
                "summary",
                xmlelement(
                    "ncaName",
                    m.nca_name
                ),
                xmlelement(
                    "reportType",
                    m.report_type
                ),
                xmlelement(
                    "reportDate",
                    m.report_date
                ),   -- DATE
                xmlelement(
                    "mfrInternalNo",
                    m.fsca_mfr_internal_num
                ),
                xmlelement(
                    "ncaReportNo",
                    m.nca_ref_num
                ),
                    case
                        when m.fsca_incidence_ref_num is not null then
                            xmlelement(
                                "ncaIncidenceReportNo",
                                m.fsca_incidence_ref_num
                            )
                        else
                            null
                    end,
                    case
                        when m.fsca_nca_coordinating is not null then
                            xmlelement(
                                "ncaCoordinating",
                                m.fsca_nca_coordinating
                            )
                        else
                            null
                    end
            )
        into v_result
        from
            mir_admin_info m
        where
            m.mir_admin_info_id = p_admin_info_id;

        return v_result;
    exception
        when no_data_found then
         --LOG_WARN ('GET_ADMIN_INFO', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            return null;
        when others then
         -- Log Error
            log_error('GET_ADMIN_INFO',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_admin_info;

   -- Get MIR Device Info / Device NB ID Num1 section
    function get_dev_nb_id_num1 (
        p_device_info_id in number
    ) return xmltype is
        v_nb_id_num varchar2(50 char);
        v_result    xmltype;
    begin
        log_debug('GET_DEV_NB_ID_NUM1',
                  'BEGIN, for p_Device_Info_ID=' || to_char(p_device_info_id));

      -- Get the 1st ID Num Val (nbIdNum)
      -- MIR_DEV_NB_ID_NUM
        select
            nb_id_num_value
        into v_nb_id_num
        from
            (
                select
                    nb_id_num_value,
                    row_number()
                    over(partition by mir_device_info_id
                         order by
                             mir_dev_nb_id_num_id
                    ) rn
                from
                    mir_dev_nb_id_num m
                where
                    m.mir_device_info_id = p_device_info_id
            )
        where
            rn = 1;

      -- Wrap value in tag
        select
            xmlelement(
                "nbIdNum",
                v_nb_id_num
            )
        into v_result
        from
            dual;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEV_NB_ID_NUM1',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_dev_nb_id_num1;

   -- Get MIR Device Info / distribution EEA countries - distributionEEA
    function get_dev_distribution_eea_list (
        p_device_info_id in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_DEV_DISTRIBUTION_EEA_LIST',
                  'BEGIN, for p_Device_Info_ID=' || to_char(p_device_info_id));

      -- MIR_DEV_DISTRIB_COUNTRY
        select
            xmlagg(xmlelement(
                "distributionEEA",
                src.country_value
            ))
        into v_result
        from
            (
                select
                    m.country_value
                from
                    mir_dev_distrib_country m
                where
                        m.mir_device_info_id = p_device_info_id
                    and m.country_region_type_id = k_crt_inside_eea
                order by
                    m.mir_dev_distrib_country_id
            ) src;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEV_DISTRIBUTION_EEA_LIST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_dev_distribution_eea_list;

   -- Get MIR Device Info / distribution EEA countries - distributionEUCandidates   -- FSCA:  Changed
    function get_dev_distribution_eu_candidates_list (
        p_device_info_id in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_DEV_DISTRIBUTION_EU_CANDIDATES_LIST',
                  'BEGIN, for p_Device_Info_ID=' || to_char(p_device_info_id));

      -- MIR_DEV_DISTRIB_COUNTRY
        select
            xmlagg(xmlelement(
                "distributionEUCandidates",
                m.country_value
            ))
        into v_result
        from
            mir_dev_distrib_country m
        where
                m.mir_device_info_id = p_device_info_id
            and m.country_region_type_id = k_crt_fsca_eu_candidate;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEV_DISTRIBUTION_EU_CANDIDATES_LIST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_dev_distribution_eu_candidates_list;

   -- Get MIR Device Info / distribution_all - distribution_all
    function get_dev_distribution_all_list (
        p_device_info_id in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_DEV_DISTRIBUTION_ALL_LIST',
                  'BEGIN, for p_Device_Info_ID=' || to_char(p_device_info_id));

      -- MIR_DEV_DISTRIB_COUNTRY
        select
            xmlagg(xmlelement(
                "distribution_all",
                k_distrib_all_stupid_flag
            ))
        into v_result
        from
            mir_device_info_distrib m
        where
                m.mir_device_info_id = p_device_info_id
            and m.distrib_all_countries_flag = k_yes;   -- Needed on MIR_DEVICE_INFO_DISTRIB because two lists are combined in one table
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEV_DISTRIBUTION_ALL_LIST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_dev_distribution_all_list;

   -- Get MIR Device Info / distributionOutsideEU - distributionOutsideEU
    function get_dev_distribution_outside_eu_list (
        p_device_info_id in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_DEV_DISTRIBUTION_OUTSIDE_EU_LIST',
                  'BEGIN, for p_Device_Info_ID=' || to_char(p_device_info_id));

      -- MIR_DEV_DISTRIB_COUNTRY
        select
            xmlagg(xmlelement(
                "distributionOutsideEU",
                m.distrib_outside_eu
            ))
        into v_result
        from
            mir_device_info_distrib m
        where
                m.mir_device_info_id = p_device_info_id
            and m.distrib_outside_eu is not null;   -- Needed on MIR_DEVICE_INFO_DISTRIB because two lists are combined in one table
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEV_DISTRIBUTION_OUTSIDE_EU_LIST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_dev_distribution_outside_eu_list;

   -- Get MIR Device Info section
    function get_device_info (
        p_device_info_id in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_DEVICE_INFO',
                  'BEGIN, for p_Device_Info_ID=' || to_char(p_device_info_id));

      -- MIR_DEVICE_INFO
        select
            xmlelement(
                "deviceDetails",
                xmlelement(
                    "deviceClass",
                    m.dev_class
                ),
                    case
                        when m.nomenclature_system is not null then
                            xmlelement(
                                "nomenclatureSystem",
                                m.nomenclature_system
                            )
                        else
                            null
                    end,
                    case
                        when m.nomenclature_code is not null then
                            xmlelement(
                                "nomenclatureCode",
                                m.nomenclature_code
                            )
                        else
                            null
                    end,
                    case
                        when m.nomenclature_code_text is not null then
                            xmlelement(
                                "nomenclatureCodeDefinedInText",
                                m.nomenclature_code_text
                            )
                        else
                            null
                    end,   -- FSCA: Added
                xmlelement(
                    "brandName",
                    m.trademark_name
                ),
                    case
                        when m.model_num is not null then
                            xmlelement(
                                "modelNum",
                                m.model_num
                            )
                        else
                            null
                    end,
                    case
                        when m.serial_num is not null then
                            xmlelement(
                                "serialNum",
                                m.serial_num
                            )
                        else
                            null
                    end,
                    case
                        when m.lot_batch_num is not null then
                            xmlelement(
                                "batchNum",
                                m.lot_batch_num
                            )
                        else
                            null
                    end,
                    case
                        when m.catalog_ref_num is not null then
                            xmlelement(
                                "catalogNum",
                                m.catalog_ref_num
                            )
                        else
                            null
                    end,
                    case
                        when m.dev_software_ver is not null then
                            xmlelement(
                                "deviceSoftwareVer",
                                m.dev_software_ver
                            )
                        else
                            null
                    end,
                    case
                        when m.dev_mfr_date is not null then
                            xmlelement(
                                "devicemfrDate",
                                m.dev_mfr_date
                            )
                        else
                            null
                    end,
                    case
                        when m.dev_expiry_date is not null then
                            xmlelement(
                                "deviceExpiryDate",
                                m.dev_expiry_date
                            )
                        else
                            null
                    end,
                    case
                        when m.dev_accessories is not null then
                            xmlelement(
                                "deviceAccessories",
                                m.dev_accessories
                            )
                        else
                            null
                    end,
                    case
                        when m.mir_device_info_id is not null then
                            get_dev_nb_id_num1(m.mir_device_info_id)
                        else
                            null
                    end   -- nbIdNum - there is no nbIdNumLI element!   -- FSCA: nbIdNum - 1 instance only
            )
        into v_result
        from
            mir_device_info m
        where
            m.mir_device_info_id = p_device_info_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEVICE_INFO',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_device_info;

   -- Get MIR Incident Info / Initial Reporter Info
    function get_fsca (
        p_fsca_id in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_FSCA', 'BEGIN p_FSCA_ID=' || p_fsca_id);

      -- MIR_FSCA
        select
            xmlelement(
                "fscaDesc",
                xmlelement(
                    "fscaBackground",
                    f.background
                ),
                xmlelement(
                    "fscaDescription",
                    f.description
                ),
                    case
                        when f.advice is not null then
                            xmlelement(
                                "fscaAdvice",
                                f.advice
                            )
                        else
                            null
                    end,
                xmlelement(
                    "fscaProgress",
                    f.progress
                ),
                xmlelement(
                    "fscaTimeSchedule",
                    f.time_schedule
                ),
                    case
                        when f.att_fsn_english_flag is not null then
                            xmlelement(
                                "fscaAttachmentFSNEnglish",
                                f.att_fsn_english_flag
                            )
                        else
                            null
                    end,   -- Numeric already 0/1
                    case
                        when f.att_fsn_nat_flag is not null then
                            xmlelement(
                                "fscaAttachmentFSNNational",
                                f.att_fsn_nat_flag
                            )
                        else
                            null
                    end,   -- Numeric already 0/1
                    case
                        when f.att_fsn_other_flag is not null then
                            xmlelement(
                                "fscaAttachmentFSNOther",
                                f.att_fsn_other_flag
                            )
                        else
                            null
                    end,   -- Numeric already 0/1
                    case
                        when f.att_fsn_other_text is not null then
                            xmlelement(
                                "fscaAttachmentOther",
                                f.att_fsn_other_text
                            )
                        else
                            null
                    end,
                    case
                        when f.att_status is not null then
                            xmlelement(
                                "fscaAttachmentStatus",
                                f.att_status
                            )
                        else
                            null
                    end,
                    case
                        when f.comments is not null then
                            xmlelement(
                                "fscaComments",
                                f.comments
                            )
                        else
                            null
                    end
            )
        into v_result
        from
            mir_fsca f
        where
            f.mir_fsca_id = p_fsca_id;

        log_debug('GET_FSCA', 'END');
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_FSCA',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_fsca;

   -- Get MIR Incident Info / Initial Reporter Info
    function get_fsca_distribution (
        p_device_info_id in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_FSCA_DISTRIBUTION', 'BEGIN p_Device_Info_ID=' || p_device_info_id);

      -- MIR_DEVICE_INFO
        select
            xmlelement(
                "fscaDistribution",
                get_dev_distribution_eea_list(m.mir_device_info_id),             -- distributionEEA - repeatable in MIR + FSCA
                get_dev_distribution_eu_candidates_list(m.mir_device_info_id),   -- distributionEUCandidates - repeatable in MIR + FSCA, but named differently in MIR ("otherCountriesLI")
                get_dev_distribution_all_list(m.mir_device_info_id),             -- distribution_all - repeatable in FSCA
                get_dev_distribution_outside_eu_list(m.mir_device_info_id)       -- distributionOutsideEU - repeatable in FSCA
            )
        into v_result
        from
            mir_device_info m
        where
            mir_device_info_id = p_device_info_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_FSCA_DISTRIBUTION',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_fsca_distribution;

    function get_custom_tags_xml_by_pk (
        p_mir_incident_id in number
    ) return xmltype is
        v_result xmltype;
    begin

      --INSERT INTO HALO.GOM_MASTER_METADATA
      --   (ID, MASTER_ID, CREATE_TIME, DATAELEMENT_ID, DATAELEMENT_NAME, SCORE, SCORE_TYPE, MASTER_REVISION, DATAELEMENT_VALUE)
      -- VALUES
      --   (3504, 5383064, TO_TIMESTAMP('2021/12/08 14:38:09.853307','YYYY/MM/DD HH24:MI:SS.FF'), 145790, 'P242_UDI_DI', 0, 2, 1, 'Missing');

      ----XMLElement("imdrfCodeChoice1", v_code_choice_value)
      --XMLElement(EVALNAME v_tag_name, v_code_choice_value)

        select
            xmlelement(
                "custom",
                xmlagg(xmlelement(
                    evalname dataelement_name,
                dataelement_value
                ))
            )
        into v_result
        from
            (
                select
                    gmm.dataelement_name,
                    to_char(gmm.dataelement_value) as dataelement_value
                from
                         mir_incident i
                    join gom_master_metadata gmm on i.master_id = gmm.master_id
                                                    and i.revision = gmm.master_revision
                where
                        i.mir_incident_id = p_mir_incident_id
                    and gmm.score = 0
                    and gmm.score_type = 2
                    and dbms_lob.getlength(gmm.dataelement_value) <= 3900
         -- Add MasterID as <haloUniqueID>
                union all
                select
                    'haloUniqueID'        dataelement_name,
                    to_char(i2.master_id) dataelement_value
                from
                    mir_incident i2
                where
                    i2.mir_incident_id = p_mir_incident_id
            );

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_CUSTOM_TAGS_XML_BY_PK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return null;
    end get_custom_tags_xml_by_pk;

   -- Get a MIR Incident Report XML from a MIR Incident ID (PK)
    function get_mir_fsca_incident (
        p_mir_incident_id in number
    ) return xmltype is
        v_custom xmltype;
        v_result xmltype;
    begin
        log_debug('GET_MIR_FSCA_INCIDENT', 'BEGIN p_MIR_Incident_ID=' || p_mir_incident_id);

      -- Get custom tags
        v_custom := get_custom_tags_xml_by_pk(p_mir_incident_id);

      -- MIR_INCIDENT for FSCA
        select
            xmlelement(
                "fsca",   -- FSCA: Changed
                xmlattributes(
                    m.version as "version",
                    m.created_date as "sCreateTimeStamp",
                    m.form_language as "sFormLanguage"
                ),
                get_admin_info(m.mir_admin_info_id),   -- FSCA: "summary"
                get_contact_info(m.mir_admin_info_id),   -- FSCA: "contact_info" is directly under fsca
                get_device_info(m.mir_device_info_id),   -- FSCA: "deviceDetails"
                get_fsca(m.mir_fsca_id),   -- FSCA: Added "fscaDesc"
                get_fsca_distribution(m.mir_device_info_id),   -- FSCA: Added "fscaDistribution"
                v_custom
            )
        into v_result
        from
            mir_incident m
        where
            m.mir_incident_id = p_mir_incident_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MIR_FSCA_INCIDENT',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mir_fsca_incident;

   -- Get a MIR Incident Report XML from a GOM Process Master_ID and a Revision ID
    function get_mir_fsca_incident (
        p_mir_master_id in number,
        p_mir_revision  in number
    ) return xmltype is
        v_mir_incident_id number;
        v_result          xmltype;
    begin
        log_debug('GET_MIR_FSCA_INCIDENT', 'BEGIN GET_MIR_FSCA_INCIDENT='
                                           || p_mir_master_id
                                           || ', p_MIR_Revision='
                                           || p_mir_revision);

      -- MIR_INCIDENT
        select
            mir_incident_id
        into v_mir_incident_id
        from
            mir_incident m
        where
                master_id = p_mir_master_id
            and revision = p_mir_revision;

        v_result := get_mir_fsca_incident(v_mir_incident_id);
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MIR_FSCA_INCIDENT',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mir_fsca_incident;

end mir_fsca_export_xml;
/

