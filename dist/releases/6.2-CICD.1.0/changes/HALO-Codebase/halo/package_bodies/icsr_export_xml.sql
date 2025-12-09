-- liquibase formatted sql
-- changeset HALO:1764324744911 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\icsr_export_xml.sql
-- sqlcl_snapshot src/database/halo/package_bodies/icsr_export_xml.sql:null:af41d751a7752b2ac94f4061dc237ddacb4c5946:create

create or replace package body halo.icsr_export_xml as
/******************************************************************************
   NAME:       ICSR_EXPORT_XML
   PURPOSE:    Export of ICSRs in XML format
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.41       2022/08/11  lomaxd     6. Fixed tag name typo for C_3_2-SENDER_ORG.
   1.4        2022/03/27  PSP        Updated c_2_r_4 to align with new code list configuration
   1.3        2022/01/12  lomaxd     4. Changed custom fields to come from GOM_MASTER_METADATA instead of ADR_SAFETY_REPORT_FIELD
   1.2        2021/10/11  Lomaxd     3. Added MHRA custom fields dynamically inserted
   1.1        2021/09/15  Lomaxd     2. Added MHRA extension fields
   1.0        2021/07/29  lomaxd     1. Created this package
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

   -- *************************************************** MAIN CODE ***************************************************

   -- Get C.1.6.1.r = Documents Held by Sender (repeatable)
    function get_icsr_c_1_6_1_documents (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_C_1_6_1_DOCUMENTS', 'BEGIN p_ICSR_Master_ID='
                                                || p_icsr_master_id
                                                || ', p_ICSR_Revision='
                                                || p_icsr_revision);

      -- GOM_E2BR3_C_1_6_1_R = DOCUMENT
        select
            xmlelement(
                "C_1_6_1_R-DOCUMENTS",
                xmlagg(xmlelement(
                    "C_1_6_1_R-DOCUMENT",
                       xmlelement(
                        "C_1_6_1_R_1-DOCUMENTS_HELD_BY_SENDER",
                        i.c_1_6_1_r_1
                    )
                      --XMLElement("C_1_6_1_R_2-INCLUDED_DOCUMENTS", I.C_1_6_1_R_2)  -- BLOB
                ))
            )
        into v_result
        from
            gom_e2br3_c_1_6_1_r i
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_C_1_6_1_DOCUMENTS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_c_1_6_1_documents;

   -- Get C.1.9.1.r - Other Case Identifiers (repeatable)
    function get_icsr_c_1_9_1_other_case_identifiers (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_C_1_9_1_OTHER_CASE_IDENTIFIERS', 'BEGIN p_ICSR_Master_ID='
                                                             || p_icsr_master_id
                                                             || ', p_ICSR_Revision='
                                                             || p_icsr_revision);

      -- GOM_E2BR3_C_1_9_1_R = OTHER_CASE_IDENTIFIER
        select
            xmlelement(
                "C_1_9_1_R-OTHER_CASE_IDENTIFIERS",
                xmlagg(xmlelement(
                    "C_1_9_1_R-OTHER_CASE_IDENTIFIER",
                       xmlelement(
                        "C_1_9_1_R_1-OTHER_CASE_IDENTIFIER",
                        i.c_1_9_1_r_1
                    ),
                       xmlelement(
                        "C_1_9_1_R_2-CASE_IDENTIFIER",
                        i.c_1_9_1_r_2
                    )
                ))
            )
        into v_result
        from
            gom_e2br3_c_1_9_1_r i
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_C_1_9_1_OTHER_CASE_IDENTIFIERS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_c_1_9_1_other_case_identifiers;

   -- Get C.1.10.r - Linked Reports (repeatable)
    function get_icsr_c_1_10_r_linked_reports (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_C_1_10_r_LINKED_REPORTS', 'BEGIN p_ICSR_Master_ID='
                                                      || p_icsr_master_id
                                                      || ', p_ICSR_Revision='
                                                      || p_icsr_revision);

      -- GOM_E2BR3_C_1_10_R = LINKED_REPORT
        select
            xmlelement(
                "C_1_10_R-LINKED_REPORTS",
                xmlagg(xmlelement(
                    "C_1_10_R-LINKED_REPORT",
                       xmlelement(
                        "C_1_10_R-LINKED_REPORT_IDENTIFIER",
                        i.c_1_10_r
                    )
                ))
            )
        into v_result
        from
            gom_e2br3_c_1_10_r i
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_C_1_10_r_LINKED_REPORTS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_c_1_10_r_linked_reports;

   -- Get C.1 = Identification of the ICSR (1:1)
    function get_icsr_c_1_ident (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_documents   xmltype;
        v_ocis        xmltype;
        v_linked_reps xmltype;
        v_result      xmltype;
    begin
        log_debug('GET_ICSR_C_1_IDENT', 'BEGIN p_ICSR_Master_ID='
                                        || p_icsr_master_id
                                        || ', p_ICSR_Revision='
                                        || p_icsr_revision);

      -- Build child sections
        v_documents := get_icsr_c_1_6_1_documents(p_icsr_master_id, p_icsr_revision);
        v_ocis := get_icsr_c_1_9_1_other_case_identifiers(p_icsr_master_id, p_icsr_revision);
        v_linked_reps := get_icsr_c_1_10_r_linked_reports(p_icsr_master_id, p_icsr_revision);
      
      -- GOM_E2BR3_C = SAFETY_REPORT + SENDER + STUDY
        select
            xmlelement(
                "C-IDENT",
                xmlelement(
                    id,
                    to_char(id)
                ),
                xmlelement(
                    revision,
                    to_char(revision)
                ),
                xmlelement(
                    master_id,
                    to_char(master_id)
                ),
                xmlelement(
                    "C_1_1-SAFETY_REPORT_IDENTIFIER",
                    c_1_1
                ),
                xmlelement(
                    "C_1_2-CREATION_DATE",
                    c_1_2
                ),
                xmlelement(
                    "C_1_3-REPORT_TYPE",
                    to_char(c_1_3)
                ),
                xmlelement(
                    "C_1_4-FIRST_RECEIVED_DATE",
                    c_1_4
                ),
                xmlelement(
                    "C_1_5-MOST_RECENT_INFO_DATE",
                    c_1_5
                ),
                xmlelement(
                    "C_1_6_1-ADDITIONAL_DOCUMENTS_FLAG",
                    c_1_6_1
                ),
                xmlelement(
                    "C_1_7-LOCAL_CRITERIA_FULFILLED_FLAG",
                    c_1_7
                ),
                xmlelement(
                    "C_1_8_1-CASE_REPORT_IDENTIFIER",
                    c_1_8_1
                ),
                xmlelement(
                    "C_1_8_2-FIRST_SENDER_FLAG",
                    to_char(c_1_8_2)
                ),
                xmlelement(
                    "C_1_9_1-OTHER_CASE_IDENTIFIERS",
                    c_1_9_1
                ),
                xmlelement(
                    "C_1_11_1-REPORT_NULL_AMEND",
                    to_char(c_1_11_1)
                ),
                xmlelement(
                    "C_1_11_2-REASON_FOR_NULL_AMEND",
                    c_1_11_2
                ),
                v_documents,
                v_ocis,
                v_linked_reps
                  --   --'C_1_6_1_R_1' VALUE C_1_6_1_R_1,   -- TO BE DELETED
                  --   --'C_1_6_1_R_2' VALUE C_1_6_1_R_2,   -- TO BE DELETED
                  --   'UNBLINDED_CASE' VALUE to_char(UNBLINDED_CASE),
                  --   'UNBLINDED_DATA' VALUE to_char(UNBLINDED_DATA),
                  --   'INVALID_CASE' VALUE to_char(INVALID_CASE),
                  --   'CATEGORY' VALUE to_char(CATEGORY)
                  --   --'C_3_1_KR_1' VALUE to_char(C_3_1_KR_1),   -- UNKNOWN
                  --   --'C_5_4_KR_1' VALUE to_char(C_5_4_KR_1)   -- UNKNOWN
            )
        into v_result
        from
            gom_e2br3_c
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_C_1_IDENT',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_c_1_ident;

   -- Get ICSR Custom fields
    function get_icsr_custom_fields (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_CUSTOM_FIELDS',
                  'BEGIN p_ICSR_Master_ID='
                  || to_char(p_icsr_master_id)
                  || ', p_ICSR_Revision='
                  || to_char(p_icsr_revision));

   --   -- Get the field names as tag names, nest the field values
   --   SELECT XMLAgg(
   --             XMLELEMENT(EVALNAME(FIELD_NAME), FIELD_VALUE)
   --             )
   --     INTO  v_result
   --     FROM  HALO.ADR_SAFETY_REPORT_FIELD SRC
   --     WHERE SRC.ADR_SAFETY_REPORT_ID = p_ICSR_ID;

      -- Get the field names as tag names, nest the field values
        select
            xmlagg(xmlelement(
                evalname(dataelement_name),
                   dataelement_value
            ))
        into v_result
        from
            halo.gom_master_metadata src
        where
                src.master_id = p_icsr_master_id
            and src.master_revision = p_icsr_revision
            and src.score_type = 3;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_CUSTOM_FIELDS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_custom_fields;

   -- Get C.2.r - Reporter (Primary Source) (repeatable)
    function get_icsr_c_2_r_reporters (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_C_2_R_REPORTERS', 'BEGIN p_ICSR_Master_ID='
                                              || p_icsr_master_id
                                              || ', p_ICSR_Revision='
                                              || p_icsr_revision);

      -- GOM_E2BR3_C_2_R = REPORTER
        select
            xmlelement(
                "C_2_R-REPORTERS",
                xmlagg(xmlelement(
                    "C_2_R-REPORTER",
                       xmlelement(
                        "C_2_R_1_1-TITLE",
                        i.c_2_r_1_1
                    ),
                       xmlelement(
                        "C_2_R_1_2-GIVEN_NAME",
                        i.c_2_r_1_2
                    ),
                       xmlelement(
                        "C_2_R_1_3-MIDDLE_NAME",
                        i.c_2_r_1_3
                    ),
                       xmlelement(
                        "C_2_R_1_4-FAMILY_NAME",
                        i.c_2_r_1_4
                    ),
                       xmlelement(
                        "C_2_R_2_1-ORGANISATION",
                        i.c_2_r_2_1
                    ),
                       xmlelement(
                        "C_2_R_2_2-DEPARTMENT",
                        i.c_2_r_2_2
                    ),
                       xmlelement(
                        "C_2_R_2_3-STREET_ADDRESS",
                        i.c_2_r_2_3
                    ),
                       xmlelement(
                        "C_2_R_2_4-CITY",
                        i.c_2_r_2_4
                    ),
                       xmlelement(
                        "C_2_R_2_5-STATE_OR_PROVINCE",
                        i.c_2_r_2_5
                    ),
                       xmlelement(
                        "C_2_R_2_6-POSTCODE",
                        i.c_2_r_2_6
                    ),
                       xmlelement(
                        "C_2_R_2_7-TELEPHONE",
                        i.c_2_r_2_7
                    ),
                       xmlelement(
                        "C_2_R_3-COUNTRY_CODE",
                        i.c_2_r_3
                    ),
                       xmlelement(
                        "C_2_R_4-QUALIFICATION",
                       nvl(gom_lv.lv_numval2, i.c_2_r_4)
                    ),
                       xmlelement(
                        "C_2_R_5-PRIMARY_SOURCE_FOR_REG_PURPOSE_FLAG",
                       to_char(i.c_2_r_5)
                    ), -- This code list uses custom, internal IDs and null Flavours
                       xmlelement(
                        reporter_email_address,
                        i.reporteremailaddress
                    )
                      --'C_2_R_4_KR_1' VALUE to_char(I.C_2_R_4_KR_1)
                ))
            )
        into v_result
        from
            gom_e2br3_c_2_r i
            left join gom_lv on lv_refid = 507
                                and to_char(lv_numval1) = c_2_r_4
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_C_2_R_REPORTERS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_c_2_r_reporters;

   -- Get C.3 - Sender (1:1)
    function get_icsr_c_3_sender (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_C_3_SENDER', 'BEGIN p_ICSR_Master_ID='
                                         || p_icsr_master_id
                                         || ', p_ICSR_Revision='
                                         || p_icsr_revision);

      -- GOM_E2BR3_C = SAFETY_REPORT + SENDER + STUDY
        select
            xmlelement(
                "C_3-SENDER",
                xmlelement(
                    "C_3_1-SENDER_TYPE",
                    to_char(c_3_1)
                ),
                xmlelement(
                    "C_3_2-SENDER_ORG",
                    c_3_2
                ),
                xmlelement(
                    "C_3_3_1-SENDER_DEPT",
                    c_3_3_1
                ),
                xmlelement(
                    "C_3_3_2-SENDER_TITLE",
                    c_3_3_2
                ),
                xmlelement(
                    "C_3_3_3-SENDER_GIVEN_NAME",
                    c_3_3_3
                ),
                xmlelement(
                    "C_3_3_4-SENDER_MIDDLE_NAME",
                    c_3_3_4
                ),
                xmlelement(
                    "C_3_3_5-SENDER_FAMILY_NAME",
                    c_3_3_5
                ),
                xmlelement(
                    "C_3_4_1-SENDER_STREET_ADDRESS",
                    c_3_4_1
                ),
                xmlelement(
                    "C_3_4_2-SENDER_CITY",
                    c_3_4_2
                ),
                xmlelement(
                    "C_3_4_3-SENDER_STATE_OR_PROVINCE",
                    c_3_4_3
                ),
                xmlelement(
                    "C_3_4_4-SENDER_POSTCODE",
                    c_3_4_4
                ),
                xmlelement(
                    "C_3_4_5-SENDER_COUNTRY_CODE",
                    c_3_4_5
                ),
                xmlelement(
                    "C_3_4_6-SENDER_TELEPHONE",
                    c_3_4_6
                ),
                xmlelement(
                    "C_3_4_7-SENDER_FAX",
                    c_3_4_7
                ),
                xmlelement(
                    "C_3_4_8-SENDER_EMAIL",
                    c_3_4_8
                )
            )
        into v_result
        from
            gom_e2br3_c i
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_C_3_SENDER',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_c_3_sender;

   -- Get C.4 - Literature References
    function get_icsr_c_4_literature_references (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_C_4_LITERATURE_REFERENCES', 'BEGIN p_ICSR_Master_ID='
                                                        || p_icsr_master_id
                                                        || ', p_ICSR_Revision='
                                                        || p_icsr_revision);

      -- GOM_E2BR3_C_4_R = LITERATURE_REFERENCE
        select
            xmlelement(
                "C_4-LITERATURE_REFERENCES",
                xmlagg(xmlelement(
                    "C_4_R-LITERATURE_REFERENCE",
                       xmlelement(
                        id,
                       to_char(i.id)
                    ),
                       xmlelement(
                        master_id,
                       to_char(i.master_id)
                    ),
                       xmlelement(
                        revision,
                       to_char(i.revision)
                    ),
                       xmlelement(
                        "C_4_R_1-LITERATURE_REFERENCE",
                        i.c_4_r_1
                    ),
               --XMLElement ("C_4_R_2", I.C_4_R_2),  -- CLOB
                       xmlelement(
                        "C_4_R_2-FILE_NAME",
                        i.c_4_r_2_file_name
                    ),
                       xmlelement(
                        "C_4_R_2-MEDIA_TYPE",
                        i.c_4_r_2_media_type
                    )
                ))
            )
        into v_result
        from
            gom_e2br3_c_4_r i
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_C_4_LITERATURE_REFERENCES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_c_4_literature_references;

   -- Get C.5.1.r - Study Registration (repeatable)
    function get_icsr_c_5_1_r_study_registrations (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_C_5_1_R_STUDY_REGISTRATIONS', 'BEGIN p_ICSR_Master_ID='
                                                          || p_icsr_master_id
                                                          || ', p_ICSR_Revision='
                                                          || p_icsr_revision);

      -- GOM_E2BR3_C_5_1_r = STUDY_REGISTRATION
        select
            xmlelement(
                "C_5_1_R-STUDY_REGISTRATIONS",
                xmlagg(xmlelement(
                    "C_5_1_R-STUDY_REGISTRATION",
                       xmlelement(
                        id,
                       to_char(i.id)
                    ),
                       xmlelement(
                        master_id,
                       to_char(i.master_id)
                    ),
                       xmlelement(
                        revision,
                       to_char(i.revision)
                    ),
                       xmlelement(
                        "C_5_1_R_1-STUDY_REGISTRATION_NUMBER",
                        i.c_5_1_r_1
                    ),
                       xmlelement(
                        "C_5_1_R_2-STUDY_REGISTRATION_COUNTRY",
                        i.c_5_1_r_2
                    ),
                       xmlelement(
                        "C_5_1_R_3-STUDY_REGISTRATION_TYPE",
                        g.lv_charval1
                    )    --HLP-6315
                ))
            )
        into v_result
        from
                 gom_e2br3_c_5_1_r i
            join gom_lv g on g.lv_refid = 1004              --HLP-6315 
                             and g.lv_numval1 = i.c_5_1_r_3
        where
                i.master_id = p_icsr_master_id
            and i.revision = p_icsr_revision;
        --AND   ROWNUM = 1;  -- DL: Fix with Agg
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_C_5_1_R_STUDY_REGISTRATIONS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_c_5_1_r_study_registrations;

   -- Get C.5 - Study (1:1)
    function get_icsr_c_5_study (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_study_regs xmltype;
        v_result     xmltype;
    begin
        log_debug('GET_ICSR_C_5_STUDY', 'BEGIN p_ICSR_Master_ID='
                                        || p_icsr_master_id
                                        || ', p_ICSR_Revision='
                                        || p_icsr_revision);
      
      -- Get Study Registrations
        v_study_regs := get_icsr_c_5_1_r_study_registrations(p_icsr_master_id, p_icsr_revision);

      -- GOM_E2BR3_C = STUDY
        select
            xmlelement(
                "C_5-STUDY",
                xmlelement(
                    id,
                    to_char(i.id)
                ),
                xmlelement(
                    master_id,
                    to_char(i.master_id)
                ),
                xmlelement(
                    revision,
                    to_char(i.revision)
                ),
                xmlelement(
                    "C_5_2-STUDY_NAME",
                    c_5_2
                ),
                xmlelement(
                    "C_5_3-SPONSOR_STUDY_NUMBER",
                    c_5_3
                ),
                xmlelement(
                    "C_5_4-STUDY_TYPE",
                    to_char(c_5_4)
                ),
                v_study_regs
            )
        into v_result
        from
            gom_e2br3_c i
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_C_5_STUDY',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_c_5_study;

   -- Get D.7.1.r - PATIENT_MEDICAL_HISTORY (repeatable)
    function get_icsr_d_7_1_r_patient_medical_histories (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_D_7_1_r_PATIENT_MEDICAL_HISTORIES', 'BEGIN p_ICSR_Master_ID='
                                                                || p_icsr_master_id
                                                                || ', p_ICSR_Revision='
                                                                || p_icsr_revision);
      
      -- D.7.1.r - PATIENT_MEDICAL_HISTORY
        select
            xmlelement(
                "D_7_1_r-PATIENT_MEDICAL_HISTORIES",
                xmlagg(xmlelement(
                    "D_7_1_r-PATIENT_MEDICAL_HISTORY",
                       xmlelement(
                        id,
                       to_char(i.id)
                    ),
                       xmlelement(
                        master_id,
                       to_char(i.master_id)
                    ),
                       xmlelement(
                        revision,
                       to_char(i.revision)
                    ),
                       xmlelement(
                        "D_7_1_R_1A-MEDDRA_VERSION",
                        i.d_7_1_r_1a
                    ),
                       xmlelement(
                        "D_7_1_R_1B-MEDDRA_CODE",
                       to_char(i.d_7_1_r_1b)
                    ),
                       xmlelement(
                        "D_7_1_R_2-START_DATE",
                        i.d_7_1_r_2
                    ),
                       xmlelement(
                        "D_7_1_R_3-CONTINUING",
                        i.d_7_1_r_3
                    ),
                       xmlelement(
                        "D_7_1_R_4-END_DATE",
                        i.d_7_1_r_4
                    ),
                       xmlelement(
                        "D_7_1_R_5-COMMENTS_TEXT",
                        i.d_7_1_r_5
                    ),
                       xmlelement(
                        "D_7_1_R_6-FAMILY_HISTORY",
                        i.d_7_1_r_6
                    )
                ))
            )
        into v_result
        from
            gom_e2br3_d_7_1_r i
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_D_7_1_r_PATIENT_MEDICAL_HISTORIES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_d_7_1_r_patient_medical_histories;

   -- Get D.8.r - PATIENT_PAST_DRUG (repeatable)
    function get_icsr_d_8_r_patient_past_drugs (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_D_8_r_PATIENT_PAST_DRUGS', 'BEGIN p_ICSR_Master_ID='
                                                       || p_icsr_master_id
                                                       || ', p_ICSR_Revision='
                                                       || p_icsr_revision);
      
      -- GOM_E2BR3_D_8_R = PATIENT_PAST_DRUG
        select
            xmlelement(
                "D_8_r-PATIENT_PAST_DRUGS",
                xmlagg(xmlelement(
                    "D_8_r-PATIENT_PAST_DRUG",
                       xmlelement(
                        id,
                       to_char(i.id)
                    ),
                       xmlelement(
                        master_id,
                       to_char(i.master_id)
                    ),
                       xmlelement(
                        revision,
                       to_char(i.revision)
                    ),
                       xmlelement(
                        "D_8_R_1-DRUG_NAME",
                        i.d_8_r_1
                    ),
                       xmlelement(
                        "D_8_R_2A-MPID_VERSION",
                        i.d_8_r_2a
                    ),
                       xmlelement(
                        "D_8_R_2B-MPID_CODE",
                        i.d_8_r_2b
                    ),
                       xmlelement(
                        "D_8_R_3A-PHPIP_VERSION",
                        i.d_8_r_3a
                    ),
                       xmlelement(
                        "D_8_R_3B-PHPIP_CODE",
                        i.d_8_r_3b
                    ),
                       xmlelement(
                        "D_8_R_4-START_DATE",
                        i.d_8_r_4
                    ),
                       xmlelement(
                        "D_8_R_5-END_DATE",
                        i.d_8_r_5
                    ),
                       xmlelement(
                        "D_8_R_6A-INDICATION_MEDDRA_VERSION",
                        i.d_8_r_6a
                    ),
                       xmlelement(
                        "D_8_R_6B-INDICATION_MEDDRA_CODE",
                        i.d_8_r_6b
                    ),
                       xmlelement(
                        "D_8_R_7A-REACTION_MEDDRA_VERSION",
                        i.d_8_r_7a
                    ),
                       xmlelement(
                        "D_8_R_7B-REACTION_MEDDRA_CODE",
                        i.d_8_r_7b
                    )
                  --XMLElement("D_8_R_1_KR_1A", I.D_8_R_1_KR_1A),
                  --XMLElement("D_8_R_1_KR_1B", I.D_8_R_1_KR_1B),
                  --XMLElement("WHODRUG_ID", I.WHODRUG_ID),
                  --XMLElement("WHODRUG_VERSION", I.WHODRUG_VERSION)         
                ))
            )
        into v_result
        from
            gom_e2br3_d_8_r i
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_D_8_r_PATIENT_PAST_DRUGS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_d_8_r_patient_past_drugs;

   -- Get D.9.2.r - PATIENT_DEATH_CAUSE (repeatable)
    function get_icsr_d_9_2_r_patient_death_causes (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_D_9_2_r_PATIENT_DEATH_CAUSES', 'BEGIN p_ICSR_Master_ID='
                                                           || p_icsr_master_id
                                                           || ', p_ICSR_Revision='
                                                           || p_icsr_revision);

      -- GOM_E2BR3_D_9_2_R = PATIENT_DEATH_CAUSE
        select
            xmlelement(
                "D_9_2_r-PATIENT_DEATH_CAUSES",
                xmlagg(xmlelement(
                    "D_9_2_r-PATIENT_DEATH_CAUSE",
                       xmlelement(
                        id,
                       to_char(i.id)
                    ),
                       xmlelement(
                        master_id,
                       to_char(i.master_id)
                    ),
                       xmlelement(
                        revision,
                       to_char(i.revision)
                    ),
                       xmlelement(
                        "D_9_2_R_1A-COD_MEDDRA_VERSION",
                        i.d_9_2_r_1a
                    ),
                       xmlelement(
                        "D_9_2_R_1B-COD_MEDDRA_CODE",
                       to_char(i.d_9_2_r_1b)
                    ),
                       xmlelement(
                        "D_9_2_R_2-COD_TEXT",
                        i.d_9_2_r_2
                    )
                ))
            )
        into v_result
        from
            gom_e2br3_d_9_2_r i
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_D_9_2_r_PATIENT_DEATH_CAUSES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_d_9_2_r_patient_death_causes;

   -- Get D.9.4.r - PATIENT_DEATH (repeatable)
    function get_icsr_d_9_4_r_patient_deaths (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_D_9_4_r_PATIENT_AUTOPSIES', 'BEGIN p_ICSR_Master_ID='
                                                        || p_icsr_master_id
                                                        || ', p_ICSR_Revision='
                                                        || p_icsr_revision);
      
      -- GOM_E2BR3_D_9_4_R = PATIENT_DEATH
        select
            xmlelement(
                "D_9_4_r-GET_ICSR_9_4_r_PATIENT_AUTOPSIES",
                xmlagg(xmlelement(
                    "D_9_4_r-PATIENT_AUTOPSY",
                       xmlelement(
                        id,
                       to_char(i.id)
                    ),
                       xmlelement(
                        master_id,
                       to_char(i.master_id)
                    ),
                       xmlelement(
                        revision,
                       to_char(i.revision)
                    ),
                       xmlelement(
                        "D_9_4_R_1A-AUTOPSY_COD_MEDDRA_VERSION",
                        i.d_9_4_r_1a
                    ),
                       xmlelement(
                        "D_9_4_R_1B-AUTOPSY_COD_MEDDRA_CODE",
                       to_char(i.d_9_4_r_1b)
                    ),
                       xmlelement(
                        "D_9_4_R_2-AUTOPSY_COD_TEXT",
                        i.d_9_4_r_2
                    )
                ))
            )
        into v_result
        from
            gom_e2br3_d_9_4_r i
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_D_9_4_r_PATIENT_DEATHS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_d_9_4_r_patient_deaths;

   -- Get D.10.7.1.r - PARENT_MEDICAL_HISTORY (repeatable)
    function get_icsr_d_10_7_1_r_parent_medical_histories (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_D_10_7_1_r_PARENT_MEDICAL_HISTORIES', 'BEGIN p_ICSR_Master_ID='
                                                                  || p_icsr_master_id
                                                                  || ', p_ICSR_Revision='
                                                                  || p_icsr_revision);
      
      -- GOM_E2BR3_D_10_7_1_R = PARENT_MEDICAL_HISTORY
        select
            xmlelement(
                "D_10_7_1_r-PARENT_MEDICAL_HISTORIES",
                xmlagg(xmlelement(
                    "D_10_7_1_r-PARENT_MEDICAL_HISTORY",
                       xmlelement(
                        id,
                       to_char(i.id)
                    ),
                       xmlelement(
                        master_id,
                       to_char(i.master_id)
                    ),
                       xmlelement(
                        revision,
                       to_char(i.revision)
                    ),
                       xmlelement(
                        "D_10_7_1_R_1A-MEDDRA_VERSION",
                        i.d_10_7_1_r_1a
                    ),
                       xmlelement(
                        "D_10_7_1_R_1B-MEDDRA_CODE",
                       to_char(i.d_10_7_1_r_1b)
                    ),
                       xmlelement(
                        "D_10_7_1_R_2-START_DATE",
                        i.d_10_7_1_r_2
                    ),
                       xmlelement(
                        "D_10_7_1_R_3-CONTINUING",
                        i.d_10_7_1_r_3
                    ),
                       xmlelement(
                        "D_10_7_1_R_4-END_DATE",
                        i.d_10_7_1_r_4
                    ),
                       xmlelement(
                        "D_10_7_1_R_5-COMMENTS_TEXT",
                        i.d_10_7_1_r_5
                    )
                ))
            )
        into v_result
        from
            gom_e2br3_d_10_7_1_r i
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_D_10_7_1_r_PARENT_MEDICAL_HISTORIES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_d_10_7_1_r_parent_medical_histories;

   -- Get D.10.8.r - PARENT_PAST_DRUG (repeatable)
    function get_icsr_d_10_8_r_parent_past_drugs (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_D_10_8_r_PARENT_PAST_DRUGS', 'BEGIN p_ICSR_Master_ID='
                                                         || p_icsr_master_id
                                                         || ', p_ICSR_Revision='
                                                         || p_icsr_revision);
      
      -- GOM_E2BR3_D_10_8_R = PARENT_PAST_DRUG
        select
            xmlelement(
                "D_10_8_r-PARENT_PAST_DRUGS",
                xmlagg(xmlelement(
                    "D_10_8_r-PARENT_PAST_DRUG",
                       xmlelement(
                        id,
                       to_char(i.id)
                    ),
                       xmlelement(
                        master_id,
                       to_char(i.master_id)
                    ),
                       xmlelement(
                        revision,
                       to_char(i.revision)
                    ),
                       xmlelement(
                        "D_10_8_R_1-DRUG_NAME",
                        i.d_10_8_r_1
                    ),
                       xmlelement(
                        "D_10_8_R_2A-MPID_VERSION",
                        i.d_10_8_r_2a
                    ),
                       xmlelement(
                        "D_10_8_R_2B-MPID_CODE",
                        i.d_10_8_r_2b
                    ),
                       xmlelement(
                        "D_10_8_R_3A-PHPIP_VERSION",
                        i.d_10_8_r_3a
                    ),
                       xmlelement(
                        "D_10_8_R_3B-PHPIP_CODE",
                        i.d_10_8_r_3b
                    ),
                       xmlelement(
                        "D_10_8_R_4-START_DATE",
                        i.d_10_8_r_4
                    ),
                       xmlelement(
                        "D_10_8_R_5-END_DATE",
                        i.d_10_8_r_5
                    ),
                       xmlelement(
                        "D_10_8_R_6A-INDICATION_MEDDRA_VERSION",
                        i.d_10_8_r_6a
                    ),
                       xmlelement(
                        "D_10_8_R_6B-INDICATION_MEDDRA_CODE",
                       to_char(i.d_10_8_r_6b)
                    ),
                       xmlelement(
                        "D_10_8_R_7A-INDICATION_MEDDRA_VERSION",
                        i.d_10_8_r_7a
                    ),
                       xmlelement(
                        "D_10_8_R_7B-INDICATION_MEDDRA_CODE",
                       to_char(i.d_10_8_r_7b)
                    )
                  --XMLElement("D_10_8_R_1_KR_1A", I.D_10_8_R_1_KR_1A),
                  --XMLElement("D_10_8_R_1_KR_1B", I.D_10_8_R_1_KR_1B),
                  --XMLElement("WHODRUG_ID", I.WHODRUG_ID),
                  --XMLElement("WHODRUG_VERSION", I.WHODRUG_VERSION)
                ))
            )
        into v_result
        from
            gom_e2br3_d_10_8_r i
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_D_10_8_r_PARENT_PAST_DRUGS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_d_10_8_r_parent_past_drugs;

   -- Get D - Patient (1:1)
    function get_icsr_d_patient (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is

        v_patient_medical_histories xmltype;
        v_patient_past_drugs        xmltype;
        v_patient_death_causes      xmltype;
        v_patient_deaths            xmltype;
        v_parent_medical_histories  xmltype;
        v_parent_past_drugs         xmltype;
        v_result                    xmltype;
    begin
        log_debug('GET_ICSR_D_PATIENT', 'BEGIN p_ICSR_Master_ID='
                                        || p_icsr_master_id
                                        || ', p_ICSR_Revision='
                                        || p_icsr_revision);
      
      -- Get Patient Medical history
        v_patient_medical_histories := get_icsr_d_7_1_r_patient_medical_histories(p_icsr_master_id, p_icsr_revision);

      -- Get Patient Past Drug history
        v_patient_past_drugs := get_icsr_d_8_r_patient_past_drugs(p_icsr_master_id, p_icsr_revision);

      -- Get Patient Death Cause
        v_patient_death_causes := get_icsr_d_9_2_r_patient_death_causes(p_icsr_master_id, p_icsr_revision);

      -- Get Patient Death
        v_patient_deaths := get_icsr_d_9_4_r_patient_deaths(p_icsr_master_id, p_icsr_revision);

      -- Get Parent Medical History
        v_parent_medical_histories := get_icsr_d_10_7_1_r_parent_medical_histories(p_icsr_master_id, p_icsr_revision);

      -- Get Parent Medical History
        v_parent_past_drugs := get_icsr_d_10_8_r_parent_past_drugs(p_icsr_master_id, p_icsr_revision);

      -- GOM_E2BR3_D = PATIENT
        select
            xmlelement(
                "D-PATIENT",
                xmlelement(
                    id,
                    to_char(i.id)
                ),
                xmlelement(
                    master_id,
                    to_char(i.master_id)
                ),
                xmlelement(
                    revision,
                    to_char(i.revision)
                ),
                xmlelement(
                    "D_1-PATIENT_NAME",
                    i.d_1
                ),
                xmlelement(
                    "D_1_1_1-PATIENT_MED_RECORD_NUM",
                    i.d_1_1_1
                ),
                xmlelement(
                    "D_1_1_2-PATIENT_SPECIALIST_RECORD_NUM",
                    i.d_1_1_2
                ),
                xmlelement(
                    "D_1_1_3-PATIENT_HOSPITAL_RECORD_NUM",
                    i.d_1_1_3
                ),
                xmlelement(
                    "D_1_1_4-PATIENT_INVESTIGATION_NUM",
                    i.d_1_1_4
                ),
                xmlelement(
                    "D.2-AGE-INFORMATION",
                    xmlelement(
                        "D_2_1-PATIENT_BIRTH_DATE",
                        i.d_2_1
                    ),
                    xmlelement(
                        "D_2_2A-ONSET_AGE_VALUE",
                        to_char(i.d_2_2a)
                    ),
                    xmlelement(
                        "D_2_2B-ONSET_AGE_UNIT",
                        i.d_2_2b
                    ),
                    xmlelement(
                        "D_2_2_1A-GEST_PERIOD_VALUE",
                        to_char(i.d_2_2_1a)
                    ),
                    xmlelement(
                        "D_2_2_1B-GEST_PERIOD_UNIT",
                        i.d_2_2_1b
                    ),
                    xmlelement(
                        "D_2_3-PATIENT_AGE_GROUP_CODE",
                        to_char(i.d_2_3)
                    )
                ),
                xmlelement(
                    "D_3-PATIENT_WEIGHT",
                    to_char(i.d_3)
                ),
                xmlelement(
                    "D_4-PATIENT_HEIGHT",
                    to_char(i.d_4)
                ),
                xmlelement(
                    "D_5-PATIENT_GENDER",
                    i.d_5
                ),
                xmlelement(
                    "D_6-PATIENT_LAST_MENSTRUAL_DATE",
                    i.d_6
                ),
            -- D.7.1.r - Patient Medical Histories
                v_patient_medical_histories,
                xmlelement(
                    "D_7_2-PATIENT_MED_HIST_TEXT",
                    i.d_7_2
                ),
                xmlelement(
                    "D_7_3-PATIENT_CONCOMITTANT_THERAPIES",
                    i.d_7_3
                ),
            -- D.8.r - Patient Past Drugs
                v_patient_past_drugs,
                xmlelement(
                    "D_9_1-PATIENT_DEATH_DATE",
                    i.d_9_1
                ),
            -- D.9.2.r - Reported Cause(s) of Death
                v_patient_death_causes,
                xmlelement(
                    "D_9_3-PATIENT_AUTOPSY_DONE_FLAG",
                    i.d_9_3
                ),
            -- D.9.4.r - Autopsy-determined Cause(s) of Death (repeatable)
                v_patient_deaths,
            -- D.10 - PARENT
                xmlelement(
                    "D_10-PARENT",
                    xmlelement(
                        "D_10_1-PARENT_IDENTIFICATION",
                        i.d_10_1
                    ),
                    xmlelement(
                        "D_10_2_1-PARENT_BIRTH_DATE",
                        i.d_10_2_1
                    ),
                    xmlelement(
                        "D_10_2_2A-PARENT_AGE_VALUE",
                        to_char(i.d_10_2_2a)
                    ),
                    xmlelement(
                        "D_10_2_2B-PARENT_AGE_UNIT",
                        i.d_10_2_2b
                    ),
                    xmlelement(
                        "D_10_3-PARENT_LAST_MENSTRUAL_DATE",
                        i.d_10_3
                    ),
                    xmlelement(
                        "D_10_4-PARENT_WEIGHT",
                        to_char(i.d_10_4)
                    ),
                    xmlelement(
                        "D_10_5-PARENT_HEIGHT",
                        to_char(i.d_10_5)
                    ),
                    xmlelement(
                        "D_10_6-PARENT_GENDER",
                        i.d_10_6
                    )
                ),
                xmlelement(
                    "D_10_7_2-PARENT_MED_HIST_TEXT",
                    i.d_10_7_2
                ),
            -- D.10.7.1.r - Parent Medical History
                v_parent_medical_histories,
            --XMLElement("RESULTSTESTSPROCEDURES", I.RESULTSTESTSPROCEDURES),
            -- D.10.8.r - Parent Past Drug History
                v_parent_past_drugs,
                xmlelement(
                    patient_company_code,
                    patient_company_code
                ),   -- Extension for MHRA
                xmlelement(
                    patient_given_name,
                    patient_given_name
                )   -- Extension for MHRA
            )
        into v_result
        from
            gom_e2br3_d i
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_D_PATIENT',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_d_patient;

   -- Get E - REACTION (repeatable)
    function get_icsr_e_reactions (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_E_REACTIONS', 'BEGIN p_ICSR_Master_ID='
                                          || p_icsr_master_id
                                          || ', p_ICSR_Revision='
                                          || p_icsr_revision);
      
      -- GOM_E2BR3_E = REACTION
        select
            xmlelement(
                "E-REACTIONS",
                xmlagg(xmlelement(
                    "E-REACTION",
                       xmlelement(
                        id,
                       to_char(i.id)
                    ),
                       xmlelement(
                        master_id,
                       to_char(i.master_id)
                    ),
                       xmlelement(
                        revision,
                       to_char(i.revision)
                    ),
                       xmlelement(
                        "E_I_1_1A-REACTION_TEXT_NATIVE_LANG",
                        i.e_i_1_1a
                    ),
                       xmlelement(
                        "E_I_1_1B-REACTION_TEXT_LANG_CODE",
                        i.e_i_1_1b
                    ),
                       xmlelement(
                        "E_I_1_2-REACTION_TEXT_TRANSLATION",
                        i.e_i_1_2
                    ),
                       xmlelement(
                        "E_I_2_1A-REACTION_MEDDRA_VERSION",
                        i.e_i_2_1a
                    ),
                       xmlelement(
                        "E_I_2_1B-REACTION_MEDDRA_CODE",
                       to_char(i.e_i_2_1b)
                    ),
                       xmlelement(
                        "E_I_3_1-TERM_HIGHLIGHTED",
                       to_char(i.e_i_3_1)
                    ),
                       xmlelement(
                        "E_I_3_2A-RESULTS_IN_DEATH_FLAG",
                        i.e_i_3_2a
                    ),
                       xmlelement(
                        "E_I_3_2B-LIFE_THREATENING_FLAG",
                        i.e_i_3_2b
                    ),
                       xmlelement(
                        "E_I_3_2C-PROLONGED_HOSP_FLAG",
                        i.e_i_3_2c
                    ),
                       xmlelement(
                        "E_I_3_2D-DISABLING_FLAG",
                        i.e_i_3_2d
                    ),
                       xmlelement(
                        "E_I_3_2E-CONGENITAL_ANOMALY_FLAG",
                        i.e_i_3_2e
                    ),
                       xmlelement(
                        "E_I_3_2F-OTHER_MED_IMPORTANT_COND",
                        i.e_i_3_2f
                    ),
                       xmlelement(
                        "E_I_4-START_DATE",
                        i.e_i_4
                    ),
                       xmlelement(
                        "E_I_5-END_DATE",
                        i.e_i_5
                    ),
                       xmlelement(
                        "E_I_6A-DURATION_VALUE",
                       to_char(i.e_i_6a)
                    ),
                       xmlelement(
                        "E_I_6B-DURATION_UNIT",
                        i.e_i_6b
                    ),
                       xmlelement(
                        "E_I_7-OUTCOME_CODE",
                       to_char(i.e_i_7)
                    ),
                       xmlelement(
                        "E_I_8-MEDICAL_CONFIRMATION",
                        i.e_i_8
                    ),
                       xmlelement(
                        "E_I_9-REACTION_COUNTRY_CODE",
                        i.e_i_9
                    )
                  --XMLElement("UUID", I.UUID),
                  --XMLElement("E_I_INTENSITY", I.E_I_INTENSITY)
                ))
            )
        into v_result
        from
            gom_e2br3_e i
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('DO_ALL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_e_reactions;

   -- Get F - TEST
    function get_icsr_f_tests (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_F_TESTS', 'BEGIN p_ICSR_Master_ID='
                                      || p_icsr_master_id
                                      || ', p_ICSR_Revision='
                                      || p_icsr_revision);
      
      -- F = TEST
        select
            xmlelement(
                "F-TESTS",
                xmlagg(xmlelement(
                    "F-TEST",
                       xmlelement(
                        id,
                       to_char(i.id)
                    ),
                       xmlelement(
                        master_id,
                       to_char(i.master_id)
                    ),
                       xmlelement(
                        revision,
                       to_char(i.revision)
                    ),
                       xmlelement(
                        "F_R_1-TEST_DATE",
                        i.f_r_1
                    ),
                       xmlelement(
                        "F_R_2_1-TEST_NAME_TEXT",
                        i.f_r_2_1
                    ),
                       xmlelement(
                        "F_R_2_2A-TEST_MEDDRA_VERSION",
                        i.f_r_2_2a
                    ),
                       xmlelement(
                        "F_R_2_2B-TEST_MEDDRA_CODE",
                       to_char(i.f_r_2_2b)
                    ),
                       xmlelement(
                        "F_R_3_1-TEST_RESULT_CODE",
                       to_char(i.f_r_3_1)
                    ),
                       xmlelement(
                        "F_R_3_2-TEST_RESULT_VALUE",
                        i.f_r_3_2
                    ),
                       xmlelement(
                        "F_R_3_3-TEST_RESULT_UNIT",
                        i.f_r_3_3
                    ),
                       xmlelement(
                        "F_R_3_4-TEST_RESULT_TEXT",
                        i.f_r_3_4
                    ),
                       xmlelement(
                        "F_R_4A-NORMAL_LOW_VALUE",
                        i.f_r_4
                    ),
                       xmlelement(
                        "F_R_4B-NORMAL_LOW_UNIT",
                        i.f_r_4_unit
                    ),  -- HALO additional
                       xmlelement(
                        "F_R_5A-NORMAL_HIGH_VALUE",
                        i.f_r_5
                    ),
                       xmlelement(
                        "F_R_5B-NORMAL_HIGH_UNIT",
                        i.f_r_5_unit
                    ),  -- HALO additional
                       xmlelement(
                        "F_R_6-COMMENTS_TEXT",
                        i.f_r_6
                    ),
                       xmlelement(
                        "F_R_7-MORE_INFO_AVAILABLE",
                        i.f_r_7
                    )
                ))
            )
        into v_result
        from
            gom_e2br3_f_r i
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_F_TESTS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_f_tests;

   -- Get G_k_2_3_r - ACTIVE_SUBSTANCE
    function get_icsr_g_k_2_3_r_active_substances (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_drug_id        in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_G_k_2_3_r_ACTIVE_SUBSTANCES', 'BEGIN p_ICSR_Master_ID='
                                                          || p_icsr_master_id
                                                          || ', p_ICSR_Revision='
                                                          || p_icsr_revision
                                                          || ', p_Drug_ID='
                                                          || p_drug_id);
      
      -- GOM_E2BR3_G_K_2_3_R = ACTIVE_SUBSTANCE
        select
            xmlelement(
                "G_k_2_3_r-ACTIVE_SUBSTANCES",
                xmlagg(xmlelement(
                    "G_k_2_3_r-ACTIVE_SUBSTANCE",
                       xmlelement(
                        id,
                       to_char(i.id)
                    ),
                       xmlelement(
                        product_id,
                       to_char(i.product_id)
                    ),
                       xmlelement(
                        master_id,
                       to_char(i.master_id)
                    ),
                       xmlelement(
                        revision,
                       to_char(i.revision)
                    ),
                       xmlelement(
                        "G_K_2_3_R_1-SUBSTANCE_NAME",
                        i.g_k_2_3_r_1
                    ),
                       xmlelement(
                        "G_K_2_3_R_2A-SUBSTANCE_CODE_VERSION",
                       to_char(i.g_k_2_3_r_2a)
                    ),
                       xmlelement(
                        "G_K_2_3_R_2B-SUBSTANCE_CODE_VALUE",
                        i.g_k_2_3_r_2b
                    ),
                       xmlelement(
                        target_sub_code,
                        m.mpd_substance_id
                    ),
                       xmlelement(
                        "G_K_2_3_R_3-STRENGTH_VALUE",
                       to_char(i.g_k_2_3_r_3a)
                    ),
                       xmlelement(
                        "G_K_2_3_R_4-STRENGTH_UNIT",
                        i.g_k_2_3_r_3b
                    )  -- G.k.2.3.r.4 - Strength (unit) MISSING - code mismatch
                  --XMLElement("G_K_2_3_R_1_KR_1A", I.G_K_2_3_R_1_KR_1A),
                  --XMLElement("G_K_2_3_R_1_KR_1B", I.G_K_2_3_R_1_KR_1B),
                  --XMLElement("WHODRUG_ID", I.WHODRUG_ID),
                  --XMLElement("WHODRUG_VERSION", I.WHODRUG_VERSION)
                ))
            )
        into v_result
        from
            gom_e2br3_g_k_2_3_r     i
            left join map_icsr_substance_term m on i.map_icsr_substance_term_id = m.map_icsr_substance_term_id
        where
                i.master_id = p_icsr_master_id
            and i.revision = p_icsr_revision
            and i.product_id = p_drug_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_G_k_2_3_r_ACTIVE_SUBSTANCES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_g_k_2_3_r_active_substances;

   -- Get G_k_4_r - DOSAGE
    function get_icsr_g_k_4_r_dosages (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_drug_id        in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_G_k_4_r_DOSAGES', 'BEGIN p_ICSR_Master_ID='
                                              || p_icsr_master_id
                                              || ', p_ICSR_Revision='
                                              || p_icsr_revision
                                              || ', p_Drug_ID='
                                              || p_drug_id);
      
      -- GOM_E2BR3_G_K_4_R = DOSAGE
        select
            xmlelement(
                "G_k_4_r-DOSAGES",
                xmlagg(xmlelement(
                    "G_k_4_r-DOSAGE",
                       xmlelement(
                        id,
                       to_char(i.id)
                    ),
                       xmlelement(
                        revision,
                       to_char(i.revision)
                    ),
                       xmlelement(
                        master_id,
                       to_char(i.master_id)
                    ),
                       xmlelement(
                        product_id,
                       to_char(i.product_id)
                    ),
                       xmlelement(
                        "G_K_4_R_1A-DOSE_VALUE",
                       to_char(i.g_k_4_r_1a)
                    ),
                       xmlelement(
                        "G_K_4_R_1B-DOSE_UNIT",
                        i.g_k_4_r_1b
                    ),
                       xmlelement(
                        "G_K_4_R_2-NUM_UNITS_IN_INTERVAL",
                       to_char(i.g_k_4_r_2)
                    ),
                       xmlelement(
                        "G_K_4_R_3-DEFINITION_OF_TIME_INTERVAL_UNIT",
                        i.g_k_4_r_3
                    ),
                       xmlelement(
                        "G_K_4_R_4-DRUG_START_ADMIN_DATE",
                        i.g_k_4_r_4
                    ),
                       xmlelement(
                        "G_K_4_R_5-DRUG_LAST_ADMIN_DATE",
                        i.g_k_4_r_5
                    ),
                       xmlelement(
                        "G_K_4_R_6A-ADMIN_DURATION_VALUE",
                       to_char(i.g_k_4_r_6a)
                    ),
                       xmlelement(
                        "G_K_4_R_6B-ADMIN_DURATION_UNIT",
                        i.g_k_4_r_6b
                    ),
                       xmlelement(
                        "G_K_4_R_7-BATCH_LOT_NUM",
                        i.g_k_4_r_7
                    ),
                       xmlelement(
                        "G_K_4_R_8-DOSAGE_TEXT",
                        i.g_k_4_r_8
                    ),
                       xmlelement(
                        "G_K_4_R_9_1-PHARM_FORM_TEXT",
                        i.g_k_4_r_9_1
                    ),
                  --XMLElement("G_K_4_R_9_2A-PHARM_FORM_VERSION", I.G_K_4_R_9_2A), - MISSING
                  --XMLElement("G_K_4_R_9_2B-PHARM_FORM_CODE", I.G_K_4_R_9_2B), - MISSING
                       xmlelement(
                        "G_K_4_R_10_1-ADMIN_ROUTE_TEXT",
                        i.g_k_4_r_10_1
                    ),
                  --XMLElement("G_K_4_R_10_1_CODELIST", to_char(I.G_K_4_R_10_1_CODELIST)),  --NOT IN ICH
                  --XMLElement("G_K_4_R_10_2A-ADMIN_ROUTE_VERSION", I.G_K_4_R_10_2A),  -- G.k.4.r.10.2a? - MISSING
                  --XMLElement("G_K_4_R_10_2B-ADMIN_ROUTE_CODE", I.G_K_4_R_10_2A),  -- G.k.4.r.10.2b? - MISSING
                       xmlelement(
                        "G_K_4_R_11_1-PARENT_ADMIN_ROUTE_TEXT",
                        i.g_k_4_r_11_1
                    )
                  --XMLElement("G_K_4_R_11_1_CODELIST", to_char(I.G_K_4_R_11_1_CODELIST)),  --NOT IN ICH
                  --XMLElement("G_K_4_R_11_2A-PARENT_ADMIN_ROUTE_VERSION", I.G_K_4_R_11_2A),   -- G.k.4.r.11.2a? - MISSING
                  --XMLElement("G_K_4_R_11_2B-PARENT_ADMIN_ROUTE_CODE", I.G_K_4_R_11_2A)   -- G.k.4.r.11.2b? - MISSING
                  --XMLElement("FREQUENCY_B_4_K_5_3", to_char(I.FREQUENCY_B_4_K_5_3)),  --NOT IN ICH
                ))
            )
        into v_result
        from
            gom_e2br3_g_k_4_r i
        where
                i.master_id = p_icsr_master_id
            and i.revision = p_icsr_revision
            and i.product_id = p_drug_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_G_k_4_r_DOSAGES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_g_k_4_r_dosages;

   -- Get G_k_7_r = DRUG_INDICATION
    function get_icsr_g_k_7_r_drug_indications (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_drug_id        in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_G_k_7_r_DRUG_INDICATIONS', 'BEGIN p_ICSR_Master_ID='
                                                       || p_icsr_master_id
                                                       || ', p_ICSR_Revision='
                                                       || p_icsr_revision
                                                       || ', p_Drug_ID='
                                                       || p_drug_id);
      
      -- GOM_E2BR3_G_K_7_R = DRUG_INDICATION
        select
            xmlelement(
                "G_k_7_r-DRUG_INDICATIONS",
                xmlagg(xmlelement(
                    "G_k_7_r-DRUG_INDICATION",
                       xmlelement(
                        id,
                       to_char(i.id)
                    ),
                       xmlelement(
                        master_id,
                       to_char(i.master_id)
                    ),
                       xmlelement(
                        revision,
                       to_char(i.revision)
                    ),
                       xmlelement(
                        product_id,
                       to_char(i.product_id)
                    ),
                       xmlelement(
                        "G_K_7_R_1-DRUG_IND_TEXT",
                        i.g_k_7_r_1
                    ),
                       xmlelement(
                        "G_K_7_R_2A-DRUG_IND_MEDDRA_VERSION",
                        i.g_k_7_r_2a
                    ),
                       xmlelement(
                        "G_K_7_R_2B-DRUG_IND_MEDDRA_CODE",
                       to_char(i.g_k_7_r_2b)
                    )
                ))
            )
        into v_result
        from
            gom_e2br3_g_k_7_r i
        where
                i.master_id = p_icsr_master_id
            and i.revision = p_icsr_revision
            and i.product_id = p_drug_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('DO_ALL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_g_k_7_r_drug_indications;

   -- Get G.k.9.i.2.r = Assessmnent of relatedness of Drug to Reaction (repeatable)
    function get_icsr_g_k_9_i_2_r_drug_reaction_assessments (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_drug_id        in number,
        p_reaction_id    in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_G_k_9_i_2_r_DRUG_REACTION_ASSESSMENTS', 'BEGIN p_ICSR_Master_ID='
                                                                    || p_icsr_master_id
                                                                    || ', p_ICSR_Revision='
                                                                    || p_icsr_revision
                                                                    || ', p_Drug_ID='
                                                                    || p_drug_id
                                                                    || ', p_Reaction_ID='
                                                                    || p_reaction_id);
      
      -- GOM_E2BR3_G_K_9_I = DRUG_REACTION_ASSESS
        select
            xmlelement(
                "G_k_9_i_2_r-DRUG_REACTION_ASSESSMENTS",
                xmlagg(xmlelement(
                    "G_k_9_i_2_r-DRUG_REACTION_ASSESSMENT",
                       xmlelement(
                        id,
                       to_char(i.id)
                    ),
                       xmlelement(
                        master_id,
                       to_char(i.master_id)
                    ),
                       xmlelement(
                        revision,
                       to_char(i.revision)
                    ),
                       xmlelement(
                        product_id,
                       to_char(i.product_id)
                    ),
                       xmlelement(
                        event_id,
                       to_char(i.event_id)
                    ),
                  -- Assessments (BEWARE: child in same table!)
                       xmlelement(
                        "G_K_9_I_2_R_1-ASSESSMENT_SOURCE",
                        i.g_k_9_i_2_r_1
                    ),
                       xmlelement(
                        "G_K_9_I_2_R_2-ASSESSMENT-METHOD",
                        i.g_k_9_i_2_r_2
                    ),
                       xmlelement(
                        "G_K_9_I_2_R_3-ASSESSMENT-RESULT",
                        i.g_k_9_i_2_r_3
                    )
                  --XMLElement("G_K_9_I_2_R_LISTEDNESS", I.G_K_9_I_2_R_LISTEDNESS),
                  --XMLElement("G_K_9_I_2_R_3", I.G_K_9_I_2_R_3),
                  --XMLElement("G_K_9_I_2_R_1", I.G_K_9_I_2_R_1),
                  --XMLElement("G_K_9_I_2_R_2", I.G_K_9_I_2_R_2),
                  --XMLElement("G_K_9_I_2_R_2_KR_1", to_char(I.G_K_9_I_2_R_2_KR_1)),
                  --XMLElement("G_K_9_I_2_R_3_KR_1", to_char(I.G_K_9_I_2_R_3_KR_1)),
                  --XMLElement("G_K_9_I_2_R_3_KR_2", to_char(I.G_K_9_I_2_R_3_KR_2))
                ))
            )
        into v_result
        from
            gom_e2br3_g_k_9_i i
        where
                i.master_id = p_icsr_master_id
            and i.revision = p_icsr_revision
            and i.product_id = p_drug_id
            and i.event_id = p_reaction_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_G_k_9_i_2_r_DRUG_REACTION_ASSESSMENTS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_g_k_9_i_2_r_drug_reaction_assessments;

   -- Get G.k.9.i = DRUG_REACTION
    function get_icsr_g_k_9_i_drug_reactions (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_drug_id        in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_G_k_9_i_DRUG_REACTIONS', 'BEGIN p_ICSR_Master_ID='
                                                     || p_icsr_master_id
                                                     || ', p_ICSR_Revision='
                                                     || p_icsr_revision
                                                     || ', p_Drug_ID='
                                                     || p_drug_id);
      
      -- GOM_E2BR3_G_K_9_I = DRUG_REACTION + DRUG_REACTION_ASSESS
        select
            xmlelement(
                "G_k_9_i-DRUG_REACTIONS",
                xmlagg(xmlelement(
                    "G_k_9_i-DRUG_REACTION",
                  --XMLElement("ID", to_char(I.ID)),
                       xmlelement(
                        master_id,
                       to_char(i.master_id)
                    ),
                       xmlelement(
                        revision,
                       to_char(i.revision)
                    ),
                       xmlelement(
                        product_id,
                       to_char(i.product_id)
                    ),
                       xmlelement(
                        event_id,
                       to_char(i.event_id)
                    ),
                  -- Drug Reaction (parent, this one)
                       xmlelement(
                        "G_K_9_I_1-REACTION_ASSESSED",
                        i.g_k_9_i_1
                    ),
                       xmlelement(
                        "G_K_9_I_3_1A-FIRST_DOSE_ONSET_TIME_VALUE",
                       to_char(i.g_k_9_i_3_1a)
                    ),
                       xmlelement(
                        "G_K_9_I_3_1B-FIRST_DOSE_ONSET_TIME_UNIT",
                        i.g_k_9_i_3_1b
                    ),
                       xmlelement(
                        "G_K_9_I_3_2A-LAST_DOSE_ONSET_TIME_VALUE",
                       to_char(i.g_k_9_i_3_2a)
                    ),
                       xmlelement(
                        "G_K_9_I_3_2B-LAST_DOSE_ONSET_TIME_UNIT",
                        i.g_k_9_i_3_2b
                    ),
                       xmlelement(
                        "G_K_9_I_4-REACTION_RECUR_READMIN_FLAG",
                        i.g_k_9_i_4
                    ),
                  -- Assessments (BEWARE: child in same table!)
                  --XMLElement("AE_DECHALLENGE", I.AE_DECHALLENGE),
                  --XMLElement("AE_RECHALLENGE", I.AE_RECHALLENGE),
                  --XMLElement("AER_DECHALLENGE", I.AER_DECHALLENGE),
                  --XMLElement("AER_RECHALLENGE", I.AER_RECHALLENGE),
                       get_icsr_g_k_9_i_2_r_drug_reaction_assessments(p_icsr_master_id, p_icsr_revision, p_drug_id, i.event_id)
                ))
            )
        into v_result
        from
            (
                select distinct
                    i2.master_id,
                    i2.revision,
                    i2.product_id,
                    i2.event_id,
                    i2.g_k_9_i_1,
                    i2.g_k_9_i_3_1a,
                    i2.g_k_9_i_3_1b,
                    i2.g_k_9_i_3_2a,
                    i2.g_k_9_i_3_2b,
                    i2.g_k_9_i_4
                from
                    gom_e2br3_g_k_9_i i2
                where
                        i2.master_id = p_icsr_master_id
                    and i2.revision = p_icsr_revision
                    and i2.product_id = p_drug_id
            ) i;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_G_k_9_i_DRUG_REACTIONS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_g_k_9_i_drug_reactions;

   -- Get G.k.10.r = DRUG_ADDITIONAL
    function get_icsr_g_k_10_r_drug_additionals (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_drug_id        in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_G_k_10_r_DRUG_ADDITIONALS', 'BEGIN p_ICSR_Master_ID='
                                                        || p_icsr_master_id
                                                        || ', p_ICSR_Revision='
                                                        || p_icsr_revision
                                                        || ', p_Drug_ID='
                                                        || p_drug_id);
      
      -- GOM_E2BR3_G_K_10_R = DRUG_ADDITIONAL
        select
            xmlelement(
                "G_k_10_r-DRUG_ADDITIONALS",
                xmlagg(xmlelement(
                    "G_k_10_r-ADDITIONAL",
                       xmlelement(
                        id,
                       to_char(i.id)
                    ),
                       xmlelement(
                        master_id,
                       to_char(i.master_id)
                    ),
                       xmlelement(
                        revision,
                       to_char(i.revision)
                    ),
                       xmlelement(
                        product_id,
                       to_char(i.product_id)
                    ),
                       xmlelement(
                        "G_K_10_R-DRUG_ADDITIONAL_CODE",
                       to_char(i.g_k_10_r)
                    )
                ))
            )
        into v_result
        from
            gom_e2br3_g_k_10_r i
        where
                i.master_id = p_icsr_master_id
            and i.revision = p_icsr_revision
            and i.product_id = p_drug_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_G_k_10_r_DRUG_ADDITIONALS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_g_k_10_r_drug_additionals;

   -- Get G = DRUG
    function get_icsr_g_drugs (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_flavor         in number
    ) return xmltype is
        v_substances xmltype;
        v_result     xmltype;
    begin
        log_debug('GET_ICSR_G_DRUGS', 'BEGIN p_ICSR_Master_ID='
                                      || p_icsr_master_id
                                      || ', p_ICSR_Revision='
                                      || p_icsr_revision);
      
      -- GOM_E2BR3_G_K = DRUG
        select
            xmlelement(
                "G-DRUGS",
                xmlagg(xmlelement(
                    "G-DRUG",
                       xmlelement(
                        id,
                       to_char(i.id)
                    ),
                       xmlelement(
                        master_id,
                       to_char(i.master_id)
                    ),
                  --XMLElement("PRODUCT_ID", to_char(I.PRODUCT_ID)),   -- To be deleted
                       xmlelement(
                        revision,
                       to_char(i.revision)
                    ),
                       xmlelement(
                        "G_k_1-CHARACERISATION",
                       to_char(i.g_k_1)
                    ),
                       xmlelement(
                        "G_k_2_1_1A-MPID_VERSION",
                        i.g_k_2_1_1a
                    ),
                       xmlelement(
                        "G_k_2_1_1B-MPID_CODE",
                        i.g_k_2_1_1b
                    ),
                       xmlelement(
                        "G_k_2_1_2A-PHPIP_VERSION",
                        i.g_k_2_1_2a
                    ),
                       xmlelement(
                        "G_k_2_1_2B-PHPIP_CODE",
                        i.g_k_2_1_2b
                    ),
                       xmlelement(
                        "G_k_2_2-DRUG_NAME",
                        i.g_k_2_2
                    ),
                       get_icsr_g_k_2_3_r_active_substances(p_icsr_master_id, p_icsr_revision, i.id),  -- Active Substances,
                       xmlelement(
                        "G_k_2_4-DRUG_OBTAINED_COUNTRY_CODE",
                        i.g_k_2_4
                    ),
                       xmlelement(
                        "G_k_2_5-BLINDED_FLAG",
                        i.g_k_2_5
                    ),
                       xmlelement(
                        "G_k_3_1-AUTH_NUM",
                        i.g_k_3_1
                    ),
                       xmlelement(
                        "G_k_3_2-AUTH_COUNTRY",
                        i.g_k_3_2
                    ),
                       xmlelement(
                        "G_k_3_3-MAH",
                        i.g_k_3_3
                    ),
                       get_icsr_g_k_4_r_dosages(p_icsr_master_id, p_icsr_revision, i.id),  -- Dosages
                       xmlelement(
                        "G_k_5A-CUM_DOSE_TO_FIRST_REACTION_VALUE",
                       to_char(i.g_k_5a)
                    ),
                       xmlelement(
                        "G_k_5B-CUM_DOSE_TO_FIRST_REACTION_UNIT",
                        i.g_k_5b
                    ),
                       xmlelement(
                        "G_k_6A-GEST_PERIOD_VALUE",
                       to_char(i.g_k_6a)
                    ),
                       xmlelement(
                        "G_k_6B-GEST_PERIOD_UNIT",
                        i.g_k_6b
                    ),
                       get_icsr_g_k_7_r_drug_indications(p_icsr_master_id, p_icsr_revision, i.id),  -- Drug Indications
                       xmlelement(
                        "G_k_8-ACTION_TAKEN",
                       to_char(i.g_k_8)
                    ),
                       get_icsr_g_k_9_i_drug_reactions(p_icsr_master_id, p_icsr_revision, i.id),  -- Drug Reactions
                       xmlelement(
                        "G_k_11-DRUG_ADDITIONAL_INFO_TEXT",
                        i.g_k_11
                    ),
                       get_icsr_g_k_10_r_drug_additionals(p_icsr_master_id, p_icsr_revision, i.id),  -- Drug Additional
                  --XMLElement("PRODUCT_TYPE", to_char(I.PRODUCT_TYPE)),
                  --XMLElement("UNIQUE_SAFETY_DB_PRODUCT_ID", I.UNIQUE_SAFETY_DB_PRODUCT_ID),
                  --XMLElement("UUID", I.UUID),
                       case
                           when p_flavor = 1 then
                                xmlelement(
                                    target_pi_code,
                                    m.mpd_pi_id
                                )
                     --MPD_EXPORT_JSON.GET_SP_FOR_PI_AS_XML (M.MPD_PI_ID),
                       end,
                  --XMLElement("WHODRUG_ID", I.WHODRUG_ID),
                  --XMLElement("G_K_2_1_KR_1A", I.G_K_2_1_KR_1A),
                  --XMLElement("G_K_2_1_KR_1B", I.G_K_2_1_KR_1B),
                  --XMLElement("WHODRUG_VERSION", I.WHODRUG_VERSION)
                       xmlelement(
                        acute_flag,
                        acute_flag
                    ),
                       xmlelement(
                        bioavailability_flag,
                        bioavailability_flag
                    ),   -- MHRA Extension
                       xmlelement(
                        black_triangle_flag,
                        black_triangle_flag
                    ),   -- MHRA Extension
                       xmlelement(
                        bt_assessor_flag,
                        bt_assessor_flag
                    ),   -- MHRA Extension
                       xmlelement(
                        controlled_release_flag,
                        controlled_release_flag
                    )   -- MHRA Extension               
                ))
            )
        into v_result
        from
            gom_e2br3_g_k     i
            left join map_reported_term m on i.map_reported_term_id = m.map_reported_term_id
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_G_DRUGS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_g_drugs;

   -- Get H.3.r = SENDER_DIAGNOSIS (repeatable)
    function get_icsr_h_3_r_sender_diagnoses (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_H_3_R_SENDER_DIAGNOSES', 'BEGIN p_ICSR_Master_ID='
                                                     || p_icsr_master_id
                                                     || ', p_ICSR_Revision='
                                                     || p_icsr_revision);

      -- GOM_E2BR3_H_3_R = SENDER_DIAGNOSIS
        select
            xmlelement(
                "H_3_R-SENDER_DIAGNOSES",
                xmlagg(xmlelement(
                    "H_3_R-SENDER_DIAGNOSIS",
                       xmlelement(
                        id,
                       to_char(i.id)
                    ),
                       xmlelement(
                        master_id,
                       to_char(i.master_id)
                    ),
                       xmlelement(
                        revision,
                       to_char(i.revision)
                    ),
                       xmlelement(
                        "H_3_R_1A-DIAGNOSIS_MEDDRA_VERSION",
                        i.h_3_r_1a
                    ),
                       xmlelement(
                        "H_3_R_1B-DIAGNOSIS_MEDDRA_CODE",
                       to_char(i.h_3_r_1b)
                    )
                ))
            )
        into v_result
        from
            gom_e2br3_h_3_r i
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

      --LOG_DEBUG('GET_ICSR_H_3_R_SENDER_DIAGNOSES', 'END');
        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_H_3_R_SENDER_DIAGNOSES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_h_3_r_sender_diagnoses;

   -- Get H.5.r = REPORTER_COMMENTS
    function get_icsr_h_5_r_reporter_comments (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_result xmltype;
    begin
        log_debug('GET_ICSR_H_5_R_REPORTER_COMMENTS', 'BEGIN p_ICSR_Master_ID='
                                                      || p_icsr_master_id
                                                      || ', p_ICSR_Revision='
                                                      || p_icsr_revision);

      -- GOM_E2BR3_H_5_R = REPORTER_COMMENTS
        select
            xmlelement(
                "H_5_R-REPORTER_COMMENTS",
                xmlagg(xmlelement(
                    "H_5_R-REPORTER_COMMENT",
                       xmlelement(
                        id,
                       to_char(i.id)
                    ),
                       xmlelement(
                        master_id,
                       to_char(i.master_id)
                    ),
                       xmlelement(
                        revision,
                       to_char(i.revision)
                    ),
                       xmlelement(
                        "H_5_R_1A-REPORTER_COMMENTS_TEXT",
                        i.h_5_r_1a
                    ),
                       xmlelement(
                        "H_5_R_1B-REPORTER_COMMENTS_LANG_CODE",
                        i.h_5_r_1b
                    )
                ))
            )
        into v_result
        from
            gom_e2br3_h_5_r i
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('DO_ALL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_h_5_r_reporter_comments;

   -- Get H = SUMMARY (1:1)
    function get_icsr_h_summary (
        p_icsr_master_id in number,
        p_icsr_revision  in number
    ) return xmltype is
        v_sender_diagnoses  xmltype;
        v_reporter_comments xmltype;
        v_result            xmltype;
    begin
        log_debug('GET_ICSR_H_SUMMARY', 'BEGIN p_ICSR_Master_ID='
                                        || p_icsr_master_id
                                        || ', p_ICSR_Revision='
                                        || p_icsr_revision);
        v_sender_diagnoses := get_icsr_h_3_r_sender_diagnoses(p_icsr_master_id, p_icsr_revision);
        v_reporter_comments := get_icsr_h_5_r_reporter_comments(p_icsr_master_id, p_icsr_revision);
      
      -- GOM_E2BR3_H = SUMMARY
        select
            xmlelement(
                "H-SUMMARY",
                xmlelement(
                    id,
                    to_char(i.id)
                ),
                xmlelement(
                    master_id,
                    to_char(i.master_id)
                ),
                xmlelement(
                    revision,
                    to_char(i.revision)
                ),
                xmlelement(
                    "H_1-CASE_NARRATIVE",
                    i.h_1
                ),
               --XMLElement("H_1-CASE_NARRARTIVE_COMPREHEND", I.H_1_COMPREHEND),
                xmlelement(
                    "H_2-REPORTER_COMMENTS_TEXT",
                    i.h_2
                ),
                xmlelement(
                    "H_4-SENDER_COMMENTS_TEXT",
                    i.h_4
                ),
               --XMLElement("CASE_SER_CALCULATED", I.CASE_SER_CALCULATED),
                v_sender_diagnoses,
                v_reporter_comments
            )
        into v_result
        from
            gom_e2br3_h i
        where
                master_id = p_icsr_master_id
            and revision = p_icsr_revision;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ICSR_H_SUMMARY',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

         -- Make the caller aware
            raise;
    end get_icsr_h_summary;

    function get_icsr (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_flavor         in number
    ) return xmltype is

        v_ident_xml         xmltype;
        v_reporters_xml     xmltype;
        v_sender_xml        xmltype;
        v_lit_refs_xml      xmltype;
        v_study_xml         xmltype;
        v_patient_xml       xmltype;
        v_reactions_xml     xmltype;
        v_tests_xml         xmltype;
        v_drugs_xml         xmltype;
        v_summary_xml       xmltype;
        v_custom_fields_xml xmltype;
        v_result            xmltype;
    begin
      -- Get main sections of ICSR
        v_ident_xml := get_icsr_c_1_ident(p_icsr_master_id, p_icsr_revision);
        v_reporters_xml := get_icsr_c_2_r_reporters(p_icsr_master_id, p_icsr_revision);
        v_sender_xml := get_icsr_c_3_sender(p_icsr_master_id, p_icsr_revision);
        v_lit_refs_xml := get_icsr_c_4_literature_references(p_icsr_master_id, p_icsr_revision);
        v_study_xml := get_icsr_c_5_study(p_icsr_master_id, p_icsr_revision);
        v_patient_xml := get_icsr_d_patient(p_icsr_master_id, p_icsr_revision);
        v_reactions_xml := get_icsr_e_reactions(p_icsr_master_id, p_icsr_revision);
        v_tests_xml := get_icsr_f_tests(p_icsr_master_id, p_icsr_revision);
        v_drugs_xml := get_icsr_g_drugs(p_icsr_master_id, p_icsr_revision, p_flavor);
        v_summary_xml := get_icsr_h_summary(p_icsr_master_id, p_icsr_revision);
        v_custom_fields_xml := get_icsr_custom_fields(p_icsr_master_id, p_icsr_revision);
        select
            xmlelement(
                ichicsr_e2br3,
                v_ident_xml,
                v_reporters_xml,
                v_sender_xml,
                v_lit_refs_xml,
                v_study_xml,
                v_patient_xml,
                v_reactions_xml,
                v_tests_xml,
                v_drugs_xml,
                v_summary_xml,
                v_custom_fields_xml
            )
        into v_result
        from
            dual;

        return v_result;
    end get_icsr;

    function get_icsr_header (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_flavor         in number
    ) return xmltype is
        v_icsr_xml     xmltype;
        v_icsr_msg_xml xmltype;
    begin
        log_debug('GET_ICSR_HEADER', 'BEGIN p_ICSR_Master_ID='
                                     || p_icsr_master_id
                                     || ', p_ICSR_Revision='
                                     || p_icsr_revision);
        v_icsr_xml := get_icsr(p_icsr_master_id, p_icsr_revision, p_flavor);
        select
            xmlelement(
                "ICHICSR_message",
                xmlelement(
                    "N_2_r-MESSAGE_HEADER",
                    xmlelement(
                        "N_2_r_1-MESSAGE_IDENTIFIER",
                        null
                    ),
                    xmlelement(
                        "N_2_r_2-MESSAGE_SENDER_IDENTIFIER",
                        null
                    ),
                    xmlelement(
                        "N_2_r_3-MESSAGE_RECEIVER_IDENTIFIER",
                        null
                    ),
                    xmlelement(
                        "N_2_r_4-DATE_OF_MESSAGE_CREATION",
                        to_char(current_date, 'rrrrmmdd hh24miss')
                    )
                ),
                xmlelement(
                    "N2-BODY",
                    v_icsr_xml
                )
            )
        into v_icsr_msg_xml
        from
            dual;

        return v_icsr_msg_xml;
    end get_icsr_header;

    function get_batch_wrapper (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_flavor         in number
    ) return xmltype is
        v_icsr_header_xml xmltype;
        v_icsr_batch_xml  xmltype;
    begin
        log_debug('GET_BATCH_WRAPPER', 'BEGIN p_ICSR_Master_ID='
                                       || p_icsr_master_id
                                       || ', p_ICSR_Revision='
                                       || p_icsr_revision);
        v_icsr_header_xml := get_icsr_header(p_icsr_master_id, p_icsr_revision, p_flavor);
        select
            xmlelement(
                "ICHICSR_batch_wrapper",
                xmlelement(
                    "N_1-TRANSMISSION_IDENTIFICATION",
                    xmlelement(
                        "N_1_1-TYPE_OF_MESSAGES_IN_BATCH",
                        null
                    ),
                    xmlelement(
                        "N_1_2-BATCH_NUMBER",
                        null
                    ),
                    xmlelement(
                        "N_1_3-BATCH_SENDER_IDENTIFIER",
                        null
                    ),
                    xmlelement(
                        "N_1_4-BATCH_RECEIVER_IDENTIFIER",
                        null
                    ),
                    xmlelement(
                        "N_1_5-DATE_OF_MESSAGE_CREATION",
                        to_char(current_date, 'rrrrmmdd hh24miss')
                    )
                ),
                xmlelement(
                    "N1-BODY",
                    v_icsr_header_xml
                )
            )
        into v_icsr_batch_xml
        from
            dual;

        return v_icsr_batch_xml;
    end get_batch_wrapper;

    function get_halo_icsr_msg (
        p_icsr_master_id in number,
        p_icsr_revision  in number,
        p_flavor         in number
    ) return xmltype is
        v_icsr_xml xmltype;
        v_halo_xml xmltype;
    begin
        log_debug('GET_HALO_ICSR_MSG', 'BEGIN p_ICSR_Master_ID='
                                       || p_icsr_master_id
                                       || ', p_ICSR_Revision='
                                       || p_icsr_revision);
        v_icsr_xml := get_batch_wrapper(p_icsr_master_id, p_icsr_revision, p_flavor);
        select
            xmlelement(
                "HALO_message",
                xmlelement(
                    "ICHICSR_messages",
                    v_icsr_xml
                )
            )
        into v_halo_xml
        from
            dual;

        log_debug('GET_HALO_ICSR_MSG', 'Return result');
        return v_halo_xml;
    end get_halo_icsr_msg;

   --FUNCTION EXPORT_ICSR_JSON (p_ICSR_Master_ID IN NUMBER, p_ICSR_Revision IN NUMBER) RETURN CLOB IS
   --
   --BEGIN
   --   RETURN HALO_DB_UTIL.XML_TO_JSON (GET_ICSR(p_ICSR_Master_ID, p_ICSR_Revision));
   --END;
   --
   --FUNCTION TEST_XML RETURN VARCHAR2 IS
   --
   --  v_test   XMLTYPE;
   --  
   --BEGIN
   --   v_test := XMLType('<parent><child1>childValue1</child1><child2><grandchild1>grandchild1Value</grandchild1></child2><child3>childValue3</child3>parentValue</parent>');
   --   --v_test := XMLType('<parent><child1>childValue1</child1><child2>childValue2</child2><child3>childValue3</child3>parentValue</parent>');
   --   RETURN HALO_DB_UTIL.XML_TO_JSON(v_test);
   --
   --END;
end icsr_export_xml;
/

