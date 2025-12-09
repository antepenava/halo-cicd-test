-- liquibase formatted sql
-- changeset HALO:1764324777784 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\mir_export_xml.sql
-- sqlcl_snapshot src/database/halo/package_bodies/mir_export_xml.sql:null:a3c4e487a2e3f0339c827d61745b651956ecdd62:create

create or replace package body halo.mir_export_xml as
/******************************************************************************
   NAME:       MIR_EXPORT_XML
   PURPOSE:    Export of MIRs in XML format
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   3.10       2025/02/06  LS         26. CUST-1337: Added "udiIssueEntity"
   3.09       2024/12/23  LS         25. CUST-1329: Added "UKABIdNum" and "UKABCertNum"
   3.08       2024/10/21  LM         24. CUST-1138: Added specific behaviour for some XMLElements when k_MIR_Flavor_only_incident
   3.07       2024/09/24  LM         23. HLP-3305: Added k_MIR_Flavor_only_incident for generating XML without master id and revision as top elements
   3.06       2024/07/29  GK         23. Changed the GET_CUSTOM_TAGS_XML_BY_PK function after changing the DATAELEMENT_VALUE column from VARCHAR2 to CLOB
   3.05       2024/01/16  VK         22. HLP-7271: Added master_id and revision to GET_HALO_MIR_MSG_BY_PK function
   3.04       2023/07/04  lomaxd     21. HLP-5391: Obfuscation config table name changed from 'MIR_REPORTER_DETAILS' to 'MIR_INITIAL_REPORTER_INFO/MIR_REPORTER_DETAILS'.
   3.03       2023/03/08  lomaxd     20. HLP-4125: Fix for recursive loop mishap.
   3.02       2023/02/14  lomaxd     19. HLP-3482: Added ordering of GMDN CT values
   3.01       2023/01/30  lomaxd     18. HLP-2806: Tests/check all Obfuscation scenarios are covered.
   3.0        2023/01/26  lomaxd     17. HLP-2806: Obfuscation of Personally Identifyable Information (PII) required.
   2.94       2022/10/31  lomaxd     16. Omit statusReporter for MHRA Patient HCP format; it became optional
   2.93       2022/10/13  lomaxd     15. Fix export of MIR_CONTACT_INFO_REPORTER to only generate a block if a record exists.
   2.92       2022/10/13  lomaxd     14. HLP-1966: Fixed number to YNU flag conversion for new fields breastCapsulectomy + informMDSO.
   2.91       2022/10/13  lomaxd     13. HLP-1966: Changed <incident> root tag header, added Schema attributes to reference PatientHCP XSD.
   2.9        2022/10/05  lomaxd     12. Device coding: Output override fields from MIR_DEVICE_INFO for MHRA
   2.8        2022/09/22  lomaxd     11. HLP-2324: Patient HCP 1.6.1 + 1.6.2 field extensions for MHRA
   2.7        2022/09/02  lomaxd     10. HLP-1999: Fix tags which should only be output in Patient HCP 
   2.6        2022/08/23  lomaxd     9. HLP-1999: Dont output CUSTOM_TAGS + GMDN_CT_CODES for Patient HCP or MIR. 
   2.5        2022/08/11  lomaxd     8. HLP-1999: Created overloads to make Flavour switch optional, to avoid breaking integrations. 
   2.4        2022/08/11  lomaxd     8. Removed MASTER_ID + REVISION from MIR_DEVICE_INFO_GMDN_CTS
   2.3        2022/08/10  lomaxd     7. HLP-1999: Added Flavour switch and set mandatoryness of fields throughout for FinalRep 7.2.1. vs. Patient HCP 1.6.  (Suppress tags when optional and value is null).
   2.2        2022/07/28  lomaxd     6. Bugfix: Get ALLOW_CONTACT_FLAG from MIR_INITIAL_REPORTER_INFO, not MIR_REPORTER_DETAILS 
   2.1        2022/05/13  lomaxd     5. Add MasterID as <haloUniqueID> under <custom>
   2.0        2021/04/07  lomaxd     4. Tested import all vs. export all against schema.  Fixed validated version.
   1.2        2022/03/10  lomaxd     3. Added Patient HCP 1.6 fields
   1.1        2021/10/29  lomaxd     2. Added get from list of Master IDs, and changed to use Master ID like ICSR does.
   1.0        2021/08/12  lomaxd     1. Created this package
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

    function get_flag_ynu_code (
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
    end get_flag_ynu_code;

    function get_flag_yn_code (
        p_value in integer
    ) return varchar2
        deterministic
    is
        v_result varchar2(2000 char) := null;   -- Default to NULL
    begin
      -- Check for No/False
        case p_value
            when k_no then
                v_result := 'No';
            when k_yes then
                v_result := 'Yes';
            else
                null;
        end case;

        return v_result;
    end get_flag_yn_code;

    function obfuscate (
        p_table_name     in varchar2,
        p_column_name    in varchar2,
        p_data           in varchar2,
        p_obfuscate_mode in number,
        p_privacy_flag   in number
    ) return varchar2 is

        v_count            number;
        v_obfuscation_type varchar2(200 char);
        v_mask             varchar2(200 char);
        v_mask_num         varchar2(200 char);
    begin
        log_debug('OBFUSCATE', 'BEGIN, for p_Table_Name='
                               || p_table_name
                               || ', p_Column_Name='
                               || p_column_name
                               || ', p_Data='
                               || p_data
                               || ', p_Obfuscate_Mode='
                               || p_obfuscate_mode
                               || ', p_Privacy_Flag='
                               || p_privacy_flag);
      --   -- Obfuscate flags
      --   k_Obfuscate_default_privacy    CONSTANT INTEGER := NULL;   -- Not set by sender.  Depends on Privacy flag in data.
      --   k_Obfuscate_never              CONSTANT INTEGER := 0;      -- Caller wants it clear-text
      --   k_Obfuscate_always             CONSTANT INTEGER := 1;      -- Caller wants it obfuscated

      -- SCENARIOS:
      -- Scenario  Mode  Privacy?  In Data Elements   Obfuscate?   Covered?
      -- #900     Auto   0         0                  No           Y
      -- #901     Auto   0         1                  No           N
      -- #910     Auto   1         0                  No           Y
      -- #911     Auto   1         1                  Yes          Y
      -- #000     0      0         0                  No           Y
      -- #001     0      0         1                  No           Y
      -- #010     0      1         0                  No           Y
      -- #011     0      1         1                  No           Y
      -- #100     1      0         0                  No           Y
      -- #101     1      0         1                  No           Y
      -- #110     1      1         0                  No           Y
      -- #111     1      1         1                  Yes          Y

      -- Skip immediately if table or column or data are empty
        if ( p_table_name is null )
        or ( p_column_name is null )
        or ( p_data is null )
        or ( p_privacy_flag is null ) then
            log_debug('OBFUSCATE', 'Some parameter(s) are NULL - No obfuscation, returning: ' || p_data);
            return p_data;
        end if;

      -- Skip immediately if no obfuscation required (Scenarios #000, #001, #010, #011)
        if p_obfuscate_mode = k_obfuscate_never then
            log_debug('OBFUSCATE', 'Mode: Never Obfuscate, returning: ' || p_data);
            return p_data;
        end if;

      -- Skip immediately if privacy not required (consent given for record) (Scenarios #900, #901)
        if
            ( p_obfuscate_mode is null )
            and ( p_privacy_flag = k_no )
        then
            log_debug('OBFUSCATE', 'Consent given, no obfuscation, returning: ' || p_data);
            return p_data;
        end if;

      -- Default - check flag, unless always obfuscate was requested (Scenarios #900, #901, #000, #001, #100, #101)
        if p_privacy_flag = k_no then
            log_debug('OBFUSCATE', 'Mode: Privacy flag is not set, returning: ' || p_data);
            return p_data;
        end if;

      -- Check if the field should be obfuscated according to "Hide this field?" setting against the Data Element (NUMVAL2 = 2 = Hide PII)
        select
            count(1)
        into v_count
        from
            gom_lv
        where
                lv_refid = 103
            and upper(lv_charval5) = p_table_name
            and upper(lv_charval6) = p_column_name
            and lv_numval2 = 2;

        if v_count > 0 then
         -- Get Obfuscation type from Global Config (Scenario #911, #111)
            v_obfuscation_type :=
                case upper(global_config.get_value(
                    p_parameter => 'Obfuscation',
                    p_key       => 'Obfuscation Mode'
                ))
                    when 'CHAR'      then
                        'CHAR'
                    when 'CHARACTER' then
                        'CHAR'
                    when 'WORD'      then
                        'WORD'
                    else
                        'SMART'
                end;

            log_debug('OBFUSCATE',
                      'Found '
                      || to_char(v_count)
                      || ' data elements which should be obfuscated.  Obfuscation Type is set to: '
                      || v_obfuscation_type);

         -- Finally obfuscate.  Would you like good, bad or ugly?
            case v_obfuscation_type
                when 'CHAR' then
               -- Substitute Characters
                    v_mask := nvl(
                        global_config.get_value(
                            p_parameter => 'Obfuscation',
                            p_key       => 'Obfuscation Char'
                        ),
                        'X'
                    );

                    v_mask_num := nvl(
                        global_config.get_value(
                            p_parameter => 'Obfuscation',
                            p_key       => 'Obfuscation Number'
                        ),
                        '9'
                    );

                    log_debug('OBFUSCATE', 'Obfuscating in single character mode, with Alpha Mask='
                                           || v_mask
                                           || ', Number Mask='
                                           || v_mask_num);
                    return halo_db_util.obfuscate_chr(
                        p_input    => p_data,
                        p_chr_mask => v_mask,
                        p_num_mask => v_mask_num
                    );

                when 'WORD' then
               -- Substitute for a single word
               -- Of course they wanted ugly!
                    v_mask := nvl(
                        global_config.get_value(
                            p_parameter => 'Obfuscation',
                            p_key       => 'Obfuscation Word'
                        ),
                        'PRIVACY'
                    );

                    log_debug('OBFUSCATE', 'Obfuscating in word mode, with Mask=' || v_mask);
                    return halo_db_util.obfuscate_word(
                        p_input   => p_data,
                        p_keyword => v_mask
                    );
                else
               -- Use nice smart method by default
                    log_debug('OBFUSCATE', 'Obfuscating in Smart mode (good choice)');
                    return halo_db_util.obfuscate(p_data);
            end case;

        else
         -- Don't obfuscate (Scenarios #900, #910, #000, #010, #100, #110)
            log_debug('OBFUSCATE', 'No matching data element found for p_Table_Name='
                                   || p_table_name
                                   || ', p_Column_Name='
                                   || p_column_name);
            return p_data;
        end if;

    exception
        when others then
         -- Log Error
            log_error('OBFUSCATE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return 'ERROR';   -- Prevent leaks!
    end obfuscate;

   -- *************************************************** MAIN CODE ***************************************************
      
   -- Get MIR Admin Info / Contact Info / * / Reporter Details section
    function get_reporter_details (
        p_reporter_details_id in number,
        p_flavour             in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_REPORTER_DETAILS', 'BEGIN, for p_Reporter_Details_ID=' || p_reporter_details_id);

      -- MIR_REPORTER_DETAILS
        select
            xmlelement(
                "reporterDetails",
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.org_name is not null then
                            xmlelement(
                                "reporterOrgName",
                                m.org_name
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
            --XMLElement("mfrSRN", M.SINGLE_REG_NUM),
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.contact_first_name is not null then
                            xmlelement(
                                "reporterContactPersonFirstName",
                                m.contact_first_name
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.contact_last_name is not null then
                            xmlelement(
                                "reporterContactPersonSecondName",
                                m.contact_last_name
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when m.address is not null then
                            xmlelement(
                                "reporterOrgAddress",
                                m.address
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.street is not null then
                            xmlelement(
                                "reporterOrgStreet",
                                m.street
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.street_num is not null then
                            xmlelement(
                                "reporterOrgStreetNum",
                                m.street_num
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.city is not null then
                            xmlelement(
                                "reporterOrgCity",
                                m.city
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.country is not null then
                            xmlelement(
                                "reporterOrgCountry",
                                m.country
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.po_box is not null then
                            xmlelement(
                                "reporterOrgPOBox",
                                m.po_box
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.postcode is not null then
                            xmlelement(
                                "reporterOrgPostcode",
                                m.postcode
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.phone is not null then
                            xmlelement(
                                "reporterOrgPhone",
                                m.phone
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.email_address is not null then
                            xmlelement(
                                "reporterOrgEmailAddress",
                                m.email_address
                            )
                        else
                            null
                    end   -- Always output for Std, but for Patient HCP only output if not null
            --XMLElement("allowContact", GET_FLAG_YN_CODE(M.ALLOW_CONTACT_FLAG))   -- Patient HCP 1.6 Initial Reporter (healthcare_facility_infoT) only
            )
        into v_result
        from
            mir_reporter_details m
        where
            m.mir_reporter_details_id = p_reporter_details_id;

        return v_result;
    exception
        when no_data_found then
         -- If Reporter Details ID is NULL or invalid, we want to return NULL and skip the block from the output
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
        p_reporter_details_id in number,
        p_flavour             in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_MFR_DETAILS',
                  'BEGIN, for p_Reporter_Details_ID=' || to_char(p_reporter_details_id));

      -- MIR_REPORTER_DETAILS
        select
            xmlelement(
                "mfrDetails",
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.org_name is not null then
                            xmlelement(
                                "mfrName",
                                m.org_name
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when m.single_reg_num is not null then
                            xmlelement(
                                "mfrSRN",
                                m.single_reg_num
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.contact_first_name is not null then
                            xmlelement(
                                "mfrContactPersonFirstName",
                                m.contact_first_name
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.contact_last_name is not null then
                            xmlelement(
                                "mfrContactPersonSecondName",
                                m.contact_last_name
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when m.address is not null then
                            xmlelement(
                                "mfrAddress",
                                m.address
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.street is not null then
                            xmlelement(
                                "mfrOrgStreet",
                                m.street
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.street_num is not null then
                            xmlelement(
                                "mfrOrgStreetNum",
                                m.street_num
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.city is not null then
                            xmlelement(
                                "mfrCity",
                                m.city
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.country is not null then
                            xmlelement(
                                "mfrCountry",
                                m.country
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when m.po_box is not null then
                            xmlelement(
                                "mfrOrgPOBox",
                                m.po_box
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.postcode is not null then
                            xmlelement(
                                "mfrPostcode",
                                m.postcode
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.phone is not null then
                            xmlelement(
                                "mfrPhone",
                                m.phone
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.email_address is not null then
                            xmlelement(
                                "mfrEmailAddress",
                                m.email_address
                            )
                        else
                            null
                    end   -- Always output for Std, but for Patient HCP only output if not null
            --XMLElement("allowContact", GET_FLAG_YN_CODE(M.ALLOW_CONTACT_FLAG))   -- Patient HCP 1.6  Initial Reporter (healthcare_facility_infoT) only
            )
        into v_result
        from
            mir_reporter_details m
        where
            m.mir_reporter_details_id = p_reporter_details_id;

        return v_result;
    exception
        when no_data_found then
         -- If Reporter Details ID is NULL or invalid, we want to return NULL and skip the block from the output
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
        p_reporter_details_id in number,
        p_flavour             in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_AR_DETAILS',
                  'BEGIN, for p_Reporter_Details_ID=' || to_char(p_reporter_details_id));

      -- MIR_REPORTER_DETAILS
        select
            xmlelement(
                "arDetails",
                    case
                        when m.org_name is not null then
                            xmlelement(
                                "ARName",
                                m.org_name
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.single_reg_num is not null then
                            xmlelement(
                                arsrn,
                                m.single_reg_num
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.contact_first_name is not null then
                            xmlelement(
                                "ARContactPersonFirstName",
                                m.contact_first_name
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.contact_last_name is not null then
                            xmlelement(
                                "ARContactPersonSecondName",
                                m.contact_last_name
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.address is not null then
                            xmlelement(
                                "ARAddress",
                                m.address
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.street is not null then
                            xmlelement(
                                "ARStreet",
                                m.street
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.street_num is not null then
                            xmlelement(
                                "ARStreetNum",
                                m.street_num
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.city is not null then
                            xmlelement(
                                "ARCity",
                                m.city
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.country is not null then
                            xmlelement(
                                "ARCountry",
                                m.country
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.po_box is not null then
                            xmlelement(
                                "ARPOBox",
                                m.po_box
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.postcode is not null then
                            xmlelement(
                                "ARPostCode",
                                m.postcode
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.phone is not null then
                            xmlelement(
                                "ARPhone",
                                m.phone
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.email_address is not null then
                            xmlelement(
                                "AREmailAddress",
                                m.email_address
                            )
                        else
                            null
                    end   -- Optional in both Std + Patient HCP
            --XMLElement("allowContact", GET_FLAG_YN_CODE(M.ALLOW_CONTACT_FLAG))   -- Patient HCP 1.6  Initial Reporter (healthcare_facility_infoT) only
            )
        into v_result
        from
            mir_reporter_details m
        where
            m.mir_reporter_details_id = p_reporter_details_id;

        return v_result;
    exception
        when no_data_found then
         -- If Reporter Details ID is NULL or invalid, we want to return NULL and skip the block from the output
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
    function get_contact_info (
        p_admin_info_id in number,
        p_flavour       in number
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

      -- Get the 3 Contact Info IDs
        select
         -- Validate them by joining to MIR_CONTACT_INFO_REPORTER
            cir_mfr.mir_contact_info_reporter_id   mir_contact_info_rep_mfr_id,
            cir_ar.mir_contact_info_reporter_id    mir_contact_info_rep_ar_id,
            cir_other.mir_contact_info_reporter_id mir_contact_info_rep_other_id
        into
            v_mfr_ci_id,
            v_ar_ci_id,
            v_other_ci_id
        from
            mir_admin_info            a
            left join mir_contact_info_reporter cir_mfr on a.mir_contact_info_rep_mfr_id = cir_mfr.mir_contact_info_reporter_id
            left join mir_contact_info_reporter cir_ar on a.mir_contact_info_rep_ar_id = cir_ar.mir_contact_info_reporter_id
            left join mir_contact_info_reporter cir_other on a.mir_contact_info_rep_other_id = cir_other.mir_contact_info_reporter_id
        where
            mir_admin_info_id = p_admin_info_id;
         
      -- MIR_CONTACT_INFO_REPORTER
        if v_mfr_ci_id is not null then
            select
                xmlelement(
                    "reporterMfr",
                        case p_flavour
                            when k_mir_flavor_patient_hcp then
                                null
                            else
                                xmlelement(
                                    "statusReporter",
                                    m.status_reporter
                                )
                        end,   -- Omit statusReporter for MHRA Patient HCP format; it became optional
                    get_reporter_details(m.mir_contact_info_other_rep_details_id, p_flavour),
                    get_mfr_details(m.mir_contact_info_mfr_rep_details_id, p_flavour),
                    get_ar_details(m.mir_contact_info_auth_rep_details_id, p_flavour),
                    xmlelement(
                        "reporterOtherText",
                        m.other_reporter_type_text
                    )
                )
            into v_mfr_xml
            from
                mir_contact_info_reporter m
            where
                m.mir_contact_info_reporter_id = v_mfr_ci_id;

        end if;

        if v_ar_ci_id is not null then
            select
                case
                    when m.mir_reporter_details_type_id = 5 then
                        xmlelement(
                            "reporterUKRP",
                                case p_flavour
                                    when k_mir_flavor_patient_hcp then
                                        null
                                    else
                                        xmlelement(
                                            "statusReporter",
                                            m.status_reporter
                                        )
                                end,   -- Omit statusReporter for MHRA Patient HCP format; it became optional
                            get_reporter_details(m.mir_contact_info_other_rep_details_id, p_flavour),
                            get_mfr_details(m.mir_contact_info_mfr_rep_details_id, p_flavour),
                            get_ar_details(m.mir_contact_info_auth_rep_details_id, p_flavour)
               --XMLElement("reporterOtherText", M.OTHER_REPORTER_TYPE_TEXT)   -- Not present under reporterAR
                        )
                    else
                        xmlelement(
                            "reporterAR",
                                case p_flavour
                                    when k_mir_flavor_patient_hcp then
                                        null
                                    else
                                        xmlelement(
                                            "statusReporter",
                                            m.status_reporter
                                        )
                                end,   -- Omit statusReporter for MHRA Patient HCP format; it became optional
                            get_reporter_details(m.mir_contact_info_other_rep_details_id, p_flavour),
                            get_mfr_details(m.mir_contact_info_mfr_rep_details_id, p_flavour),
                            get_ar_details(m.mir_contact_info_auth_rep_details_id, p_flavour)
               --XMLElement("reporterOtherText", M.OTHER_REPORTER_TYPE_TEXT)   -- Not present under reporterAR
                        )
                end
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
                        case p_flavour
                            when k_mir_flavor_patient_hcp then
                                null
                            else
                                xmlelement(
                                    "statusReporter",
                                    m.status_reporter
                                )
                        end,   -- Omit statusReporter for MHRA Patient HCP format; it became optional
                    get_reporter_details(m.mir_contact_info_other_rep_details_id, p_flavour),
                    get_mfr_details(m.mir_contact_info_mfr_rep_details_id, p_flavour),
                    get_ar_details(m.mir_contact_info_auth_rep_details_id, p_flavour),
                    xmlelement(
                        "reporterOtherText",
                        m.other_reporter_type_text
                    )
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

   -- Get MIR Admin Info / NCA Ref Multi Dev LIs section
    function get_nca_ref_multi_dev_list (
        p_admin_info_id in number
    ) return xmltype is
        v_count  number := 0;
        v_result xmltype;
    begin
        log_debug('GET_NCA_REF_MULTI_DEV_LIST', 'p_Admin_Info_ID=' || p_admin_info_id);

      -- MIR_NCA_REF_MULTI_DEV
        select
            xmlagg(xmlelement(
                "ncaRefMultiDevLI",
                m.nca_ref_multi_dev_value
            )),
            count(1)
        into
            v_result,
            v_count
        from
            mir_nca_ref_multi_dev m
        where
            m.mir_admin_info_id = p_admin_info_id;

      -- Make no wrapper tag if there are no children
        if v_count = 0 then
            v_result := null;
        end if;
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_NCA_REF_MULTI_DEV_LIST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_nca_ref_multi_dev_list;

   -- Get MIR Admin Info / Eudamed Ref Multi Dev LIs section
    function get_eudamed_ref_multi_dev_list (
        p_admin_info_id in number
    ) return xmltype is
        v_count  number := 0;
        v_result xmltype;
    begin
        log_debug('GET_EUDAMED_REF_MULTI_DEV_LIST', 'p_Admin_Info_ID=' || p_admin_info_id);

      -- MIR_EUDAMED_REF_MULTI_DEV
        select
            xmlagg(xmlelement(
                "eudamedRefMultiDevLI",
                m.eudamed_ref_multi_dev_value
            )),
            count(1)
        into
            v_result,
            v_count
        from
            mir_eudamed_ref_multi_dev m
        where
            m.mir_admin_info_id = p_admin_info_id;

      -- Make no wrapper tag if there are no children
        if v_count = 0 then
            v_result := null;
        end if;
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_EUDAMED_REF_MULTI_DEV_LIST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_eudamed_ref_multi_dev_list;

   -- Get MIR Admin Info / Mfr Ref Multi Dev LIs section
    function get_mfr_ref_multi_dev_list (
        p_admin_info_id in number
    ) return xmltype is
        v_count  number := 0;
        v_result xmltype;
    begin
        log_debug('GET_MFR_REF_MULTI_DEV_LIST', 'p_Admin_Info_ID=' || p_admin_info_id);

      -- MIR_MFR_REF_MULTI_DEV
        select
            xmlagg(xmlelement(
                "mfrRefMultiDevLI",
                m.mfr_ref_multi_dev_value
            )),
            count(1)
        into
            v_result,
            v_count
        from
            mir_mfr_ref_multi_dev m
        where
            m.mir_admin_info_id = p_admin_info_id;

      -- Make no wrapper tag if there are no children
        if v_count = 0 then
            v_result := null;
        end if;
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MFR_REF_MULTI_DEV_LIST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mfr_ref_multi_dev_list;

   -- Get MIR Admin Info / NCA Ref FSCA LIs section
    function get_nca_ref_fsca_list (
        p_admin_info_id in number
    ) return xmltype is
        v_count  number := 0;
        v_result xmltype;
    begin
        log_debug('GET_NCA_REF_FSCA_LIST', 'p_Admin_Info_ID=' || p_admin_info_id);

      -- MIR_NCA_REF_FSCA
        select
            xmlagg(xmlelement(
                "ncaRefFSCALI",
                m.nca_ref_fsca_value
            )),
            count(1)
        into
            v_result,
            v_count
        from
            mir_nca_ref_fsca m
        where
            m.mir_admin_info_id = p_admin_info_id;

      -- Make no wrapper tag if there are no children
        if v_count = 0 then
            v_result := null;
        end if;
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_NCA_REF_FSCA_LIST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_nca_ref_fsca_list;

   -- Get MIR Admin Info / Eudamed Ref FSCA LIs section
    function get_eudamed_ref_fsca_list (
        p_admin_info_id in number
    ) return xmltype is
        v_count  number := 0;
        v_result xmltype;
    begin
        log_debug('GET_EUDAMED_REF_FSCA_LIST', 'p_Admin_Info_ID=' || p_admin_info_id);

      -- MIR_EUDAMED_REF_FSCA
        select
            xmlagg(xmlelement(
                "eudamedRefFSCALI",
                m.eudamed_ref_fsca_value
            )),
            count(1)
        into
            v_result,
            v_count
        from
            mir_eudamed_ref_fsca m
        where
            m.mir_admin_info_id = p_admin_info_id;

      -- Make no wrapper tag if there are no children
        if v_count = 0 then
            v_result := null;
        end if;
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_EUDAMED_REF_FSCA_LIST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_eudamed_ref_fsca_list;

   -- Get MIR Admin Info / Mfr Ref FSCA LIs section
    function get_mfr_ref_fsca_list (
        p_admin_info_id in number
    ) return xmltype is
        v_count  number;
        v_result xmltype;
    begin
        log_debug('GET_MFR_REF_FSCA_LIST', 'p_Admin_Info_ID=' || p_admin_info_id);

      -- MIR_MFR_REF_FSCA
        select
            xmlagg(xmlelement(
                "mfrRefFSCALI",
                m.mfr_ref_fsca_value
            )),
            count(1)
        into
            v_result,
            v_count
        from
            mir_mfr_ref_fsca m
        where
            m.mir_admin_info_id = p_admin_info_id;

      -- Make no wrapper tag if there are no children
        if v_count = 0 then
            v_result := null;
        end if;
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MFR_REF_FSCA_LIST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mfr_ref_fsca_list;

   -- Get MIR Admin Info / PSR LIs section
    function get_psr_list (
        p_admin_info_id in number
    ) return xmltype is
        v_count  number := 0;
        v_result xmltype;
    begin
        log_debug('GET_PSR_LIST', 'p_Admin_Info_ID=' || p_admin_info_id);

      -- MIR_PSR_ID
        select
            xmlagg(xmlelement(
                "psrIdLI",
                m.psrid_value
            )),
            count(1)
        into
            v_result,
            v_count
        from
            mir_psr_id m
        where
            m.mir_admin_info_id = p_admin_info_id;

      -- Make no wrapper tag if there are no children
        if v_count = 0 then
            v_result := null;
        end if;
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_PSR_LIST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_psr_list;

   -- Get MIR Admin Info / PMCFPMPF LIs section
    function get_pmcfpmpf_list (
        p_admin_info_id in number
    ) return xmltype is
        v_count  number := 0;
        v_result xmltype;
    begin
        log_debug('GET_PMCFPMPF_LIST', 'p_Admin_Info_ID=' || p_admin_info_id);

      -- MIR_PMCFPMPF_ID
        select
            xmlagg(xmlelement(
                "pmcfpmpfIdLI",
                m.pmcfpmpfid_value
            )),
            count(1)
        into
            v_result,
            v_count
        from
            mir_pmcfpmpf_id m
        where
            m.mir_admin_info_id = p_admin_info_id;

      -- Make no wrapper tag if there are no children
        if v_count = 0 then
            v_result := null;
        end if;
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_PMCFPMPF_LIST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_pmcfpmpf_list;

   -- Get MIR Admin Info section
    function get_admin_info (
        p_admin_info_id in number,
        p_flavour       in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ADMIN_INFO',
                  'BEGIN, for p_Admin_Info_ID=' || to_char(p_admin_info_id));

      -- MIR_ADMIN_INFO
        select
            xmlelement(
                "admin_info",
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.nca_name is not null then
                            xmlelement(
                                "ncaName",
                                m.nca_name
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when m.nca_eudamed_num is not null then
                            xmlelement(
                                "ncaEudamedNum",
                                m.nca_eudamed_num
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.nca_ref_num is not null then
                            xmlelement(
                                "ncaReportNo",
                                m.nca_ref_num
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when m.eudamed_ref_num is not null then
                            xmlelement(
                                "refNumEudamed",
                                m.eudamed_ref_num
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.report_date is not null then
                            xmlelement(
                                "reportDate",
                                m.report_date
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.adverse_event_date_from is not null then
                            xmlelement(
                                "adverseEventDateFrom",
                                m.adverse_event_date_from
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.adverse_event_date_to is not null then
                            xmlelement(
                                "adverseEventDateTo",
                                m.adverse_event_date_to
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.mfr_awareness_date is not null then
                            xmlelement(
                                "mfrAwarenessDate",
                                m.mfr_awareness_date
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.report_type is not null then
                            xmlelement(
                                "reportType",
                                m.report_type
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when m.report_next_date is not null then
                            xmlelement(
                                "reportNextDate",
                                m.report_next_date
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.event_classification is not null then
                            xmlelement(
                                "eventClassification",
                                m.event_classification
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
            --CASE WHEN M.MIR_CONTACT_INFO_REP_MFR_ID IS NOT NULL THEN GET_CONTACT_INFO(M.MIR_CONTACT_INFO_REP_MFR_ID, k_RD_TYPE_Mfr) ELSE NULL END,
            --CASE WHEN M.MIR_CONTACT_INFO_REP_AR_ID IS NOT NULL THEN GET_CONTACT_INFO(M.MIR_CONTACT_INFO_REP_AR_ID, k_RD_TYPE_AR) ELSE NULL END,
            --CASE WHEN M.MIR_CONTACT_INFO_REP_OTHER_ID IS NOT NULL THEN GET_CONTACT_INFO(M.MIR_CONTACT_INFO_REP_OTHER_ID, k_RD_TYPE_Other) ELSE NULL END,
                get_contact_info(p_admin_info_id, p_flavour),
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.mfr_ref_num is not null then
                            xmlelement(
                                "mfrRef",
                                m.mfr_ref_num
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null   -- Key field
                get_nca_ref_multi_dev_list(m.mir_admin_info_id),
                get_eudamed_ref_multi_dev_list(m.mir_admin_info_id),
                get_mfr_ref_multi_dev_list(m.mir_admin_info_id),
                get_nca_ref_fsca_list(m.mir_admin_info_id),
                get_eudamed_ref_fsca_list(m.mir_admin_info_id),
                get_mfr_ref_fsca_list(m.mir_admin_info_id),
                get_psr_list(m.mir_admin_info_id),
                get_pmcfpmpf_list(m.mir_admin_info_id)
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
        log_debug('GET_DEV_NB_ID_NUM1', 'p_Device_Info_ID=' || p_device_info_id);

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

      -- Wrap value in tag - only present if value is present
        if v_nb_id_num is not null then
            select
                xmlelement(
                    "nbIdNum",
                    v_nb_id_num
                )
            into v_result
            from
                dual;

        end if;

        return v_result;
    exception
        when no_data_found then
         --LOG_WARN ('GET_DEV_NB_ID_NUM1', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            return null;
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

   -- Get MIR Device Info / Device NB ID Num2 section
    function get_dev_nb_id_num2 (
        p_device_info_id in number
    ) return xmltype is
        v_nb_id_num varchar2(50 char);
        v_result    xmltype;
    begin
        log_debug('GET_DEV_NB_ID_NUM2', 'p_Device_Info_ID=' || p_device_info_id);

      -- Get the 2nd ID Num Val (nbIdNum2)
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
            rn = 2;

      -- Wrap value in tag
        if v_nb_id_num is not null then
            select
                xmlelement(
                    "nbIdNum2",
                    v_nb_id_num
                )
            into v_result
            from
                dual;

        end if;

        return v_result;
    exception
        when no_data_found then
         --LOG_WARN ('GET_DEV_NB_ID_NUM2', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            return null;
        when others then
         -- Log Error
            log_error('GET_DEV_NB_ID_NUM2',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_dev_nb_id_num2;
   
   -- Get MIR Device Info / UK Approved Body (UKAB) ID number(s)

    function get_dev_ukab_id_num (
        p_device_info_id in number
    ) return xmltype is
        v_ukab_id_num varchar2(50 char);
        v_result      xmltype;
    begin
        log_debug('GET_DEV_UKAB_ID_NUM', 'p_Device_Info_ID=' || p_device_info_id);

      -- Get the 1st ID Num Val (UKABIdNum)
      -- MIR_DEV_UKAB_ID_NUM
        select
            ukab_id_num_value
        into v_ukab_id_num
        from
            (
                select
                    ukab_id_num_value,
                    row_number()
                    over(partition by mir_device_info_id
                         order by
                             mir_dev_ukab_id_num_id
                    ) rn
                from
                    mir_dev_ukab_id_num m
                where
                    m.mir_device_info_id = p_device_info_id
            )
        where
            rn = 1;

      -- Wrap value in tag - only present if value is present
        if v_ukab_id_num is not null then
            select
                xmlelement(
                    "UKABIdNum",
                    v_ukab_id_num
                )
            into v_result
            from
                dual;

        end if;

        return v_result;
    exception
        when no_data_found then
         --LOG_WARN ('GET_DEV_UKAB_ID_NUM', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            return null;
        when others then
         -- Log Error
            log_error('GET_DEV_UKAB_ID_NUM',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_dev_ukab_id_num;

    function get_dev_ukab_cert_num_list (
        p_device_info_id in number
    ) return xmltype is
        v_count  number := 0;
        v_result xmltype;
    begin
        log_debug('GET_DEV_UKAB_CERT_NUM', 'p_Device_Info_ID=' || p_device_info_id);

      -- MIR_DEV_UKAB_CERT_NUM
        select
            xmlagg(xmlelement(
                "UKABCertNumLI",
                m.ukab_cert_num_value
            )),
            count(1)
        into
            v_result,
            v_count
        from
            mir_dev_ukab_cert_num m
        where
            m.mir_device_info_id = p_device_info_id;

      -- Make no wrapper tag if there are no children
        if v_count = 0 then
            v_result := null;
        end if;
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEV_UKAB_CERT_NUM_LIST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_dev_ukab_cert_num_list; 

   -- Get MIR Device Info / Device NB Cert Num section
    function get_dev_nb_cert_num_list (
        p_device_info_id in number
    ) return xmltype is
        v_count  number := 0;
        v_result xmltype;
    begin
        log_debug('GET_DEV_NB_CERT_NUM_LIST', 'p_Device_Info_ID=' || p_device_info_id);

      -- MIR_DEV_NB_CERT_NUM
        select
            xmlagg(xmlelement(
                "nbCertNumLI",
                m.nb_cert_num_value
            )),
            count(1)
        into
            v_result,
            v_count
        from
            mir_dev_nb_cert_num m
        where
            m.mir_device_info_id = p_device_info_id;

      -- Make no wrapper tag if there are no children
        if v_count = 0 then
            v_result := null;
        end if;
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEV_NB_CERT_NUM_LIST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_dev_nb_cert_num_list;

   -- Get MIR Device Info / distribution EEA countries - distributionEEA
   -- Optional in both Std + Patient HCP
   -- Repeatable
    function get_dev_distribution_eea_list (
        p_device_info_id in number
    ) return xmltype is
        v_count  number := 0;
        v_result xmltype;
    begin
        log_debug('GET_DEV_DISTRIBUTION_EEA_LIST', 'p_Device_Info_ID=' || p_device_info_id);

      -- MIR_DEV_DISTRIB_COUNTRY
        select
            xmlagg(xmlelement(
                "distributionEEA",
                m.country_value
            )),
            count(1)
        into
            v_result,
            v_count
        from
            mir_dev_distrib_country m
        where
                m.mir_device_info_id = p_device_info_id
            and m.country_region_type_id = k_crt_inside_eea;

      -- Make no wrapper tag if there are no children
        if v_count = 0 then
            v_result := null;
        end if;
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

   -- Get MIR Device Info / distribution EEA countries - otherCountriesLI
   -- Optional in both Std + Patient HCP
   -- Repeatable
    function get_dev_distribution_other_list (
        p_device_info_id in number
    ) return xmltype is
        v_count  number := 0;
        v_result xmltype;
    begin
        log_debug('GET_DEV_DISTRIBUTION_OTHER_LIST', 'p_Device_Info_ID=' || p_device_info_id);

      -- MIR_DEV_DISTRIB_COUNTRY
        select
            xmlagg(xmlelement(
                "otherCountriesLI",
                m.country_value
            )),
            count(1)
        into
            v_result,
            v_count
        from
            mir_dev_distrib_country m
        where
                m.mir_device_info_id = p_device_info_id
            and nvl(m.country_region_type_id, k_crt_outside_eea) = k_crt_outside_eea;

      -- Make no wrapper tag if there are no children
        if v_count = 0 then
            v_result := null;
        end if;
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_DEV_DISTRIBUTION_OTHER_LIST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_dev_distribution_other_list;

   -- Get MIR Device Info / distribution EEA countries - otherCountries - moved into MIR_DEVICE_INFO_DISTRIB because repeatable in FSCA
   -- Optional in both Std + Patient HCP
   -- Single record, not list.
   -- Lutz says omit this.
   -- If COUNTRY_REGION_TYPE_ID=k_CRT_Outside_EEA then return the tag with COUNTRY_VALUE
   -- Otherwise return nothing (no otherCountries tag)
    function get_dev_distribution_other (
        p_device_info_id in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_DEV_DISTRIBUTION_OTHER', 'p_Device_Info_ID=' || p_device_info_id);

      -- MIR_DEV_DISTRIB_COUNTRY
        select
            xmlelement(
                "otherCountries",
                m.country_value
            )
        into v_result
        from
            mir_dev_distrib_country m
        where
                m.mir_device_info_id = p_device_info_id
            and nvl(m.country_region_type_id, k_crt_outside_eea) = k_crt_outside_eea
            and rownum = 1;

        return v_result;
    exception
        when no_data_found then
         --LOG_WARN ('GET_DEV_DISTRIBUTION_OTHER', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            return null;
        when others then
         -- Log Error
            log_error('GET_DEV_DISTRIBUTION_OTHER',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_dev_distribution_other;

   -- Get MIR Device Info / distribution_all - distribution_all - moved into MIR_DEV_DISTRIB_COUNTRY because repeatable in FSCA
   -- Optional in both Std + Patient HCP
   -- Single record, not list.
   -- If DISTRIB_ALL_COUNTRIES_FLAG=1 then return the tag with the static string (k_Distrib_all_stupid_flag)
   -- Otherwise return nothing (no distribution_all tag)
    function get_dev_distribution_all (
        p_device_info_id in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_DEV_DISTRIBUTION_ALL', 'p_Device_Info_ID=' || p_device_info_id);

      -- MIR_DEV_DISTRIB_COUNTRY
        select
            xmlelement(
                "distribution_all",
                k_distrib_all_stupid_flag
            )
        into v_result
        from
            mir_device_info_distrib m
        where
                m.mir_device_info_id = p_device_info_id
            and m.distrib_all_countries_flag = 1;

        return v_result;
    exception
        when no_data_found then
         --LOG_WARN ('GET_DEV_DISTRIBUTION_ALL', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            return null;
        when others then
         -- Log Error
            log_error('GET_DEV_DISTRIBUTION_ALL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_dev_distribution_all;

   -- Get MIR Device Info section
    function get_device_info (
        p_device_info_id in number,
        p_flavour        in number
    ) return xmltype is

        v_dev_class_mdr_id     number;
        v_dev_class_ivdr_id    number;
        v_device_mdr_type_xml  xmltype;
        v_device_ivdr_type_xml xmltype;
        v_gmdn_cts             xmltype;
        v_nomenclature_ct      mir_device_info.nomenclature_ct%type;   -- Limit to 200 char field size

        v_result               xmltype;
    begin
        log_debug('GET_DEVICE_INFO', 'p_Device_Info_ID=' || p_device_info_id);

      -- Get the IDs for the deviceClassMDRType + deviceClassIVDRType
      -- MIR_DEVICE_INFO
        select
            m.mir_device_class_mdr_id,
            m.mir_device_class_ivdr_id
        into
            v_dev_class_mdr_id,
            v_dev_class_ivdr_id
        from
            mir_device_info m
        where
            m.mir_device_info_id = p_device_info_id;

      -- Get the section deviceClassMDRType
      -- MIR_DEVICE_CLASS_MDR
        if v_dev_class_mdr_id is not null then
            select
                case
                    when m.implantable_flag is not null
                         or m.active_device_flag is not null
                         or m.intended_to_admin_flag is not null
                         or m.sterile_conditions_flag is not null
                         or m.measuring_function_flag is not null
                         or m.reusable_flag is not null
                         or m.software_flag is not null
                         or m.systems_flag is not null
                         or m.procedure_packs_flag is not null
                         or m.custom_made_flag is not null
                         or m.non_medical_flag is not null then
                        xmlelement(
                            "deviceClassMDRType",
                                case
                                    when get_flag_yn_code(m.implantable_flag) is not null then
                                        xmlelement(
                                            "implantable",
                                            get_flag_yn_code(m.implantable_flag)
                                        )
                                    else
                                        null
                                end,
                                case
                                    when get_flag_yn_code(m.active_device_flag) is not null then
                                        xmlelement(
                                            "activedevice",
                                            get_flag_yn_code(m.active_device_flag)
                                        )
                                    else
                                        null
                                end,
                                case
                                    when get_flag_yn_code(m.intended_to_admin_flag) is not null then
                                        xmlelement(
                                            "intendedtoadminister",
                                            get_flag_yn_code(m.intended_to_admin_flag)
                                        )
                                    else
                                        null
                                end,
                                case
                                    when get_flag_yn_code(m.sterile_conditions_flag) is not null then
                                        xmlelement(
                                            "sterileconditions",
                                            get_flag_yn_code(m.sterile_conditions_flag)
                                        )
                                    else
                                        null
                                end,
                                case
                                    when get_flag_yn_code(m.measuring_function_flag) is not null then
                                        xmlelement(
                                            "measuringfunction",
                                            get_flag_yn_code(m.measuring_function_flag)
                                        )
                                    else
                                        null
                                end,
                                case
                                    when get_flag_yn_code(m.reusable_flag) is not null then
                                        xmlelement(
                                            "reusable",
                                            get_flag_yn_code(m.reusable_flag)
                                        )
                                    else
                                        null
                                end,
                                case
                                    when get_flag_yn_code(m.software_flag) is not null then
                                        xmlelement(
                                            "software",
                                            get_flag_yn_code(m.software_flag)
                                        )
                                    else
                                        null
                                end,
                                case
                                    when get_flag_yn_code(m.systems_flag) is not null then
                                        xmlelement(
                                            "systems",
                                            get_flag_yn_code(m.systems_flag)
                                        )
                                    else
                                        null
                                end,
                                case
                                    when get_flag_yn_code(m.procedure_packs_flag) is not null then
                                        xmlelement(
                                            "procedurepacks",
                                            get_flag_yn_code(m.procedure_packs_flag)
                                        )
                                    else
                                        null
                                end,
                                case
                                    when get_flag_yn_code(m.custom_made_flag) is not null then
                                        xmlelement(
                                            "custommade",
                                            get_flag_yn_code(m.custom_made_flag)
                                        )
                                    else
                                        null
                                end,
                                case
                                    when get_flag_yn_code(m.non_medical_flag) is not null then
                                        xmlelement(
                                            "non-medical",
                                            get_flag_yn_code(m.non_medical_flag)
                                        )
                                    else
                                        null
                                end
                        )
                    else
                        null
                end
            into v_device_mdr_type_xml
            from
                mir_device_class_mdr m
            where
                m.mir_device_class_mdr_id = v_dev_class_mdr_id;

        end if;
      
      -- Get the section deviceClassIVDRType
      -- MIR_DEVICE_CLASS_IVDR
        if v_dev_class_ivdr_id is not null then
            select
                case
                    when m.self_testing_flag is not null
                         or m.near_patient_testing_flag is not null
                         or m.professional_testing_flag is not null
                         or m.companion_diagnostics_flag is not null
                         or m.reagent_flag is not null
                         or m.software_flag is not null
                         or m.instrument_flag is not null
                         or m.sterile_conditions_flag is not null then
                        xmlelement(
                            "deviceClassIVDRType",
                                case
                                    when get_flag_yn_code(m.self_testing_flag) is not null then
                                        xmlelement(
                                            "selftesting",
                                            get_flag_yn_code(m.self_testing_flag)
                                        )
                                    else
                                        null
                                end,
                                case
                                    when get_flag_yn_code(m.near_patient_testing_flag) is not null then
                                        xmlelement(
                                            "nearpatienttesting",
                                            get_flag_yn_code(m.near_patient_testing_flag)
                                        )
                                    else
                                        null
                                end,
                                case
                                    when get_flag_yn_code(m.professional_testing_flag) is not null then
                                        xmlelement(
                                            "professionaltesting",
                                            get_flag_yn_code(m.professional_testing_flag)
                                        )
                                    else
                                        null
                                end,
                                case
                                    when get_flag_yn_code(m.companion_diagnostics_flag) is not null then
                                        xmlelement(
                                            "companiondiagnostics",
                                            get_flag_yn_code(m.companion_diagnostics_flag)
                                        )
                                    else
                                        null
                                end,
                                case
                                    when get_flag_yn_code(m.reagent_flag) is not null then
                                        xmlelement(
                                            "reagent",
                                            get_flag_yn_code(m.reagent_flag)
                                        )
                                    else
                                        null
                                end,
                                case
                                    when get_flag_yn_code(m.software_flag) is not null then
                                        xmlelement(
                                            "software",
                                            get_flag_yn_code(m.software_flag)
                                        )
                                    else
                                        null
                                end,
                                case
                                    when get_flag_yn_code(m.instrument_flag) is not null then
                                        xmlelement(
                                            "instrument",
                                            get_flag_yn_code(m.instrument_flag)
                                        )
                                    else
                                        null
                                end,
                                case
                                    when get_flag_yn_code(m.sterile_conditions_flag) is not null then
                                        xmlelement(
                                            "sterileconditions",
                                            get_flag_yn_code(m.sterile_conditions_flag)
                                        )
                                    else
                                        null
                                end
                        )
                    else
                        null
                end
            into v_device_ivdr_type_xml
            from
                mir_device_class_ivdr m
            where
                m.mir_device_class_ivdr_id = v_dev_class_ivdr_id;

        end if;

      -- Dont output custom tags for MIR or Patient HCP, because it's not valid to their XSD Schema
        if p_flavour = k_mir_flavor_analytics_all then
      	-- Collect the GMDN CT Codes
            select
                xmlelement(
                    gmdn_ct_codes,
                    xmlagg(xmlelement(
                        gmdn_ct_code,
                           case
                               when c.gmdn_ct_id is not null then
                                    xmlelement(
                                        gmdn_ct_id,
                                        c.gmdn_ct_id
                                    )
                               else
                                   null
                           end,
                           xmlelement(
                            gmdn_ct_code,
                            c.gmdn_ct_code
                        ),
                           xmlelement(
                            gmdn_ct_name,
                            ctname.gmdn_ct_name
                        )
                    )
                        order by
                            c.seq_significance
                    )
                )
            into v_gmdn_cts
            from
                     mir_device_info_gmdn_cts c
                join gmdn_ct ctname on ctname.gmdn_ct_code = c.gmdn_ct_code
            where
                c.mir_device_info_id = p_device_info_id;

        end if;

      -- Build comma-separated list of GMDN CT Codes
      -- Danger: There is a 200 char limit on nomenclatureCollectiveTerm
        if ( p_flavour = k_mir_flavor_patient_hcp
        or p_flavour = k_mir_flavor_only_incident ) then
            begin
                select
                    listagg(g.gmdn_ct_code, ',') within group(
                    order by
                        g.mir_device_info_gmdn_cts_id, g.gmdn_ct_code
                    ) nomenclature_ct
                into v_nomenclature_ct
                from
                    mir_device_info_gmdn_cts g
                where
                    g.mir_device_info_id = p_device_info_id;

            exception
                when others then
                    v_nomenclature_ct := null;
            end;
        end if;

      -- MIR_DEVICE_INFO
        select
            xmlelement(
                "device_info",
                    case
                        when m.udi_di is not null then
                            xmlelement(
                                "udiDI",
                                nvl(m.udi_override, m.udi_di)
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.udi_pi is not null then
                            xmlelement(
                                "udiPI",
                                m.udi_pi
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.udi_di_basic is not null then
                            xmlelement(
                                "udiDIBasic",
                                m.udi_di_basic
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.udi_di_unit_use is not null then
                            xmlelement(
                                "udiDIUnitUse",
                                m.udi_di_unit_use
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.udi_issuing_entity is not null then
                            xmlelement(
                                "udiIssueEntity",
                                m.udi_issuing_entity
                            )
                        else
                            null
                    end, -- CUST-1337
                    case
                        when m.nomenclature_system is not null then
                            xmlelement(
                                "nomenclatureSystem",
                                m.nomenclature_system
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.nomenclature_system_other is not null then
                            xmlelement(
                                "nomenclatureSystemOther",
                                m.nomenclature_system_other
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.nomenclature_code is not null then
                            xmlelement(
                                "nomenclatureCode",
                                m.nomenclature_code
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and nvl(v_nomenclature_ct, m.nomenclature_ct) is not null then
                            xmlelement(
                                "nomenclatureCollectiveTerm",
                                nvl(v_nomenclature_ct, m.nomenclature_ct)
                            )
                        else
                            null
                    end,   -- Optional in Patient HCP 1.6.1
                v_gmdn_cts,  -- Insife custom
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or nvl(m.trademark_name_override, m.trademark_name) is not null then
                            xmlelement(
                                "brandName",
                                nvl(m.trademark_name_override, m.trademark_name)
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.dev_description is not null then
                            xmlelement(
                                "deviceDescription",
                                nvl(m.dev_description_override, m.dev_description)
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when m.model_num is not null then
                            xmlelement(
                                "modelNum",
                                nvl(m.model_num_override, m.model_num)
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.catalog_ref_num is not null then
                            xmlelement(
                                "catalogNum",
                                nvl(m.catalog_ref_num_override, m.catalog_ref_num)
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.serial_num is not null then
                            xmlelement(
                                "serialNum",
                                m.serial_num
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.lot_batch_num is not null then
                            xmlelement(
                                "batchNum",
                                m.lot_batch_num
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.dev_software_ver is not null then
                            xmlelement(
                                "deviceSoftwareVer",
                                m.dev_software_ver
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.dev_firmware_ver is not null then
                            xmlelement(
                                "deviceFirmwareVer",
                                m.dev_firmware_ver
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.dev_mfr_date is not null then
                            xmlelement(
                                "deviceMfrDate",
                                m.dev_mfr_date
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.dev_expiry_date is not null then
                            xmlelement(
                                "deviceExpiryDate",
                                m.dev_expiry_date
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.implanted_date_from is not null then
                            xmlelement(
                                "ImplantedDateFrom",
                                m.implanted_date_from
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.implanted_date_to is not null then
                            xmlelement(
                                "ImplantedDateTo",
                                m.implanted_date_to
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.explanted_date_from is not null then
                            xmlelement(
                                "ExplantedDateFrom",
                                m.explanted_date_from
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.explanted_date_to is not null then
                            xmlelement(
                                "ExplantedDateTo",
                                m.explanted_date_to
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.implant_duration_years is not null
                             or m.implant_duration_months is not null
                             or m.implant_duration_days is not null then
                            xmlelement(
                                "implantDuration",
                                    case
                                        when m.implant_duration_years is not null then
                                            xmlelement(
                                                "numYears",
                                                m.implant_duration_years
                                            )
                                        else
                                            null
                                    end,   -- Optional in both Std + Patient HCP
                                    case
                                        when m.implant_duration_months is not null then
                                            xmlelement(
                                                "numMonths",
                                                m.implant_duration_months
                                            )
                                        else
                                            null
                                    end,   -- Optional in both Std + Patient HCP
                                    case
                                        when m.implant_duration_days is not null then
                                            xmlelement(
                                                "numDays",
                                                m.implant_duration_days
                                            )
                                        else
                                            null
                                    end   -- Optional in both Std + Patient HCP
                            )
                        else
                            null
                    end,
                    case
                        when m.implant_facility_name is not null then
                            xmlelement(
                                "implantFacilityName",
                                m.implant_facility_name
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.explant_facility_name is not null then
                            xmlelement(
                                "explantFacilityName",
                                m.explant_facility_name
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and m.br_implant_surgeon is not null then
                            xmlelement(
                                "BRSurgeonImplant",
                                m.br_implant_surgeon
                            )
                        else
                            null
                    end,   -- Patient HCP 1.6
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and m.br_explant_surgeon is not null then
                            xmlelement(
                                "BRSurgeonRemove",
                                m.br_explant_surgeon
                            )
                        else
                            null
                    end,   -- Patient HCP 1.6
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and m.explant_indication is not null then
                            xmlelement(
                                "explantIndication",
                                m.explant_indication
                            )
                        else
                            null
                    end,   -- Patient HCP 1.6.2 optional
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and m.breast_ipi is not null then
                            xmlelement(
                                "Breast_IPI",
                                m.breast_ipi
                            )
                        else
                            null
                    end,   -- Patient HCP 1.6
                get_dev_nb_id_num1(m.mir_device_info_id),   -- nbIdNum - there is no nbIdNumLI element!
                get_dev_ukab_id_num(m.mir_device_info_id), -- UKABIdNum
            -- nbCertNum
                get_dev_nb_cert_num_list(m.mir_device_info_id),  -- nbCertNumLI
                get_dev_ukab_cert_num_list(m.mir_device_info_id),	--UKABCertNum
                get_dev_nb_id_num2(m.mir_device_info_id),   -- nbIdNum2 - there is no nbIdNumLI element!
            -- nbCertNum2 ?
            -- nbCertNum2LI ?
                    case
                        when m.dev_market_date_type is not null then
                            xmlelement(
                                "deviceMarketDateType",
                                m.dev_market_date_type
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.dev_market_date_year is not null
                             or m.dev_market_date_month is not null then
                            xmlelement(
                                "deviceMarketDate",
                                    case
                                        when m.dev_market_date_year is not null then
                                            xmlelement(
                                                "year",
                                                m.dev_market_date_year
                                            )
                                        else
                                            null
                                    end,   -- Optional in both Std + Patient HCP
                                    case
                                        when m.dev_market_date_month is not null then
                                            xmlelement(
                                                "month",
                                                m.dev_market_date_month
                                            )
                                        else
                                            null
                                    end   -- Optional in both Std + Patient HCP
                            )
                        else
                            null
                    end,
            -- deviceClass, only allowed value is text 'This device has been placed on the market before the implementation of the MDD/AIMDD/IVDD OR MDR/IVDR' in PatientHCP 1.6
                    case
                        when m.dev_class is not null then
                            xmlelement(
                                "deviceClass",
                                m.dev_class
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.dev_class_mdd is not null then
                            xmlelement(
                                "deviceClassMDD",
                                m.dev_class_mdd
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.dev_class_ivdd is not null then
                            xmlelement(
                                "deviceClassIVDD",
                                m.dev_class_ivdd
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.dev_class_mdr is not null then
                            xmlelement(
                                "deviceClassMDR",
                                m.dev_class_mdr
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                v_device_mdr_type_xml,
                    case
                        when m.dev_class_ivdr is not null then
                            xmlelement(
                                "deviceClassIVDR",
                                m.dev_class_ivdr
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                v_device_ivdr_type_xml,
                    case
                        when p_flavour = k_mir_flavor_only_incident then
                            null
                        else
                            xmlelement(
                                "distribution",
                                get_dev_distribution_eea_list(m.mir_device_info_id),      -- Optional in both Std + Patient HCP-- distributionEEA - repeatable
                                get_dev_distribution_all(m.mir_device_info_id),     -- Optional in both Std + Patient HCP-- distribution_all - repeatable in FSCA only
               --GET_DEV_DISTRIBUTION_OTHER(M.MIR_DEVICE_INFO_ID),     -- Optional in both Std + Patient HCP-- otherCountries - repeatable in FSCA only  -- Lutz says this should be excluded
                                get_dev_distribution_other_list(m.mir_device_info_id)      -- Optional in both Std + Patient HCP-- otherCountriesLI - repeatable
                            )
                    end,
                    case
                        when m.dev_accessories is not null then
                            xmlelement(
                                "deviceAccessories",
                                m.dev_accessories
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.dev_associated is not null then
                            xmlelement(
                                "deviceAssociated",
                                m.dev_associated
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when p_flavour = k_mir_flavor_patient_hcp
                             and get_flag_yn_code(m.covid_related_flag) is not null then
                            xmlelement(
                                "CovidRelated",
                                get_flag_yn_code(m.covid_related_flag)
                            )
                        else
                            null
                    end,
                    case
                        when p_flavour = k_mir_flavor_only_incident
                             and get_flag_yn_code(m.covid_related_flag) = 'Yes' then
                            xmlelement(
                                "CovidRelated",
                                get_flag_yn_code(m.covid_related_flag)
                            )
                        else
                            null
                    end,
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and m.ce_mark is not null then
                            xmlelement(
                                "CEMark",
                                m.ce_mark
                            )
                        else
                            null
                    end,   -- Patient HCP 1.6
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and m.ivd_device_desc is not null then
                            xmlelement(
                                "IVDDeviceDesc",
                                m.ivd_device_desc
                            )
                        else
                            null
                    end,   -- Patient HCP 1.6
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and nvl(m.product_name_override, m.product_name) is not null then
                            xmlelement(
                                "productName",
                                nvl(m.product_name_override, m.product_name)
                            )
                        else
                            null
                    end,   -- Patient HCP 1.6
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and m.device_last_maintained_date is not null then
                            xmlelement(
                                "deviceLastMaintained",
                                to_char(m.device_last_maintained_date, 'rrrr-mm-dd hh24:mi:ss')
                            )
                        else
                            null
                    end,   -- Optional in Patient HCP 1.6.1 (xsd:date - what format?)
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and m.implant_filler is not null then
                            xmlelement(
                                "brFiller",
                                m.implant_filler
                            )
                        else
                            null
                    end,   -- Optional in Patient HCP 1.6.2
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and m.implant_profile is not null then
                            xmlelement(
                                "brImplantProfile",
                                m.implant_profile
                            )
                        else
                            null
                    end,   -- Optional in Patient HCP 1.6.2
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and m.implant_volume is not null then
                            xmlelement(
                                "brVolume",
                                m.implant_volume
                            )
                        else
                            null
                    end   -- Optional in Patient HCP 1.6.2
            )
        into v_result
        from
            mir_device_info m
        where
            m.mir_device_info_id = p_device_info_id;

        return v_result;
    exception
        when no_data_found then
         --LOG_WARN ('GET_DEVICE_INFO', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            return null;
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

   -- Get MIR Incident Info / Clinical Event Info Code Choice static field 1
    function get_clinical_event_info_code_choice (
        p_clinical_event_info_id in number,
        p_instance               in number
    ) return xmltype is
        v_code_choice_value varchar2(8 char);
        v_tag_name          varchar2(50 char);
        v_result            xmltype;
    begin
        log_debug('GET_CLINICAL_EVENT_INFO_CODE_CHOICE', 'p_Clinical_Event_Info_ID='
                                                         || p_clinical_event_info_id
                                                         || ', p_Instance='
                                                         || p_instance);

      -- Get the 1st ID Num Val (nbIdNum)
      -- MIR_CLINICAL_EVENT_INFO_CODE_CHOICE
        select
            imdrf_code_choice_value
        into v_code_choice_value
        from
            (
                select
                    imdrf_code_choice_value,
                    row_number()
                    over(partition by mir_clinical_event_info_id
                         order by
                             seq_significance, mir_clinical_event_info_code_choice_id
                    ) rn
                from
                    mir_clinical_event_info_code_choice m
                where
                    m.mir_clinical_event_info_id = p_clinical_event_info_id
            )
        where
            rn = p_instance;

      -- Wrap value in tag
        if v_code_choice_value is not null then
            v_tag_name := 'imdrfCodeChoice' || to_char(p_instance);
            select
            --XMLElement("imdrfCodeChoice1", v_code_choice_value)
                xmlelement(
                    evalname v_tag_name,
                    v_code_choice_value
                )
            into v_result
            from
                dual;

        end if;

        return v_result;
    exception
        when no_data_found then
         --LOG_WARN ('GET_CLINICAL_EVENT_INFO_CODE_CHOICE', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            return null;
        when others then
         -- Log Error
            log_error('GET_CLINICAL_EVENT_INFO_CODE_CHOICE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_clinical_event_info_code_choice;

   -- Get MIR Incident Info / Clinical Event Info
    function get_clinical_event_info (
        p_clinical_event_info_id in number,
        p_flavour                in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_CLINICAL_EVENT_INFO', 'p_Clinical_Event_Info_ID=' || p_clinical_event_info_id);

      -- MIR_CLINICAL_EVENT_INFO
        select
            xmlelement(
                "clinical_event_info",
            --XMLElement("MIR_CLINICAL_EVENT_INFO_ID", M.MIR_CLINICAL_EVENT_INFO_ID),
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.event_description_narrative is not null then
                            xmlelement(
                                "eventDescription",
                                m.event_description_narrative
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                get_clinical_event_info_code_choice(mir_clinical_event_info_id, 1),   -- Always output for Std, but for Patient HCP only output if not null
                get_clinical_event_info_code_choice(mir_clinical_event_info_id, 2),
                get_clinical_event_info_code_choice(mir_clinical_event_info_id, 3),
                get_clinical_event_info_code_choice(mir_clinical_event_info_id, 4),
                get_clinical_event_info_code_choice(mir_clinical_event_info_id, 5),
                get_clinical_event_info_code_choice(mir_clinical_event_info_id, 6),
                    case
                        when p_flavour = k_mir_flavor_only_incident
                             and m.imdrf_code_missing is not null then
                            xmlelement(
                                "imdrfCodeMissing",
                                m.imdrf_code_missing
                            )
                        when p_flavour = k_mir_flavor_only_incident
                             and m.imdrf_code_missing is null then
                            null
                        else
                            xmlelement(
                                "imdrfCodeMissing",
                                m.imdrf_code_missing
                            )
                    end,
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.num_patients_involved is not null then
                            xmlelement(
                                "numPatientsInvolved",
                                m.num_patients_involved
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.current_dev_loc is not null then
                            xmlelement(
                                "currentDeviceLocation",
                                m.current_dev_loc
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when m.current_dev_loc_other_text is not null then
                            xmlelement(
                                "currentDeviceLocationOtherText",
                                m.current_dev_loc_other_text
                            )
                        else
                            null
                    end,
                    case
                        when m.dev_operator_at_event is not null then
                            xmlelement(
                                "deviceOperatorAtEvent",
                                m.dev_operator_at_event
                            )
                        else
                            null
                    end,
                    case
                        when m.dev_operator_at_event_other is not null then
                            xmlelement(
                                "deviceOperatorAtEventOther",
                                m.dev_operator_at_event_other
                            )
                        else
                            null
                    end,
                    case
                        when m.dev_usage is not null then
                            xmlelement(
                                "deviceUsage",
                                m.dev_usage
                            )
                        else
                            null
                    end,
                    case
                        when m.dev_usage_other is not null then
                            xmlelement(
                                "deviceUsageOther",
                                m.dev_usage_other
                            )
                        else
                            null
                    end,
                    case
                        when m.patient_remedial_action is not null then
                            xmlelement(
                                "patientRemedialAction",
                                m.patient_remedial_action
                            )
                        else
                            null
                    end,
                    case
                        when p_flavour = k_mir_flavor_patient_hcp
                             and m.corona_confirmed_flag is not null then
                            xmlelement(
                                "CoronaConfirmed",
                                get_flag_ynu_code(m.corona_confirmed_flag)
                            )
                        else
                            null
                    end,   -- Patient HCP 1.6, allows Unknown as a value
                    case
                        when p_flavour = k_mir_flavor_only_incident
                             and get_flag_ynu_code(m.corona_confirmed_flag) = 'Yes' then
                            xmlelement(
                                "CoronaConfirmed",
                                get_flag_ynu_code(m.corona_confirmed_flag)
                            )
                        else
                            null
                    end,
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and m.devices_involved is not null then
                            xmlelement(
                                "DevicesInvolved",
                                m.devices_involved
                            )
                        else
                            null
                    end,   -- Patient HCP 1.6
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and get_flag_yn_code(m.mfr_contacted_flag) is not null then
                            xmlelement(
                                "mfrContacted",
                                get_flag_yn_code(m.mfr_contacted_flag)
                            )
                        else
                            null
                    end,   -- Patient HCP 1.6
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and get_flag_yn_code(m.covid_test_confirmed_flag) is not null then
                            xmlelement(
                                "CovidTestConfirmed",
                                get_flag_yn_code(m.covid_test_confirmed_flag)
                            )
                        else
                            null
                    end,   -- Patient HCP 1.6
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and m.covid_test_details is not null then
                            xmlelement(
                                "CovidTestDetails",
                                m.covid_test_details
                            )
                        else
                            null
                    end,   -- Patient HCP 1.6
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and m.injury_status is not null then
                            xmlelement(
                                "InjuryStatus",
                                m.injury_status
                            )
                        else
                            null
                    end,   -- Patient HCP 1.6
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and m.mp_supplier is not null then
                            xmlelement(
                                "mpSupplier",
                                m.mp_supplier
                            )
                        else
                            null
                    end,   -- Patient HCP 1.6
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and get_flag_yn_code(m.summary_flag) is not null then
                            xmlelement(
                                "Summary",
                                get_flag_yn_code(m.summary_flag)
                            )
                        else
                            null
                    end,   -- Patient HCP 1.6
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and m.summary_count is not null then
                            xmlelement(
                                "SummaryCount",
                                m.summary_count
                            )
                        else
                            null
                    end,   -- Patient HCP 1.6
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and m.event_procedure_type is not null then
                            xmlelement(
                                "eventProcedureType",
                                m.event_procedure_type
                            )
                        else
                            null
                    end   -- Optional in Patient HCP 1.6.1
            )
        into v_result
        from
            mir_clinical_event_info m
        where
            mir_clinical_event_info_id = p_clinical_event_info_id;

        return v_result;
    exception
        when no_data_found then
         --LOG_WARN ('GET_CLINICAL_EVENT_INFO', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            return null;
        when others then
         -- Log Error
            log_error('GET_CLINICAL_EVENT_INFO',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_clinical_event_info;

   -- Get MIR Incident Info / Patient Info Code Choice static field 1
    function get_patient_info_code_choice (
        p_patient_info_id  in number,
        p_code_choice_type in number,
        p_instance         in number
    ) return xmltype is
        v_code_choice_value varchar2(8 char);
        v_tag_name          varchar2(50 char);
        v_result            xmltype;
    begin
        log_debug('GET_PATIENT_INFO_CODE_CHOICE', 'p_Patient_Info_ID='
                                                  || p_patient_info_id
                                                  || ', p_Code_Choice_Type='
                                                  || p_code_choice_type
                                                  || ', p_Instance='
                                                  || p_instance);

      -- Get the nth Patient Code Choice Value
      -- MIR_PATIENT_INFO_CODE_CHOICE
        select
            mir_patient_info_choice_value
        into v_code_choice_value
        from
            (
                select
                    mir_patient_info_choice_value,
                    row_number()
                    over(partition by mir_patient_info_id
                         order by
                             seq_significance, mir_patient_info_code_choice_id
                    ) rn
                from
                    mir_patient_info_code_choice m
                where
                        m.mir_patient_info_id = p_patient_info_id
                    and m.mir_patient_info_choice_type_id = p_code_choice_type
            )
        where
            rn = p_instance;

      -- Only return tag if value is not null
        if v_code_choice_value is not null then

         -- Wrap value in tag
            v_tag_name :=
                case p_code_choice_type
                    when k_picc_type_clinical then
                        'imdrfClinicalCodeChoice'
                    when k_picc_type_health   then
                        'imdrfHealthCodeChoice'
                    else
                        'OTHER'
                end
                || to_char(p_instance);

            select
            --XMLElement("imdrfCodeChoice1", v_code_choice_value)
                xmlelement(
                    evalname v_tag_name,
                    v_code_choice_value
                )
            into v_result
            from
                dual;

        end if;

        return v_result;
    exception
        when no_data_found then
         --LOG_WARN ('GET_PATIENT_INFO_CODE_CHOICE', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            return null;
        when others then
         -- Log Error
            log_error('GET_PATIENT_INFO_CODE_CHOICE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_patient_info_code_choice;

   -- Get MIR Incident Info / Patient Info
    function get_patient_info (
        p_patient_info_id in number,
        p_flavour         in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_PATIENT_INFO', 'p_Patient_Info_ID=' || p_patient_info_id);

      -- MIR_PATIENT_INFO
        select
            xmlelement(
                "patient_info",
                get_patient_info_code_choice(mir_patient_info_id, k_picc_type_clinical, 1),
                get_patient_info_code_choice(mir_patient_info_id, k_picc_type_clinical, 2),
                get_patient_info_code_choice(mir_patient_info_id, k_picc_type_clinical, 3),
                get_patient_info_code_choice(mir_patient_info_id, k_picc_type_clinical, 4),
                get_patient_info_code_choice(mir_patient_info_id, k_picc_type_clinical, 5),
                get_patient_info_code_choice(mir_patient_info_id, k_picc_type_clinical, 6),
                get_patient_info_code_choice(mir_patient_info_id, k_picc_type_health, 1),
                get_patient_info_code_choice(mir_patient_info_id, k_picc_type_health, 2),
                get_patient_info_code_choice(mir_patient_info_id, k_picc_type_health, 3),
                get_patient_info_code_choice(mir_patient_info_id, k_picc_type_health, 4),
                get_patient_info_code_choice(mir_patient_info_id, k_picc_type_health, 5),
                get_patient_info_code_choice(mir_patient_info_id, k_picc_type_health, 6),
                    case
                        when m.imdrf_missing_code_health_effect is not null then
                            xmlelement(
                                "imdrfMissingCodeHealthEffect",
                                m.imdrf_missing_code_health_effect
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.age_years is not null
                             or m.age_months is not null
                             or m.age_days is not null then
                            xmlelement(
                                "patientAgeAtEvent",
                                    case
                                        when m.age_years is not null then
                                            xmlelement(
                                                "numYears",
                                                m.age_years
                                            )
                                        else
                                            null
                                    end,   -- Optional in both Std + Patient HCP
                                    case
                                        when m.age_months is not null then
                                            xmlelement(
                                                "numMonths",
                                                m.age_months
                                            )
                                        else
                                            null
                                    end,   -- Optional in both Std + Patient HCP
                                    case
                                        when m.age_days is not null then
                                            xmlelement(
                                                "numDays",
                                                m.age_days
                                            )
                                        else
                                            null
                                    end   -- Optional in both Std + Patient HCP
                            )
                        else
                            null
                    end,
                    case
                        when m.gender is not null then
                            xmlelement(
                                "Gender",
                                m.gender
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.mass_kg is not null then
                            xmlelement(
                                "massKG",
                                m.mass_kg
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.patient_prior_medication_narrative is not null then
                            xmlelement(
                                "patientPriorMedication",
                                m.patient_prior_medication_narrative
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and m.breast_capsulectomy_flag is not null then
                            xmlelement(
                                "breastCapsulectomy",
                                get_flag_ynu_code(m.breast_capsulectomy_flag)
                            )
                        else
                            null
                    end,   -- Optional in Patient HCP 1.6.1
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and m.implant_leftright is not null then
                            xmlelement(
                                "implantLR",
                                m.implant_leftright
                            )
                        else
                            null
                    end,   -- Optional in Patient HCP 1.6.2
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and m.incision_site is not null then
                            xmlelement(
                                "brIncisionSite",
                                m.incision_site
                            )
                        else
                            null
                    end,   -- Optional in Patient HCP 1.6.2
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and m.muscle_placement is not null then
                            xmlelement(
                                "brPlacement",
                                m.muscle_placement
                            )
                        else
                            null
                    end   -- Optional in Patient HCP 1.6.2
            )
        into v_result
        from
            mir_patient_info m
        where
            mir_patient_info_id = p_patient_info_id;

        return v_result;
    exception
        when no_data_found then
         --LOG_WARN ('GET_PATIENT_INFO', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            return null;
        when others then
         -- Log Error
            log_error('GET_PATIENT_INFO',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_patient_info;

   -- Get MIR Incident Info / Initial Reporter Info
    function get_initial_reporter_info (
        p_initial_reporter_info_id in number,
        p_flavour                  in number,
        p_obfuscate_mode           in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_INITIAL_REPORTER_INFO', 'p_Initial_Reporter_Info_ID=' || p_initial_reporter_info_id);

      -- MIR_INITIAL_REPORTER_INFO
        select
            xmlelement(
                "initial_reporter_info",
                xmlelement(
                    "initialReporterRole",
                    ir.initial_reporter_role
                ),  -- Optional in both Std + Patient HCP
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or ir.initial_reporter_role_other is not null then
                            xmlelement(
                                "initialReporterRoleOther",
                                ir.initial_reporter_role_other
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when rd.org_name is not null then
                            xmlelement(
                                "healthcareFacilityName",
                                obfuscate(
                                    p_table_name     => 'MIR_INITIAL_REPORTER_INFO/MIR_REPORTER_DETAILS',
                                    p_column_name    => 'ORG_NAME',
                                    p_data           => rd.org_name,
                                    p_obfuscate_mode => p_obfuscate_mode,
                                    p_privacy_flag   => 1 - nvl(ir.allow_contact_flag, k_default_allow_contact_flag)
                                )
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and rd.parent_org_name is not null then
                            xmlelement(
                                "healthcareFacilityParentName",
                                obfuscate(
                                    p_table_name     => 'MIR_INITIAL_REPORTER_INFO/MIR_REPORTER_DETAILS',
                                    p_column_name    => 'PARENT_ORG_NAME',
                                    p_data           => rd.parent_org_name,
                                    p_obfuscate_mode => p_obfuscate_mode,
                                    p_privacy_flag   => 1 - nvl(ir.allow_contact_flag, k_default_allow_contact_flag)
                                )
                            )
                        else
                            null
                    end,   -- Output in Patient HCP 1.6.1 only and only output if not null
                    case
                        when ir.hc_fac_report_num is not null then
                            xmlelement(
                                "healthcareFacilityRepNum",
                                ir.hc_fac_report_num
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                    case
                        when rd.contact_first_name is not null then
                            xmlelement(
                                "healthcareFacilityContactPersonFirstName",
                                obfuscate(
                                    p_table_name     => 'MIR_INITIAL_REPORTER_INFO/MIR_REPORTER_DETAILS',
                                    p_column_name    => 'CONTACT_FIRST_NAME',
                                    p_data           => rd.contact_first_name,
                                    p_obfuscate_mode => p_obfuscate_mode,
                                    p_privacy_flag   => 1 - nvl(ir.allow_contact_flag, k_default_allow_contact_flag)
                                )
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                    case
                        when rd.contact_last_name is not null then
                            xmlelement(
                                "healthcareFacilityContactPersonSecondName",
                                obfuscate(
                                    p_table_name     => 'MIR_INITIAL_REPORTER_INFO/MIR_REPORTER_DETAILS',
                                    p_column_name    => 'CONTACT_LAST_NAME',
                                    p_data           => rd.contact_last_name,
                                    p_obfuscate_mode => p_obfuscate_mode,
                                    p_privacy_flag   => 1 - nvl(ir.allow_contact_flag, k_default_allow_contact_flag)
                                )
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                    case
                        when rd.address is not null then
                            xmlelement(
                                "healthcareFacilityAddress",
                                obfuscate(
                                    p_table_name     => 'MIR_INITIAL_REPORTER_INFO/MIR_REPORTER_DETAILS',
                                    p_column_name    => 'ADDRESS',
                                    p_data           => rd.address,
                                    p_obfuscate_mode => p_obfuscate_mode,
                                    p_privacy_flag   => 1 - nvl(ir.allow_contact_flag, k_default_allow_contact_flag)
                                )
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                    case
                        when rd.phone is not null then
                            xmlelement(
                                "healthcareFacilityPhone",
                                obfuscate(
                                    p_table_name     => 'MIR_INITIAL_REPORTER_INFO/MIR_REPORTER_DETAILS',
                                    p_column_name    => 'PHONE',
                                    p_data           => rd.phone,
                                    p_obfuscate_mode => p_obfuscate_mode,
                                    p_privacy_flag   => 1 - nvl(ir.allow_contact_flag, k_default_allow_contact_flag)
                                )
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                    case
                        when rd.email_address is not null then
                            xmlelement(
                                "healthcareFacilityEmail",
                                obfuscate(
                                    p_table_name     => 'MIR_INITIAL_REPORTER_INFO/MIR_REPORTER_DETAILS',
                                    p_column_name    => 'EMAIL_ADDRESS',
                                    p_data           => rd.email_address,
                                    p_obfuscate_mode => p_obfuscate_mode,
                                    p_privacy_flag   => 1 - nvl(ir.allow_contact_flag, k_default_allow_contact_flag)
                                )
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or rd.country is not null then
                            xmlelement(
                                "healthcareFacilityCountry",
                                rd.country
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when rd.street is not null then
                            xmlelement(
                                "healthcareFacilityStreet",
                                obfuscate(
                                    p_table_name     => 'MIR_INITIAL_REPORTER_INFO/MIR_REPORTER_DETAILS',
                                    p_column_name    => 'STREET',
                                    p_data           => rd.street,
                                    p_obfuscate_mode => p_obfuscate_mode,
                                    p_privacy_flag   => 1 - nvl(ir.allow_contact_flag, k_default_allow_contact_flag)
                                )
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                    case
                        when rd.street_num is not null then
                            xmlelement(
                                "healthcareFacilityStreetNum",
                                obfuscate(
                                    p_table_name     => 'MIR_INITIAL_REPORTER_INFO/MIR_REPORTER_DETAILS',
                                    p_column_name    => 'STREET_NUM',
                                    p_data           => rd.street_num,
                                    p_obfuscate_mode => p_obfuscate_mode,
                                    p_privacy_flag   => 1 - nvl(ir.allow_contact_flag, k_default_allow_contact_flag)
                                )
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                    case
                        when rd.city is not null then
                            xmlelement(
                                "healthcareFacilityCity",
                                obfuscate(
                                    p_table_name     => 'MIR_INITIAL_REPORTER_INFO/MIR_REPORTER_DETAILS',
                                    p_column_name    => 'CITY',
                                    p_data           => rd.city,
                                    p_obfuscate_mode => p_obfuscate_mode,
                                    p_privacy_flag   => 1 - nvl(ir.allow_contact_flag, k_default_allow_contact_flag)
                                )
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                    case
                        when rd.po_box is not null then
                            xmlelement(
                                "healthcareFacilityPOBox",
                                obfuscate(
                                    p_table_name     => 'MIR_INITIAL_REPORTER_INFO/MIR_REPORTER_DETAILS',
                                    p_column_name    => 'PO_BOX',
                                    p_data           => rd.po_box,
                                    p_obfuscate_mode => p_obfuscate_mode,
                                    p_privacy_flag   => 1 - nvl(ir.allow_contact_flag, k_default_allow_contact_flag)
                                )
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                    case
                        when rd.postcode is not null then
                            xmlelement(
                                "healthcareFacilityPostcode",
                                obfuscate(
                                    p_table_name     => 'MIR_INITIAL_REPORTER_INFO/MIR_REPORTER_DETAILS',
                                    p_column_name    => 'POSTCODE',
                                    p_data           => rd.postcode,
                                    p_obfuscate_mode => p_obfuscate_mode,
                                    p_privacy_flag   => 1 - nvl(ir.allow_contact_flag, k_default_allow_contact_flag)
                                )
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                    case
                        when ir.allow_contact_flag is not null then
                            xmlelement(
                                "allowContact",
                                get_flag_yn_code(ir.allow_contact_flag)
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and rd.alt_contact_first_name is not null then
                            xmlelement(
                                "altContactPersonFirstName",
                                obfuscate(
                                    p_table_name     => 'MIR_INITIAL_REPORTER_INFO/MIR_REPORTER_DETAILS',
                                    p_column_name    => 'ALT_CONTACT_FIRST_NAME',
                                    p_data           => rd.alt_contact_first_name,
                                    p_obfuscate_mode => p_obfuscate_mode,
                                    p_privacy_flag   => 1 - nvl(ir.allow_contact_flag, k_default_allow_contact_flag)
                                )
                            )
                        else
                            null
                    end,   -- Output in Patient HCP 1.6.1 only and only output if not null
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and rd.alt_contact_last_name is not null then
                            xmlelement(
                                "altContactPersonSecondName",
                                obfuscate(
                                    p_table_name     => 'MIR_INITIAL_REPORTER_INFO/MIR_REPORTER_DETAILS',
                                    p_column_name    => 'ALT_CONTACT_LAST_NAME',
                                    p_data           => rd.alt_contact_last_name,
                                    p_obfuscate_mode => p_obfuscate_mode,
                                    p_privacy_flag   => 1 - nvl(ir.allow_contact_flag, k_default_allow_contact_flag)
                                )
                            )
                        else
                            null
                    end,   -- Output in Patient HCP 1.6.1 only and only output if not null
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and rd.alt_email is not null then
                            xmlelement(
                                "altContactPersonEmail",
                                obfuscate(
                                    p_table_name     => 'MIR_INITIAL_REPORTER_INFO/MIR_REPORTER_DETAILS',
                                    p_column_name    => 'ALT_EMAIL',
                                    p_data           => rd.alt_email,
                                    p_obfuscate_mode => p_obfuscate_mode,
                                    p_privacy_flag   => 1 - nvl(ir.allow_contact_flag, k_default_allow_contact_flag)
                                )
                            )
                        else
                            null
                    end,   -- Output in Patient HCP 1.6.1 only and only output if not null
                    case
                        when(p_flavour = k_mir_flavor_patient_hcp
                             or p_flavour = k_mir_flavor_only_incident)
                            and rd.alt_phone is not null then
                            xmlelement(
                                "altContactPersonPhone",
                                obfuscate(
                                    p_table_name     => 'MIR_INITIAL_REPORTER_INFO/MIR_REPORTER_DETAILS',
                                    p_column_name    => 'ALT_PHONE',
                                    p_data           => rd.alt_phone,
                                    p_obfuscate_mode => p_obfuscate_mode,
                                    p_privacy_flag   => 1 - nvl(ir.allow_contact_flag, k_default_allow_contact_flag)
                                )
                            )
                        else
                            null
                    end,   -- Output in Patient HCP 1.6.1 only and only output if not null
                    case
                        when p_flavour = k_mir_flavor_patient_hcp
                             and rd.inform_mdso_flag is not null then
                            xmlelement(
                                "informMDSO",
                                get_flag_yn_code(rd.inform_mdso_flag)
                            )
                        else
                            null
                    end,   -- Output in Patient HCP 1.6.1 only and only output if not null
                    case
                        when p_flavour = k_mir_flavor_only_incident
                             and get_flag_yn_code(rd.inform_mdso_flag) = 'Yes' then
                            xmlelement(
                                "informMDSO",
                                get_flag_yn_code(rd.inform_mdso_flag)
                            )
                        else
                            null
                    end
            )
        into v_result
        from
                 mir_initial_reporter_info ir
            join mir_reporter_details rd on ir.mir_reporter_details_id = rd.mir_reporter_details_id
        where
            mir_initial_reporter_info_id = p_initial_reporter_info_id;

        return v_result;
    exception
        when no_data_found then
         --LOG_WARN ('GET_INITIAL_REPORTER_INFO', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            return null;
        when others then
         -- Log Error
            log_error('GET_INITIAL_REPORTER_INFO',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_initial_reporter_info;

   -- Get MIR Incident Info / Initial Reporter Info - wrapper without p_Obfuscate_Mode
    function get_initial_reporter_info (
        p_initial_reporter_info_id in number,
        p_flavour                  in number
    ) return xmltype is
    begin
        return get_initial_reporter_info(
            p_initial_reporter_info_id => p_initial_reporter_info_id,
            p_flavour                  => p_flavour,
            p_obfuscate_mode           => null
        );
    end get_initial_reporter_info;

   -- Get MIR Mfr Investigation Code Choice static field by instance
    function get_mfr_invest_code_choice (
        p_mfr_investigation_id in number,
        p_code_choice_type     in number,
        p_instance             in number,
        p_flavour              in number
    ) return xmltype is
        v_code_choice_value varchar2(8 char);
        v_tag_name          varchar2(50 char);
        v_result            xmltype;
    begin
        log_debug('GET_MFR_INVEST_CODE_CHOICE', 'p_Mfr_Investigation_ID='
                                                || p_mfr_investigation_id
                                                || ', p_Code_Choice_Type='
                                                || p_code_choice_type
                                                || ', p_Instance='
                                                || p_instance);

      -- Get the nth Patient Code Choice Value
      -- MIR_MFR_INV_CODE_CHOICE
        select
            mir_mfr_inv_code_choice_value
        into v_code_choice_value
        from
            (
                select
                    mir_mfr_inv_code_choice_value,
                    row_number()
                    over(partition by mir_mfr_investigation_id
                         order by
                             seq_significance, mir_mfr_inv_code_choice_id
                    ) rn
                from
                    mir_mfr_inv_code_choice m
                where
                        m.mir_mfr_investigation_id = p_mfr_investigation_id
                    and m.mir_mfr_inv_code_choice_type_id = p_code_choice_type
            )
        where
            rn = p_instance;

      -- Only wrap in tag if we have a value - otherwise conditionally optional...
      -- In FinalRep 7.2.1, the imdrfTypeInvestigationCodeChoice + imdrfInvestigationFindingsCodeChoice + imdrfInvestigationConclusionCodeChoice fields are mandatory for the 1st code only.  imdrfComponentCodeChoice is always optional.
      -- In Patient HCP 1.6, all of these fields are always optional.
        if (
            ( p_flavour = k_mir_flavor_std_ec )
            and ( p_code_choice_type in ( k_micc_type_investigation, k_micc_type_inv_findings, k_micc_type_inv_conclusion ) )
            and ( p_instance = 1 )
        )
        or v_code_choice_value is not null then

         -- Wrap value in tag
            v_tag_name :=
                case p_code_choice_type
                    when k_micc_type_investigation  then
                        'imdrfTypeInvestigationCodeChoice'
                    when k_micc_type_inv_findings   then
                        'imdrfInvestigationFindingsCodeChoice'
                    when k_micc_type_inv_conclusion then
                        'imdrfInvestigationConclusionCodeChoice'
                    when k_micc_type_component      then
                        'imdrfComponentCodeChoice'
                    else
                        'OTHER'
                end
                || to_char(p_instance);

            select
                xmlelement(
                    evalname v_tag_name,
                    v_code_choice_value
                )
            into v_result
            from
                dual;

        end if;

        return v_result;
    exception
        when no_data_found then
         --LOG_WARN ('GET_MFR_INVEST_CODE_CHOICE', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            return null;
        when others then
         -- Log Error
            log_error('GET_MFR_INVEST_CODE_CHOICE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mfr_invest_code_choice;

   -- Get MIR Mfr Investigation / Similar Incidents / Time Period
    function get_similar_incidents_time_period (
        p_similar_incidents_time_period_id in number
    ) return xmltype is
        v_mir_similar_incidents_period_type_id number;
        v_result                               xmltype;
    begin
        log_debug('GET_SIMILAR_INCIDENTS_TIME_PERIOD', 'p_Similar_Incidents_Time_Period_ID=' || p_similar_incidents_time_period_id);

      -- MIR_SIMILAR_INCIDENTS_DEV
        select
            xmlconcat(
            --XMLElement("MIR_SIMILAR_INCIDENTS_DEV_ID", M.MIR_SIMILAR_INCIDENTS_DEV_ID),
                case
                    when m.start_date is not null then
                        xmlelement(
                            "startDate",
                            m.start_date
                        )
                    else
                        null
                end,
                case
                    when m.end_date is not null then
                        xmlelement(
                            "endDate",
                            m.end_date
                        )
                    else
                        null
                end,
                case
                    when m.country_sim_inc is not null then
                        xmlelement(
                            "countrySimInc",
                            m.country_sim_inc
                        )
                    else
                        null
                end,
                case
                    when m.eea_ch_tr_sim_inc is not null then
                        xmlelement(
                            "eeaChTrSimInc",
                            m.eea_ch_tr_sim_inc
                        )
                    else
                        null
                end,
                case
                    when m.world_sim_inc is not null then
                        xmlelement(
                            "worldSimInc",
                            m.world_sim_inc
                        )
                    else
                        null
                end,
                case
                    when m.country_sim_dev is not null then
                        xmlelement(
                            "countrySimDev",
                            m.country_sim_dev
                        )
                    else
                        null
                end,
                case
                    when m.eea_ch_tr_sim_dev is not null then
                        xmlelement(
                            "eeaChTrSimDev",
                            m.eea_ch_tr_sim_dev
                        )
                    else
                        null
                end,
                case
                    when m.world_sim_dev is not null then
                        xmlelement(
                            "worldSimDev",
                            m.world_sim_dev
                        )
                    else
                        null
                end
            ),
            m.mir_similar_incidents_period_type_id
        into
            v_result,
            v_mir_similar_incidents_period_type_id
        from
            mir_similar_incidents_period m
        where
            m.mir_similar_incidents_period_id = p_similar_incidents_time_period_id;

      -- Wrap with timePeriodN tag:
      -- Always for timePeriodN (k_SID_TYPE_Time_Period_0)
      -- For timePeriodN-1/2/3 if one of the child fields was not null
        if ( v_mir_similar_incidents_period_type_id = k_sid_type_time_period_0 )
        or ( v_result is not null ) then
            case v_mir_similar_incidents_period_type_id
                when k_sid_type_time_period_0 then
                    select
                        xmlelement(
                            "timePeriodN",
                            v_result
                        )
                    into v_result
                    from
                        dual;

                when k_sid_type_time_period_1 then
                    select
                        xmlelement(
                            "timePeriodN-1",
                            v_result
                        )
                    into v_result
                    from
                        dual;

                when k_sid_type_time_period_2 then
                    select
                        xmlelement(
                            "timePeriodN-2",
                            v_result
                        )
                    into v_result
                    from
                        dual;

                when k_sid_type_time_period_3 then
                    select
                        xmlelement(
                            "timePeriodN-3",
                            v_result
                        )
                    into v_result
                    from
                        dual;

            end case;
        end if;

        return v_result;
    exception
        when no_data_found then
         --LOG_WARN ('GET_SIMILAR_INCIDENTS_TIME_PERIOD', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            return null;
        when others then
         -- Log Error
            log_error('GET_SIMILAR_INCIDENTS_TIME_PERIOD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_similar_incidents_time_period;

   -- Get MIR Mfr Investigation / Similar Incidents
    function get_similar_incidents (
        p_similar_incidents_id in number,
        p_flavour              in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_SIMILAR_INCIDENTS', 'p_Similar_Incidents_ID=' || p_similar_incidents_id);

      -- MIR_SIMILAR_INCIDENTS
        select
            xmlelement(
                "similarIncidents",
                    case
                        when get_flag_yn_code(m.similar_inc_imdrf_codes_annex_a_flag) is not null then
                            xmlelement(
                                "similarIncImdrfCodesAnnexA",
                                get_flag_yn_code(m.similar_inc_imdrf_codes_annex_a_flag)
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when get_flag_yn_code(m.similar_inc_imdrf_codes_annex_c_flag) is not null then
                            xmlelement(
                                "similarIncImdrfCodesAnnexC",
                                get_flag_yn_code(m.similar_inc_imdrf_codes_annex_c_flag)
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when get_flag_yn_code(m.similar_inc_other_repg_codes_flag) is not null then
                            xmlelement(
                                "similarIncOtherReportingCodes",
                                get_flag_yn_code(m.similar_inc_other_repg_codes_flag)
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.similar_inc_other_repg_codes_text is not null then
                            xmlelement(
                                "similarIncOtherReportingCodesText",
                                m.similar_inc_other_repg_codes_text
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.similar_inc_md_codes_choice1_code is not null then
                            xmlelement(
                                "similarIncMdCodesChoice1Code",
                                m.similar_inc_md_codes_choice1_code
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.similar_inc_md_codes_choice1_term is not null then
                            xmlelement(
                                "similarIncMdCodesChoice1Term",
                                m.similar_inc_md_codes_choice1_term
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.similar_inc_root_cause_codes_choice1_code is not null then
                            xmlelement(
                                "similarIncRootCouseCodesChoice1Code",
                                m.similar_inc_root_cause_codes_choice1_code
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.similar_inc_root_cause_codes_choice1_term is not null then
                            xmlelement(
                                "similarIncRootCouseCodesChoice1Term",
                                m.similar_inc_root_cause_codes_choice1_term
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when get_flag_yn_code(m.similar_inc_other_in_house_codes) is not null then
                            xmlelement(
                                "similarIncOtherInHouseCodes",
                                get_flag_yn_code(m.similar_inc_other_in_house_codes)
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when m.similar_inc_other_in_house_codes_text is not null then
                            xmlelement(
                                "similarIncOtherInHouseCodesText",
                                m.similar_inc_other_in_house_codes_text
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.similar_variant is not null then
                            xmlelement(
                                "similarVariant",
                                m.similar_variant
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when m.similar_variant_details is not null then
                            xmlelement(
                                "similarVariantDetails",
                                m.similar_variant_details
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.number_based_on is not null then
                            xmlelement(
                                "numberBasedOn",
                                m.number_based_on
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when m.number_based_on_other_narrative is not null then
                            xmlelement(
                                "numberBasedOnOther",
                                m.number_based_on_other_narrative
                            )
                        else
                            null
                    end,   -- Optional in both Std + Patient HCP
                get_similar_incidents_time_period(m.mir_time_period_sid_id),
                get_similar_incidents_time_period(m.mir_time_period_n1_sid_id),
                get_similar_incidents_time_period(m.mir_time_period_n2_sid_id),
                get_similar_incidents_time_period(m.mir_time_period_n3_sid_id),
                    case
                        when m.how_were_determined is not null then
                            xmlelement(
                                "howWereDetermined",
                                m.how_were_determined
                            )
                        else
                            null
                    end   -- Optional in both Std + Patient HCP         
            )
        into v_result
        from
            mir_similar_incidents m
        where
            mir_similar_incidents_id = p_similar_incidents_id;

        return v_result;
    exception
        when no_data_found then
         --LOG_WARN ('GET_SIMILAR_INCIDENTS', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            return null;
        when others then
         -- Log Error
            log_error('GET_SIMILAR_INCIDENTS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_similar_incidents;

   -- Get MIR Mfr Investigation
    function get_mfr_invest (
        p_mfr_investigation_id in number,
        p_flavour              in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_MFR_INVEST', 'p_Mfr_Investigation_ID=' || p_mfr_investigation_id);

      -- MIR_MFR_INVESTIGATION
        select
            xmlelement(
                "mfr_invest",
                    case
                        when m.mfr_prelim_analysis is not null then
                            xmlelement(
                                "manufacturersPrelimAnalysis",
                                m.mfr_prelim_analysis
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                    case
                        when m.mfr_initial_correc_action_narrative is not null then
                            xmlelement(
                                "manufacturersInitialCorrecAction",
                                m.mfr_initial_correc_action_narrative
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                    case
                        when m.further_investigation_narrative is not null then
                            xmlelement(
                                "furtherInvestigations",
                                m.further_investigation_narrative
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.root_causes is not null then
                            xmlelement(
                                "rootCauses",
                                m.root_causes
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when m.mfr_why_not_reportable is not null then
                            xmlelement(
                                "manufacturersWhyNotReportable",
                                m.mfr_why_not_reportable
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.root_cause_confirmed is not null then
                            xmlelement(
                                "rootCauseConfirmed",
                                m.root_cause_confirmed
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.risk_ass_reviewed is not null then
                            xmlelement(
                                "riskAssReviewed",
                                m.risk_ass_reviewed
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when m.rationale_no_review is not null then
                            xmlelement(
                                "rationaleNoReview",
                                m.rationale_no_review
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                    case
                        when m.risk_ass_adequate is not null then
                            xmlelement(
                                "riskAssAdequate",
                                m.risk_ass_adequate
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                    case
                        when m.risk_ass_results is not null then
                            xmlelement(
                                "riskAssResults",
                                m.risk_ass_results
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
            -- imdrfTypeInvestigationCodeChoice1-8
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_investigation, 1, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_investigation, 2, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_investigation, 3, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_investigation, 4, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_investigation, 5, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_investigation, 6, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_investigation, 7, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_investigation, 8, p_flavour),         
            -- imdrfInvestigationFindingsCodeChoice1-6
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_inv_findings, 1, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_inv_findings, 2, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_inv_findings, 3, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_inv_findings, 4, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_inv_findings, 5, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_inv_findings, 6, p_flavour),  
            -- imdrfInvestigationConclusionCodeChoice1-6
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_inv_conclusion, 1, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_inv_conclusion, 2, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_inv_conclusion, 3, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_inv_conclusion, 4, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_inv_conclusion, 5, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_inv_conclusion, 6, p_flavour),
                xmlelement(
                    "imdrfMissingCodeCauseInvestigation",
                    m.imdrf_missing_code_cause_inv_narrative
                ),
            -- imdrfComponentCodeChoice1-6
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_component, 1, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_component, 2, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_component, 3, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_component, 4, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_component, 5, p_flavour),
                get_mfr_invest_code_choice(m.mir_mfr_investigation_id, k_micc_type_component, 6, p_flavour),
                xmlelement(
                    "imdrfMissingComponentCodes",
                    m.imdrf_missing_comp_codes_narrative
                ),
                    case
                        when p_flavour = k_mir_flavor_std_ec
                             or m.corrective_action_narrative is not null then
                            xmlelement(
                                "correctiveAction",
                                m.corrective_action_narrative
                            )
                        else
                            null
                    end,   -- Always output for Std, but for Patient HCP only output if not null
                    case
                        when m.corrective_action_schedule_narrative is not null then
                            xmlelement(
                                "correctiveActionSchedule",
                                m.corrective_action_schedule_narrative
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                    case
                        when m.mfr_final_comments_narrative is not null then
                            xmlelement(
                                "manufacturersFinalComments",
                                m.mfr_final_comments_narrative
                            )
                        else
                            null
                    end,  -- Optional in both Std + Patient HCP
                get_similar_incidents(m.mir_similar_incidents_id, p_flavour)
            )
        into v_result
        from
            mir_mfr_investigation m
        where
            mir_mfr_investigation_id = p_mfr_investigation_id;

        return v_result;
    exception
        when no_data_found then
         --LOG_WARN ('GET_MFR_INVEST', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
            return null;
        when others then
         -- Log Error
            log_error('GET_MFR_INVEST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mfr_invest;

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
    function get_mir_incident_by_pk (
        p_mir_incident_id in number,
        p_flavour         in number,
        p_obfuscate_mode  in number
    ) return xmltype is
        v_custom  xmltype;
        v_result  xmltype;
        v_flavour number := p_flavour;
    begin
        log_debug('GET_MIR_INCIDENT_BY_PK', 'p_MIR_Incident_ID=' || p_mir_incident_id);
        if v_flavour is null then
         -- Fall back to default Flavour
            begin
                v_flavour := to_number ( global_config.get_value(
                    p_parameter => 'MIR',
                    p_key       => 'DEFAULT_MIR_XML_EXPORT_FLAVOR'
                ) );

            exception
                when others then
                    v_flavour := k_mir_flavor_std_ec;
            end;

        end if;

      -- Dont output custom tags for MIR or Patient HCP, because it's not valid to their XSD Schema
        if p_flavour = k_mir_flavor_analytics_all then
         -- Get custom tags
            v_custom := get_custom_tags_xml_by_pk(p_mir_incident_id);
        end if;

      -- Headers should look like:
      -- <incident version="V5.0 2018-05-30" sCreateTimeStamp="2022-09-13T13:22:52.936775" sFormLanguage="en">
      -- <incident version="V5.0 2018-05-30" sCreateTimeStamp="2022-03-08T13:40:12" sFormLanguage="en" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="Patient-HCP-v1.6.1.xsd">

      -- MIR_INCIDENT
        case p_flavour
            when k_mir_flavor_only_incident then
         -- XML with incident as a top element
                select
                    xmlelement(
                        "incident",
                        xmlattributes(
                            m.version as "version",
                            m.created_date as "sCreateTimeStamp",
                            nvl(m.form_language, 'en') as "sFormLanguage",
                            'http://www.w3.org/2001/XMLSchema-instance' as "xmlns:xsi",   -- Extra attributes for Patient HCP Schema
                            'Patient-HCP-v1.6.3.xsd' as "xsi:noNamespaceSchemaLocation"   -- Extra attributes for Patient HCP Schema
                        ),
                        get_admin_info(mir_admin_info_id, k_mir_flavor_patient_hcp),
                        get_device_info(mir_device_info_id, k_mir_flavor_only_incident),
                        xmlelement(
                            "incident_info",
                            get_clinical_event_info(m.mir_clinical_event_info_id, k_mir_flavor_only_incident),
                                case
                                    when m.mir_patient_info_id is not null then
                                        get_patient_info(m.mir_patient_info_id, k_mir_flavor_only_incident)
                                    else
                                        null
                                end,
                                case
                                    when m.mir_initial_reporter_info_id is not null then
                                        get_initial_reporter_info(m.mir_initial_reporter_info_id, k_mir_flavor_only_incident,
                                                                  p_obfuscate_mode => p_obfuscate_mode)
                                    else
                                        null
                                end
                        ),
                        get_mfr_invest(m.mir_mfr_investigation_id, k_mir_flavor_patient_hcp),
                            case
                                when m.additional_comments_narrative is not null then
                                    xmlelement(
                                        "other_reporting_info",
                                        xmlelement(
                                            "AdditionalComments",
                                            m.additional_comments_narrative
                                        )   -- Optional in both Std + Patient HCP
                                    )
                            end,
                        v_custom
                    )
                into v_result
                from
                    mir_incident m
                where
                    mir_incident_id = p_mir_incident_id;

            when k_mir_flavor_patient_hcp then

            -- Make MHRA Flavour (Patient HCP)
                select
                    xmlconcat(
                        xmlelement(master_id, master_id),
                        xmlelement(revision, revision),
                        xmlelement(
                            "incident",
                              xmlattributes(
                                m.version as "version",
                              m.created_date as "sCreateTimeStamp",
                              nvl(m.form_language, 'en') as "sFormLanguage",
                              'http://www.w3.org/2001/XMLSchema-instance' as "xmlns:xsi",   -- Extra attributes for Patient HCP Schema
                              'Patient-HCP-v1.6.3.xsd' as "xsi:noNamespaceSchemaLocation"   -- Extra attributes for Patient HCP Schema
                            ),
                              get_admin_info(mir_admin_info_id, v_flavour),
                              get_device_info(mir_device_info_id, v_flavour),
                              xmlelement(
                                "incident_info",
                              get_clinical_event_info(m.mir_clinical_event_info_id, v_flavour),
                              case
                                  when m.mir_patient_info_id is not null then
                                            get_patient_info(m.mir_patient_info_id, v_flavour)
                                  else
                                      null
                              end,
                              case
                                  when m.mir_initial_reporter_info_id is not null then
                                            get_initial_reporter_info(m.mir_initial_reporter_info_id, v_flavour,
                                                                      p_obfuscate_mode => p_obfuscate_mode)
                                  else
                                      null
                              end
                            ),
                              get_mfr_invest(m.mir_mfr_investigation_id, v_flavour),
                              case
                                  when m.additional_comments_narrative is not null then
                                        xmlelement(
                                            "other_reporting_info",
                                      xmlelement(
                                                "AdditionalComments",
                                                m.additional_comments_narrative
                                            )   -- Optional in both Std + Patient HCP
                                        )
                              end,
                            v_custom
                        )
                    )
                into v_result
                from
                    mir_incident m
                where
                    mir_incident_id = p_mir_incident_id;

            else

            -- Make Standard Flavour
                select
                    xmlconcat(
                        xmlelement(master_id, master_id),
                        xmlelement(revision, revision),
                        xmlelement(
                            "incident",
                              xmlattributes(
                                m.version as "version",
                              m.created_date as "sCreateTimeStamp",
                              nvl(m.form_language, 'en') as "sFormLanguage"
                            ),
                              get_admin_info(mir_admin_info_id, v_flavour),
                              get_device_info(mir_device_info_id, v_flavour),
                              xmlelement(
                                "incident_info",
                              get_clinical_event_info(m.mir_clinical_event_info_id, v_flavour),
                              case
                                  when m.mir_patient_info_id is not null then
                                            get_patient_info(m.mir_patient_info_id, v_flavour)
                                  else
                                      null
                              end,
                              case
                                  when m.mir_initial_reporter_info_id is not null then
                                            get_initial_reporter_info(m.mir_initial_reporter_info_id, v_flavour,
                                                                      p_obfuscate_mode => p_obfuscate_mode)
                                  else
                                      null
                              end
                            ),
                              get_mfr_invest(m.mir_mfr_investigation_id, v_flavour),
                              case
                                  when m.additional_comments_narrative is not null then
                                        xmlelement(
                                            "other_reporting_info",
                                      xmlelement(
                                                "AdditionalComments",
                                                m.additional_comments_narrative
                                            )   -- Optional in both Std + Patient HCP
                                        )
                              end,
                            v_custom
                        )
                    )
                into v_result
                from
                    mir_incident m
                where
                    mir_incident_id = p_mir_incident_id;

        end case;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MIR_INCIDENT_BY_PK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mir_incident_by_pk;

   -- Overload GET_MIR_INCIDENT_BY_PK wrapper without p_Obfuscate_Mode
    function get_mir_incident_by_pk (
        p_mir_incident_id in number,
        p_flavour         in number
    ) return xmltype is
    begin
        log_warn('GET_MIR_INCIDENT_BY_PK', 'Use of deprecated GET_MIR_INCIDENT_BY_PK #1 function without specifying Flavour, for p_MIR_Incident_ID=' || p_mir_incident_id
        );
        return get_mir_incident_by_pk(
            p_mir_incident_id => p_mir_incident_id,
            p_flavour         => p_flavour,
            p_obfuscate_mode  => null
        );

    end get_mir_incident_by_pk;

   -- Overload GET_MIR_INCIDENT_BY_PK without Flavour + Obfuscate mode
    function get_mir_incident_by_pk (
        p_mir_incident_id in number
    ) return xmltype is
    begin
        log_warn('GET_MIR_INCIDENT_BY_PK', 'Use of deprecated GET_MIR_INCIDENT_BY_PK #2 function without specifying Flavour, for p_MIR_Incident_ID=' || p_mir_incident_id
        );
        return get_mir_incident_by_pk(
            p_mir_incident_id => p_mir_incident_id,
            p_flavour         => null,
            p_obfuscate_mode  => null
        );

    end get_mir_incident_by_pk;

   -- Get a MIR Incident Report XML from a GOM Process Master_ID and a Revision ID
    function get_mir_incident (
        p_master_id      in number,
        p_revision       in number,
        p_flavour        in number,
        p_obfuscate_mode in number
    ) return xmltype is
        v_mir_incident_id number;
        v_result          xmltype;
    begin
        log_debug('GET_MIR_INCIDENT', 'BEGIN p_Master_ID='
                                      || p_master_id
                                      || ', p_Revision='
                                      || p_revision
                                      || ', p_Obfuscate_Mode='
                                      || p_obfuscate_mode);
      
      -- Get the Master_ID + Revision_ID for this Incident ID
        select
            mir_incident_id
        into v_mir_incident_id
        from
                 mir_incident i
            join gom_process_master gpm on i.master_id = gpm.master_id
                                           and i.revision = gpm.revision
                                           and gpm.current_revision = 1
        where
            i.master_id = p_master_id;

        v_result := get_mir_incident_by_pk(
            p_mir_incident_id => v_mir_incident_id,
            p_flavour         => p_flavour,
            p_obfuscate_mode  => p_obfuscate_mode
        );

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MIR_INCIDENT',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mir_incident;

   -- Overload GET_MIR_INCIDENT (Master_ID + Revision) wrapper without Obfuscate_Mode
    function get_mir_incident (
        p_master_id in number,
        p_revision  in number,
        p_flavour   in number
    ) return xmltype is
    begin
        log_warn('GET_MIR_INCIDENT', 'Use of deprecated GET_MIR_INCIDENT #3 function without specifying Obfuscation Mode, for p_Master_ID='
                                     || p_master_id
                                     || ', p_Revision='
                                     || p_revision);
        return get_mir_incident(
            p_master_id      => p_master_id,
            p_revision       => p_revision,
            p_flavour        => null,
            p_obfuscate_mode => null
        );

    end get_mir_incident;

   -- Overload GET_MIR_INCIDENT (Master_ID + Revision) without Flavour + Obfuscate_Mode
    function get_mir_incident (
        p_master_id in number,
        p_revision  in number
    ) return xmltype is
    begin
        log_warn('GET_MIR_INCIDENT', 'Use of deprecated GET_MIR_INCIDENT #4 function without specifying Obfuscation Mode nor Flavour, for p_Master_ID='
                                     || p_master_id
                                     || ', p_Revision='
                                     || p_revision);
        return get_mir_incident(
            p_master_id      => p_master_id,
            p_revision       => p_revision,
            p_flavour        => null,
            p_obfuscate_mode => null
        );

    end get_mir_incident;

   -- Get a MIR Incident Report XML from a GOM Process Master_ID - latest revision
    function get_mir_incident (
        p_master_id      in number,
        p_flavour        in number,
        p_obfuscate_mode in number
    ) return xmltype is
        v_mir_incident_id number;
        v_result          xmltype;
    begin
        log_debug('GET_MIR_INCIDENT', 'BEGIN p_Master_ID=' || p_master_id);
      
      -- Get the Master_ID + Revision_ID for this Incident ID
   --   SELECT MIR_INCIDENT_ID
   --   INTO  v_mir_incident_id
   --   FROM  MIR_INCIDENT M
   --   WHERE MASTER_ID = p_Master_ID
   --   AND   REVISION = p_Revision;   

      -- Get the latest version having the latest revision
        select
            src.mir_incident_id
        into v_mir_incident_id
        from
            (
                select
                    i.mir_incident_id,
                    i.revision,
                    row_number()
                    over(partition by gpm.master_id
                         order by
                             gpm.current_revision desc, gpm.revision desc
                    ) rn
                from
                         mir_incident i
                    join gom_process_master gpm on i.master_id = gpm.master_id
                                                   and i.revision = gpm.revision
                                                   and gpm.current_revision = 1
                where
                    i.master_id = p_master_id
            ) src
        where
            src.rn = 1;

        v_result := get_mir_incident_by_pk(
            p_mir_incident_id => v_mir_incident_id,
            p_flavour         => p_flavour,
            p_obfuscate_mode  => p_obfuscate_mode
        );

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_MIR_INCIDENT',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_mir_incident;

   -- Overload GET_MIR_INCIDENT (Master_ID) without Obfuscation mode
    function get_mir_incident (
        p_master_id in number,
        p_flavour   in number
    ) return xmltype is
    begin
        log_warn('GET_MIR_INCIDENT', 'Use of deprecated GET_MIR_INCIDENT function #5 without specifying Obfuscation mode, for p_Master_ID=' || p_master_id
        );
        return get_mir_incident(
            p_master_id      => p_master_id,
            p_flavour        => p_flavour,
            p_obfuscate_mode => null
        );

    end get_mir_incident;

   -- Overload GET_MIR_INCIDENT (Master_ID) without Flavour + Obfuscation mode
    function get_mir_incident (
        p_master_id in number
    ) return xmltype is
    begin
        log_warn('GET_MIR_INCIDENT', 'Use of deprecated GET_MIR_INCIDENT function #6 without specifying Obfuscation mode nor Flavour, for p_Master_ID=' || p_master_id
        );
        return get_mir_incident(
            p_master_id      => p_master_id,
            p_flavour        => null,
            p_obfuscate_mode => null
        );

    end get_mir_incident;

   -- ************************************ MESSAGE WRAPPED VERSIONS ************************************

    function wrap_halo_msg (
        p_mir_xml in xmltype
    ) return xmltype is
        v_halo_xml xmltype;
    begin
        log_debug('WRAP_HALO_MSG', 'BEGIN');

      -- Finally wrap as HALO message
        log_debug('WRAP_HALO_MSG', 'Wrap as HALO_message');
        select
            xmlelement(
                "HALO_message",
                xmlelement(
                    "MIR_messages",
                    p_mir_xml
                )
            )
        into v_halo_xml
        from
            dual;

        return v_halo_xml;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('WRAP_HALO_MSG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end wrap_halo_msg;

    function get_halo_mir_msg_by_pk (
        p_mir_incident_id in number,
        p_flavour         in number,
        p_obfuscate_mode  in number
    ) return xmltype is
        v_mir_xml  xmltype;
        v_halo_xml xmltype;
    begin
        log_debug('GET_HALO_MIR_MSG_BY_PK', 'BEGIN p_MIR_Incident_ID='
                                            || p_mir_incident_id
                                            || ', p_Flavour='
                                            || p_flavour
                                            || ', p_Obfuscate_Mode='
                                            || p_obfuscate_mode);

        v_mir_xml := get_mir_incident_by_pk(
            p_mir_incident_id => p_mir_incident_id,
            p_flavour         => p_flavour,
            p_obfuscate_mode  => p_obfuscate_mode
        );

        v_halo_xml := wrap_halo_msg(v_mir_xml);
        return v_halo_xml;
    exception
        when others then
         -- Log Error
            log_error('GET_HALO_MIR_MSG_BY_PK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_halo_mir_msg_by_pk;

   -- Overload GET_HALO_MIR_MSG_BY_PK without Obfuscate_Mode
    function get_halo_mir_msg_by_pk (
        p_mir_incident_id in number,
        p_flavour         in number
    ) return xmltype is
    begin
        log_warn('GET_HALO_MIR_MSG_BY_PK', 'Use of deprecated GET_HALO_MIR_MSG_BY_PK function without specifying Flavour, for p_MIR_Incident_ID='
                                           || p_mir_incident_id
                                           || ', p_Flavour='
                                           || p_flavour);
        return get_halo_mir_msg_by_pk(
            p_mir_incident_id => p_mir_incident_id,
            p_flavour         => null,
            p_obfuscate_mode  => null
        );

    end get_halo_mir_msg_by_pk;

   -- Overload GET_HALO_MIR_MSG_BY_PK without Flavour + Obfuscate_Mode
    function get_halo_mir_msg_by_pk (
        p_mir_incident_id in number
    ) return xmltype is
    begin
        log_warn('GET_HALO_MIR_MSG_BY_PK', 'Use of deprecated GET_HALO_MIR_MSG_BY_PK function without specifying Flavour, for p_MIR_Incident_ID=' || p_mir_incident_id
        );
        return get_halo_mir_msg_by_pk(
            p_mir_incident_id => p_mir_incident_id,
            p_flavour         => null,
            p_obfuscate_mode  => null
        );

    end get_halo_mir_msg_by_pk;

    function get_halo_mir_msg (
        p_master_id      in number,
        p_revision       in number,
        p_flavour        in number,
        p_obfuscate_mode in number
    ) return xmltype is
        v_pk       number;
        v_halo_xml xmltype;
    begin
        log_debug('GET_HALO_MIR_MSG', 'BEGIN p_Master_ID='
                                      || p_master_id
                                      || ', p_Revision='
                                      || p_revision
                                      || ', p_Flavour='
                                      || p_flavour
                                      || ', p_Obfuscate_Mode='
                                      || p_obfuscate_mode);
      
      -- Get the Master_ID + Revision_ID for this Incident ID
        select
            mir_incident_id
        into v_pk
        from
            mir_incident m
        where
                master_id = p_master_id
            and revision = p_revision;

        log_debug('GET_HALO_MIR_MSG', 'Invoking GET_HALO_MIR_MSG for v_PK=' || v_pk);
        v_halo_xml := get_halo_mir_msg_by_pk(v_pk, p_flavour);
        return v_halo_xml;
    exception
        when others then
         -- Log Error
            log_error('GET_HALO_MIR_MSG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_halo_mir_msg;

   -- Overload GET_HALO_MIR_MSG (Master_ID + Revision) without Obfuscation Mode
    function get_halo_mir_msg (
        p_master_id in number,
        p_revision  in number,
        p_flavour   in number
    ) return xmltype is
    begin
        log_warn('GET_HALO_MIR_MSG', 'Use of deprecated GET_HALO_MIR_MSG function without specifying Flavour, for p_Master_ID='
                                     || p_master_id
                                     || ', p_Revision='
                                     || p_revision
                                     || ', p_Flavour='
                                     || p_flavour);

        return get_halo_mir_msg(
            p_master_id      => p_master_id,
            p_revision       => p_revision,
            p_flavour        => null,
            p_obfuscate_mode => null
        );

    end get_halo_mir_msg;

   -- Overload GET_HALO_MIR_MSG (Master_ID + Revision) without Obfuscation Mode + Flavour
    function get_halo_mir_msg (
        p_master_id in number,
        p_revision  in number
    ) return xmltype is
    begin
        log_warn('GET_HALO_MIR_MSG', 'Use of deprecated GET_HALO_MIR_MSG function without specifying Flavour, for p_Master_ID='
                                     || p_master_id
                                     || ', p_Revision='
                                     || p_revision);
        return get_halo_mir_msg(
            p_master_id      => p_master_id,
            p_revision       => p_revision,
            p_flavour        => null,
            p_obfuscate_mode => null
        );

    end get_halo_mir_msg;

   -- Wrapper to get latest version by Master ID only
    function get_halo_mir_msg (
        p_master_id      in number,
        p_flavour        in number,
        p_obfuscate_mode in number
    ) return xmltype is
        v_pk       number;
        v_halo_xml xmltype;
    begin
        log_debug('GET_HALO_MIR_MSG', 'BEGIN p_Master_ID='
                                      || p_master_id
                                      || ', p_Flavour='
                                      || p_flavour
                                      || ', p_Obfuscate_Mode='
                                      || p_obfuscate_mode);
      
      -- Get the latest version having the latest revision
        select
            src.mir_incident_id
        into v_pk
        from
            (
                select
                    i.mir_incident_id,
                    i.revision,
                    row_number()
                    over(partition by i.master_id
                         order by
                             i.revision desc
                    ) rn
                from
                    mir_incident i
                where
                    i.master_id = p_master_id
            ) src
        where
            src.rn = 1;

        log_debug('GET_HALO_MIR_MSG', 'Invoking GET_HALO_MIR_MSG for v_PK=' || v_pk);
        v_halo_xml := get_halo_mir_msg_by_pk(v_pk, p_flavour);
        log_debug('GET_HALO_MIR_MSG', 'Return result');
        return v_halo_xml;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_HALO_MIR_MSG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_halo_mir_msg;

   -- Overload GET_HALO_MIR_MSG (Master_ID) without Obfuscation Mode
    function get_halo_mir_msg (
        p_master_id in number,
        p_flavour   in number
    ) return xmltype is
    begin
        log_warn('GET_HALO_MIR_MSG', 'Use of deprecated GET_HALO_MIR_MSG function without specifying Flavour, for p_Master_ID='
                                     || p_master_id
                                     || ', p_Flavour='
                                     || p_flavour);
        return get_halo_mir_msg(
            p_master_id      => p_master_id,
            p_flavour        => null,
            p_obfuscate_mode => null
        );

    end get_halo_mir_msg;

   -- Overload GET_HALO_MIR_MSG (Master_ID) without Obfuscation Mode + Flavour
    function get_halo_mir_msg (
        p_master_id in number
    ) return xmltype is
    begin
        log_warn('GET_HALO_MIR_MSG', 'Use of deprecated GET_HALO_MIR_MSG function without specifying Flavour, for p_Master_ID=' || p_master_id
        );
        return get_halo_mir_msg(
            p_master_id      => p_master_id,
            p_flavour        => null,
            p_obfuscate_mode => null
        );

    end get_halo_mir_msg;

   -- Wrapper to get by a list of Master IDs
    function get_halo_mir_msg (
        p_master_id_list in varchar2,
        p_flavour        in number,
        p_obfuscate_mode in number
    ) return xmltype is
        v_mir_xml  xmltype;
        v_halo_xml xmltype;
    begin
        log_debug('GET_HALO_MIR_MSG', 'BEGIN p_Master_ID_List='
                                      || p_master_id_list
                                      || ', p_Flavour='
                                      || p_flavour
                                      || ', p_Obfuscate_Mode='
                                      || p_obfuscate_mode);

        select
            xmlagg(get_mir_incident(
                p_master_id      => t.column_value,
                p_flavour        => p_flavour,
                p_obfuscate_mode => p_obfuscate_mode
            ))
        into v_mir_xml
        from
            table ( halo_db_util.list_to_table(p_master_id_list) ) t;

      -- Pass the parcel, in reverse...
        log_debug('GET_HALO_MIR_MSG', 'Wrapping 1 level...');
        v_halo_xml := wrap_halo_msg(v_mir_xml);
        return v_halo_xml;
    exception
        when others then
         -- Log Error
            log_error('GET_HALO_MIR_MSG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_halo_mir_msg;

   -- Overload GET_HALO_MIR_MSG (Master_ID) without Obfuscate_Mode
    function get_halo_mir_msg (
        p_master_id_list in varchar2,
        p_flavour        in number
    ) return xmltype is
    begin
        log_warn('GET_HALO_MIR_MSG', 'Use of deprecated GET_HALO_MIR_MSG function without specifying Flavour, for p_Master_ID_List='
                                     || p_master_id_list
                                     || ', p_Flavour='
                                     || p_flavour);
        return get_halo_mir_msg(
            p_master_id_list => p_master_id_list,
            p_flavour        => null,
            p_obfuscate_mode => null
        );

    end get_halo_mir_msg;

   -- Overload GET_HALO_MIR_MSG (Master_ID) without Flavour + Obfuscate_Mode
    function get_halo_mir_msg (
        p_master_id_list in varchar2
    ) return xmltype is
    begin
        log_warn('GET_HALO_MIR_MSG', 'Use of deprecated GET_HALO_MIR_MSG function without specifying Flavour, for p_Master_ID_List=' || p_master_id_list
        );
        return get_halo_mir_msg(
            p_master_id_list => p_master_id_list,
            p_flavour        => null,
            p_obfuscate_mode => null
        );

    end get_halo_mir_msg;

end mir_export_xml;
/

