-- liquibase formatted sql
-- changeset HALO:1764324743252 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\icsr_export_json.sql
-- sqlcl_snapshot src/database/halo/package_bodies/icsr_export_json.sql:null:15e0536d94474517e34f73699de85a70cd093e89:create

create or replace package body halo.icsr_export_json as
/******************************************************************************
   NAME:       ICSR_EXPORT_JSON
   PURPOSE:    Export of ICSRs in JSON format
   AUTHOR:     David Lomax
   
   Ver        Date        Author          Description
   ---------  ----------  ---------       ------------------------------------
   5.11       2025/05/08  lomaxd          HLP-12931: WHODD Version column changed.
   5.1        2024/10/04  lomaxd          HLP-10586: Fixed inconsistent naming of local fields.
   5.04       2024/09/26  lomaxd          HLP-10424: Data elements B8.
   5.03       2024/08/12  vk              HLP-9945: Updated D.9.2. & D.9.4 keys from CODE to COD
   5.02       2024/07/29  gk              HLP-8681: Added DBMS_LOB.SUBSTR around DATAELEMENT_VALUE
   5.01       2024/06/06  lomaxd          HLP-8402: Moved INTERMEDIARY from C to C.2.r., next to INTERMEDIARY_TYPE.
   5.0        2024/06/03  lomaxd          HLP-8402: Added REPORTER_INTERMEDIARY.  Consolidate into main branch.
   4.9        2024/03/19  psp             NVS-942: Added REPORTER_INTERMEDIARY.
   4.8        2024/05/26  psp             HLP-9120: Added MASTER_TYPE.
   4.7        2024/04/30  vk              readed the change made in HLP-7043.
   4.6        2024/01/15  lomaxd          Made ICSR List API dates returned consistent with other APIs (fields, format, etc.) 
   4.5        2023/11/23  vk              HLP-7214: Cases which are deactivated will no longer be transferred in ICSR_list
   4.42       2023/07/06  lomaxd          Added missing NULLIFIED_DATE clause to MPD_PI_LINK_MP where used.
   4.41       2023/05/03  lomaxd          Call SUBID [by Source] lookup when exporting Substances (G.k.2.3.r.*)
   4.4        2023/04/24  lomaxd          Reworked Drug query to reduce cost from 3M to 29!
   4.3        2023/04/17  lomaxd          Merged lost changes for EU fields.
   4.2        2023/04/14  PSP             HLP-4622: Added EU fields for past drug and past parent drug sections
   4.1        2023/03/29  PSP             HLP-4383: Added EU extension fields to the G.K section (product parts)
   4.01       2023/03/23  lomaxd          HLP-4357: Added MEDDRA_VERSION_OVERRIDE for E_I_2_1A
   4.0        2023/03/22  lomaxd          HLP-3444: Extension fields for MHRA (RedAnt)
   3.9        2023/03/21  lomaxd          HLP-4226: Reinstated C_1_6_1-DOCUMENTS + C_1_10-LINKED_REPORTS (the old INCORRECT names per ICSR IG + API specification) to make CII people happy.
   3.8        2023/03/20  lomaxd          HLP-4197: Choose the oldest record which looks good, per case, Drug+Event
   3.7        2023/03/20  lomaxd          HLP-4254: DKMA Custom fields.
   3.6        2023/03/16  lomaxd          HLP-4226: Augment ICSR.  Populate G.k.2.2 + other expected fields outbound from the result of coding.  Fixed bugs collecting MPIDs / PhPIDs for outbound set grouped by Source.
   3.5        2023/02/28  lomaxd          HLP-3951: Add Keywords to case export.
   3.41       2023/02/27  lomaxd          Commented unplanned DKMA changes at the request of Richard Salter.
   3.4        2023/02/15  lomaxd          HLP-3845: Adding MPID, PHPID, SUBID
   3.34       2022/12/07  lomaxd          HLP-3089: Reinstate MASTER_ID + REVISION in all blocks.
   3.33       2022/10/19  lomaxd          Fixed resume for ICSR List
   3.32       2022/10/19  lomaxd          HLP-2433: Moved C_2_R_4 from CUSTOM block at top level to under repeatable C_2_R block.  Field renamed to C_2_R_4-CUSTOM.
   3.31       2022/10/18  lomaxd          HLP-2433: Fixed bug.  Cant add custom field value, but can select it like a virtual custom field. 
   3.3        2022/10/17  lomaxd          HLP-2433: Reinstated Custom tags output at ICSR level, and copy C_2_R_4 non-R3 values to Custom field. 
   3.2        2022/09/30  GUPTAP          HLP-2430: Added export of PATIENTETHNICITY and PARENTAGEGROUP
   3.1        2022/09/09  lomaxd          HLP-2213: Restored MASTER_ID + REVISION all over the place for Atin.
   3.0        2022/09/09  lomaxd          HLP-2213: Restored MASTER_ID + REVISION under C-IDENT.  Needed for AI, and by CVW.  Spec aligned.
   2.93       2022/08/24  lomaxd          Fixed bug getting single last revision by default, and skipping top-level blocks if the specified ICSR doesnt exist.
   2.92       2022/08/18  lomaxd          API Documentation review corrections.
   2.91       2022/08/16  lomaxd          HLP-1871: Removed MASTER_ID + REVISION fields from all sections, as these are incident level.  Renamed C_1_6_1-DOCUMENTS to C_1_6_1.r-DOCUMENTS.  Renamed C_1_10-LINKED_REPORTS to C_1_10.r-LINKED_REPORTS.  Renamed C_3_2S-SENDER_ORG to C_3_2-SENDER_ORG.
   2.9        2022/08/09  lomaxd          HLP-1855: Added fields C_2_R_4_KR_1, C_3_1_KR_1, C_5_4_KR_1, G_K_2_1_KR_1A, G_K_2_1_KR_1B, G_K_9_I_2_R_2_KR_1, G_K_9_I_2_R_3_KR_1, G_K_9_I_2_R_3_KR_2.
   2.8        2022/06/16  lomaxd          Fixed major issue with Seq_Num being unreliable in the Drug -> Drug/Reaction -> Drug/Reaction/Assessment hierarchy.
   2.7        2022/06/16  lomaxd          Handle null p_Revision parameter; fetch latest by default.
   2.6        2022/06/16  lomaxd          Tidied formatting.  Pass down the p_Master_ID + p_Revision to child functions.
   2.5        2022/04/20  Anupam          Updated duplicate DRUG_REACTION_ASSESSMENTS
   2.4        2022/04/18  Praveen Gupta   Updated to add missing joins on masterid and revision
   2.3        2022/03/27  PSP             Updated c_2_r_4 to align with new code list configuration
   2.21       2022/03/23  lomaxd          Raise exception also when NO_DATA_FOUND trying to build ICSR
   2.2        2021/12/23  lomaxd          Regenerate SEQ_NUM based on ROWNUM of record
   2.1        2021/12/15  lomaxd          Output Drug Name override / MPID override / PhPID override as if it was the original value
   2.0        2021/10/25  lomaxd          Refactored to use the proper ID PKs.  Added support for list of IDs.  Substituted IDs for SEQ_NUMs.
   1.2        2021/10/25  lomaxd          Removed trailing _r in R3 field codes as agreed with Atin.
   1.1        2021/10/03  lomaxd          Converted repeating JSON Objects into JSON Arrays
   1.1        2021/09/15  Lomaxd          Added MHRA extension fields
   1.0        2021/07/29  lomaxd          Created this package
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
 
   -- *************************************************** HELPER FUNCTIONS: CODE TO ID ***************************************************

    function get_boolean_code (
        p_text in varchar2
    ) return number is

        v_text   varchar2(60 char) := upper(trim(p_text));
        v_result number := null;
    begin
        log_info('GET_BOOLEAN_CODE', 'v_text=' || v_text);
        if ( v_text like 'Y%' )
        or ( v_text like 'T%' ) then
            v_result := 1;
        end if;

        if ( v_text like 'N%' )
        or ( v_text like 'F%' ) then
            v_result := 0;
        end if;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_BOOLEAN_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_boolean_code;

    function get_intermediary_code (
        p_id in number
    ) return varchar2 is
        v_result varchar2(2000 char) := null;
    begin
        log_info('GET_INTERMEDIARY_CODE',
                 'p_ID=' || to_char(p_id));
        select
            lv_charval1
        into v_result
        from
            gom_lv lk
        where
                lk.lv_refid = 104423
            and lv_numval1 = p_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_INTERMEDIARY_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_intermediary_code;

    function get_intermediary_type_code (
        p_id in number
    ) return varchar2 is
        v_result varchar2(2000 char) := null;
    begin
        log_info('GET_INTERMEDIARY_TYPE_CODE',
                 'p_ID=' || to_char(p_id));
        select
            lv_charval1
        into v_result
        from
            gom_lv lk
        where
                lk.lv_refid = 104423
            and lv_numval1 = p_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_INTERMEDIARY_TYPE_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_intermediary_type_code;

   -- *************************************************** MAIN CODE ***************************************************
 
   -- Get C.1.6.1.r = Documents Held by Sender (repeatable)
    function get_icsr_c_1_6_1_documents (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_C_1_6_1_DOCUMENTS', 'BEGIN p_Master_ID='
                                                || p_master_id
                                                || ', p_Revision='
                                                || p_revision);
 
      -- GOM_E2BR3_C_1_6_1_R = DOCUMENT
        select
            json_arrayagg(
                json_object(
                    'SEQ_NUM' value i.id,
                            'MASTER_ID' value to_char(i.master_id),
                            'REVISION' value to_char(i.revision),
                            'C_1_6_1_R_1-DOCUMENTS_HELD_BY_SENDER' value i.c_1_6_1_r_1,
                            'C_1_6_1_R_2-FILE_NAME' value i.c_1_6_1_r_2_file_name,
                            'C_1_6_1_R_2-MEDIA_TYPE' value i.c_1_6_1_r_2_media_type
                --'C_1_6_1_R_2-INCLUDED_DOCUMENTS' VALUE I.C_1_6_1_R_2)  -- BLOB
                returning clob)
            returning clob)
        into v_result
        from
            gom_e2br3_c_1_6_1_r i
        where
                i.master_id = p_master_id
            and i.revision = p_revision;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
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
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_C_1_9_1_OTHER_CASE_IDENTIFIERS', 'BEGIN p_Master_ID='
                                                             || p_master_id
                                                             || ', p_Revision='
                                                             || p_revision);
 
      -- GOM_E2BR3_C_1_9_1_R = OTHER_CASE_IDENTIFIER
        select
            json_arrayagg(
                json_object(
                    'MASTER_ID' value to_char(i.master_id),
                            'REVISION' value to_char(i.revision),
                            'SEQ_NUM' value i.id,
                            'C_1_9_1_R_1-OTHER_CASE_IDENTIFIER' value i.c_1_9_1_r_1,
                            'C_1_9_1_R_2-CASE_IDENTIFIER' value i.c_1_9_1_r_2
                returning clob)
            returning clob)
        into v_result
        from
            gom_e2br3_c_1_9_1_r i
        where
                i.master_id = p_master_id
            and i.revision = p_revision;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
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
    function get_icsr_c_1_10_linked_reports (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_C_1_10_LINKED_REPORTS', 'BEGIN p_Master_ID='
                                                    || p_master_id
                                                    || ', p_Revision='
                                                    || p_revision);
 
      -- GOM_E2BR3_C_1_10_R = LINKED_REPORT
        select
            json_arrayagg(
                json_object(
                    'MASTER_ID' value to_char(i.master_id),
                            'REVISION' value to_char(i.revision),
                            'SEQ_NUM' value i.id,
                            'C_1_10_R-LINKED_REPORT_IDENTIFIER' value i.c_1_10_r
                returning clob)
            returning clob)
        into v_result
        from
            gom_e2br3_c_1_10_r i
        where
                i.master_id = p_master_id
            and i.revision = p_revision;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_C_1_10_LINKED_REPORTS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_c_1_10_linked_reports;
 
   -- Get C.1 = Identification of the ICSR (1:1)
    function get_icsr_c_1_ident (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_documents   clob;
        v_ocis        clob;
        v_linked_reps clob;
        v_result      clob;
    begin
        log_debug('GET_ICSR_C_1_IDENT', 'BEGIN p_Master_ID='
                                        || p_master_id
                                        || ', p_Revision='
                                        || p_revision);
 
      -- Build 1:1 child sections
        v_documents := nvl(
            get_icsr_c_1_6_1_documents(p_master_id, p_revision),
            '[ ]'
        );
        v_ocis := nvl(
            get_icsr_c_1_9_1_other_case_identifiers(p_master_id, p_revision),
            '[ ]'
        );
        v_linked_reps := nvl(
            get_icsr_c_1_10_linked_reports(p_master_id, p_revision),
            '[ ]'
        );
      
      -- GOM_E2BR3_C = SAFETY_REPORT + SENDER + STUDY
        select
            json_object(
               --'ID'                                  VALUE to_char(SR.ID),
                'MASTER_ID' value to_char(sr.master_id),
                        'REVISION' value to_char(sr.revision),
                        'SEQ_NUM' value sr.id,
                        'C_1_1-SAFETY_REPORT_IDENTIFIER' value sr.c_1_1,
                        'C_1_2-CREATION_DATE' value to_char(sr.c_1_2, 'YYYYMMDDHH24MISS'),
                        'C_1_3-REPORT_TYPE' value to_char(sr.c_1_3),
                        'C_1_4-FIRST_RECEIVED_DATE' value sr.c_1_4,
                        'C_1_5-MOST_RECENT_INFO_DATE' value sr.c_1_5,
                        'C_1_6_1-ADDITIONAL_DOCUMENTS_FLAG' value sr.c_1_6_1,
                        'C_1_6_1-DOCUMENTS' value v_documents
            format json,     -- HLP-4226:  CVW is using this old name
                        'C_1_6_1.r-DOCUMENTS' value v_documents
            format json,   -- HLP-1871:  Corrected name has .r
                        'C_1_7-LOCAL_CRITERIA_FULFILLED_FLAG' value sr.c_1_7,
                        'C_1_8_1-CASE_REPORT_IDENTIFIER' value sr.c_1_8_1,
                        'C_1_8_2-FIRST_SENDER_FLAG' value to_char(sr.c_1_8_2),
                        'C_1_9_1-OTHER_CASE_IDENTIFIERS' value v_ocis
            format json,
                        'C_1_11_1-REPORT_NULL_AMEND' value to_char(sr.c_1_11_1),
                        'C_1_11_2-REASON_FOR_NULL_AMEND' value sr.c_1_11_2,
                        'C_1_11_2-REASON_FOR_NULL_AMEND_LOCAL' value sr.c_1_11_2_local,
                        'C_1_10-LINKED_REPORTS' value v_linked_reps
            format json,    -- HLP-4226:  CVW is using this old name
                        'C_1_10_R-LINKED_REPORTS' value v_linked_reps
            format json,  -- HLP-1871:  Corrected name has .r
                        'C_5_2-STUDY_NAME' value sr.c_5_2,
                        'C_5_2-STUDY_NAME_LOCAL' value sr.c_5_2_local,
                        'C_5_3-SPONSOR_STUDY_NUM' value sr.c_5_3,
               --   'UNBLINDED_CASE'                   VALUE to_char(UNBLINDED_CASE),
               --   'UNBLINDED_DATA'                   VALUE to_char(UNBLINDED_DATA),
               --   'INVALID_CASE'                     VALUE to_char(INVALID_CASE),
               --   'CATEGORY'                         VALUE to_char(CATEGORY)
                        'MASTER_TYPE' value vt.type,  -- HLP-8402: Consolidation.
                        'ACK_PERMISSION_HCP' value to_char(ackpermissionhcp),   -- HLP-3444: Extension for MHRA (RedAnt)
                        'STUDY_ID' value sr.study_id,
                        'CENTRAL_RECEIPT_DATE' value sr.central_receipt_date,
                        'STUDY_CENTER_ID' value sr.study_center,
                        'STUDY_PROTOCOL_NUM' value sr.study_protocol_num,
                        'CAUSALITY_ASSESSMENT' value sr.causality_assessment,
                        'STUDY_TYPE_OTHER_ID' value sr.study_type_other_id,
                        'SAFETY_RECEIVED_DATE' value sr.safety_received_date,
                        'DEV_ADV_EVENT_FROM_DATE' value sr.dev_adv_event_from_date,
                        'DEV_ADV_EVENT_TO_DATE' value sr.dev_adv_event_to_date,
                        'DEV_EUDAMED_REF_NUM' value sr.dev_eudamed_ref_num,
                        'DEV_FCSA_MFR_INTERNAL_NUM' value sr.dev_fcsa_mfr_internal_num,
                        'DEV_FSCA_REF_NUM' value sr.dev_fsca_incident_ref_num,
                        'DEV_FSCA_NCA_COORDINATING' value sr.dev_fsca_nca_coordinating,
                        'DEV_MFR_AWARENESS_DATE' value sr.dev_mfr_awareness_date,
                        'DEV_MFR_REF_NUM' value sr.dev_mfr_ref_num,
                        'DEV_NCA_ADDRESS' value sr.dev_nca_address,
                        'DEV_NCA_EUDAMED_NUM' value sr.dev_nca_eudamed_num,
                        'DEV_NCA_NAME' value sr.dev_nca_name,
                        'DEV_NCA_REF_NUM' value sr.dev_nca_ref_num,
                        'DEV_REPORT_DATE' value sr.dev_report_date,
                        'DEV_REPORT_NEXT_DATE' value sr.dev_report_next_date,
                        'DEV_REPORT_TYPE' value sr.dev_report_type,
                        'DEV_SUBM_REQUIRED_FLAG' value sr.dev_subm_required_flag,
                        'DEV_TREND_OTHER_NCA_RECPT' value sr.dev_trend_other_nca_recpt,
                        'C_5_2_LOCAL' value sr.c_5_2_local,
                        'INITIAL_RECEIPT_DATE' value to_char((
                    select
                        master_createtime
                    from
                        gom_process_master gpm
                    where
                            master_id = p_master_id
                        and revision = 1
                ), 'YYYYMMDDHH24MISS')
            returning clob)
        into v_result
        from
                 gom_e2br3_c sr
            join gom_process_master m on m.master_id = sr.master_id
                                         and m.revision = sr.revision  -- HLP-8402: Consolidation.
            left join view_master_types  vt on vt.type_id = m.master_type
                                              and vt.wf_id = m.master_wf_id  -- HLP-8402: Consolidation.
        where
                sr.master_id = p_master_id
            and sr.revision = p_revision;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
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
 
   -- Get C.2.r - Reporter (Primary Source) (repeatable)
    function get_icsr_c_2_reporters (
        p_master_id in number,
        p_revision  in number,
        p_flavor    in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_C_2_REPORTERS', 'BEGIN p_Master_ID='
                                            || p_master_id
                                            || ', p_Revision='
                                            || p_revision);
 
      -- GOM_E2BR3_C_2_R = REPORTER
        case p_flavor
            when k_flavor_analytics then
            -- Include custom tags
                select
                    json_arrayagg(
                        json_object(
                            'MASTER_ID' value to_char(i.master_id),
                                    'REVISION' value to_char(i.revision),
                                    'SEQ_NUM' value i.id,
                                    'C_2_R_1_1-TITLE' value i.c_2_r_1_1,
                                    'C_2_R_1_1-TITLE_LOCAL' value i.c_2_r_1_1_local,
                                    'C_2_R_1_2-GIVEN_NAME' value i.c_2_r_1_2,
                                    'C_2_R_1_2-GIVEN_NAME_LOCAL' value i.c_2_r_1_2_local,
                                    'C_2_R_1_3-MIDDLE_NAME' value i.c_2_r_1_3,
                                    'C_2_R_1_3-MIDDLE_NAME_LOCAL' value i.c_2_r_1_3_local,
                                    'C_2_R_1_4-FAMILY_NAME' value i.c_2_r_1_4,
                                    'C_2_R_1_4-FAMILY_NAME_LOCAL' value i.c_2_r_1_4_local,
                                    'C_2_R_2_1-ORGANISATION' value i.c_2_r_2_1,
                                    'C_2_R_2_1-ORGANISATION_LOCAL' value i.c_2_r_2_1_local,
                                    'C_2_R_2_2-DEPARTMENT' value i.c_2_r_2_2,
                                    'C_2_R_2_2-DEPARTMENT_LOCAL' value i.c_2_r_2_2_local,
                                    'C_2_R_2_3-STREET_ADDRESS' value i.c_2_r_2_3,
                                    'C_2_R_2_4-CITY' value i.c_2_r_2_4,
                                    'C_2_R_2_4-CITY_LOCAL' value i.c_2_r_2_4_local,
                                    'C_2_R_4-QUALIFICATION' value nvl(
                                to_char(lk.lv_numval2),
                                i.c_2_r_4
                            ), -- This code list uses custom, internal IDs and null Flavours.  Also for HLP-3444.
                                    'C_2_R_4-CUSTOM' value i.c_2_r_4,  -- Original (source system value, e.g. Sentinel) -- ANALYTICS FLAVOR
                                    'C_2_R_4_KR_1' value to_char(i.c_2_r_4_kr_1),   -- HLP-1855: Added missing fields
                                    'C_2_R_2_5-STATE_OR_PROVINCE' value i.c_2_r_2_5,
                                    'C_2_R_2_6-POSTCODE' value i.c_2_r_2_6,
                                    'C_2_R_2_6-POSTCODE_LOCAL' value i.c_2_r_2_6_local,
                                    'C_2_R_2_7-TELEPHONE' value i.c_2_r_2_7,
                                    'C_2_R_2_7-TELEPHONE_LOCAL' value i.c_2_r_2_7_local,
                                    'C_2_R_3-COUNTRY_CODE' value i.c_2_r_3,
                                    'C_2_R_5-PRIMARY_SOURCE_FOR_REG_PURPOSE_FLAG' value to_char(i.c_2_r_5),
                                    'REPORTER_EMAIL_ADDRESS' value i.reporteremailaddress,
                                    'REPORTER_EMAIL_ADDRESS_LOCAL' value i.reporteremailaddress_local,
                                    'ORGANIZATION_NUMBER' value i.organization_number,   -- HLP-4254: DKMA Custom fields
                                    'REPORTER_INTERMEDIARY' value get_intermediary_code(i.intermediary_id),  -- HLP-8402: Add Intermediary fields
                                    'REPORTER_INTERMEDIARY_TYPE' value get_intermediary_type_code(i.intermediary_type_id),  -- HLP-8402: Add Intermediary fields
                                    'IS_REPORTER_CONTACTABLE_FLAG' value get_boolean_code(i.is_reporter_contactable_flag),
                                    'IS_CORRESPONDENCE_CONTACT_FLAG' value get_boolean_code(i.is_correspondence_contact_flag),
                                    'REPORT_MEDIA' value i.report_media,
                                    'REPORTER_ID' value i.reporter_id,
                                    'AR_ADDRESS' value i.ar_address,
                                    'AR_BUILDING_NUM' value i.ar_building_num,
                                    'AR_SINGLE_REG_NUM' value i.ar_single_reg_num,
                                    'INITR_ALLOW_CONTACT' value i.initr_allow_contact,
                                    'INITR_ALT_EMAIL' value i.initr_alt_email,
                                    'INITR_ALT_FNAME' value i.initr_alt_fname,
                                    'INITR_ALT_LNAME' value i.initr_alt_lname,
                                    'INITR_ALT_PHONE' value i.initr_alt_phone,
                                    'INITR_ALT_PHONE_EXT' value i.initr_alt_phone_ext,
                                    'INITR_FAC_REPORT_NUM' value i.initr_fac_report_num,
                                    'INITR_INFORM_MDSO' value i.initr_inform_mdso,
                                    'INITR_PO_BOX' value i.initr_po_box,
                                    'INITR_ROLE' value i.initr_role,
                                    'INITR_ROLE_OTHER' value i.initr_role_other,
                                    'INITR_STREET_NUM' value i.initr_street_num,
                                    'MFR_ADDRESS' value i.mfr_address,
                                    'MFR_BUILDING_NUM' value i.mfr_building_num,
                                    'MFR_ORG_ENTITY_ID' value i.mfr_org_entity_id,
                                    'MFR_SINGLE_REG_NUM' value i.mfr_single_reg_num,
                                    'IS_REPORTER_CONSENT_FLAG' value i.is_reporter_consent_flag,
                                    'IS_REPORTER_CONTACT_FU_FLAG' value i.is_reporter_contact_fu_flag,
                                    'C_2_R_1_1_LOCAL' value i.c_2_r_1_1_local,
                                    'C_2_R_1_2_LOCAL' value i.c_2_r_1_2_local,
                                    'C_2_R_1_3_LOCAL' value i.c_2_r_1_3_local,
                                    'C_2_R_1_4_LOCAL' value i.c_2_r_1_4_local,
                                    'C_2_R_2_1_LOCAL' value i.c_2_r_2_1_local,
                                    'C_2_R_2_2_LOCAL' value i.c_2_r_2_2_local,
                                    'C_2_R_2_4_LOCAL' value i.c_2_r_2_4_local,
                                    'C_2_R_2_6_LOCAL' value i.c_2_r_2_6_local,
                                    'C_2_R_2_7_LOCAL' value i.c_2_r_2_7_local,
                                    'REPORTEREMAILADDRESS_LOCAL' value i.reporteremailaddress_local,
                                    'HEALTHCARE_FACILITY_NAME' value i.healthcare_facility_name,
                                    'MFR_CONTACTED_FLAG' value i.mfr_contacted_flag,
                                    'ORGANIZATION_NUMBER' value i.organization_number,
                                    'OTHER_REPORTER_TYPE_TEXT' value i.other_reporter_type_text,
                                    'REPORTER_INSTITUTION' value i.reporter_institution,
                                    'STATUS_REPORTER' value i.status_reporter
                        returning clob)
                    returning clob)
                into v_result
                from
                    gom_e2br3_c_2_r i
                    left join gom_lv          lk on lk.lv_refid = 507
                                           and to_char(lk.lv_numval1) = i.c_2_r_4
                where
                        i.master_id = p_master_id
                    and i.revision = p_revision;

            else
            -- Default
                select
                    json_arrayagg(
                        json_object(
                            'MASTER_ID' value to_char(i.master_id),
                                    'REVISION' value to_char(i.revision),
                                    'SEQ_NUM' value i.id,
                                    'C_2_R_1_1-TITLE' value i.c_2_r_1_1,
                                    'C_2_R_1_1-TITLE_LOCAL' value i.c_2_r_1_1_local,
                                    'C_2_R_1_2-GIVEN_NAME' value i.c_2_r_1_2,
                                    'C_2_R_1_2-GIVEN_NAME_LOCAL' value i.c_2_r_1_2_local,
                                    'C_2_R_1_3-MIDDLE_NAME' value i.c_2_r_1_3,
                                    'C_2_R_1_3-MIDDLE_NAME_LOCAL' value i.c_2_r_1_3_local,
                                    'C_2_R_1_4-FAMILY_NAME' value i.c_2_r_1_4,
                                    'C_2_R_1_4-FAMILY_NAME_LOCAL' value i.c_2_r_1_4_local,
                                    'C_2_R_2_1-ORGANISATION' value i.c_2_r_2_1,
                                    'C_2_R_2_1-ORGANISATION_LOCAL' value i.c_2_r_2_1_local,
                                    'C_2_R_2_2-DEPARTMENT' value i.c_2_r_2_2,
                                    'C_2_R_2_2-DEPARTMENT_LOCAL' value i.c_2_r_2_2_local,
                                    'C_2_R_2_3-STREET_ADDRESS' value i.c_2_r_2_3,
                                    'C_2_R_2_4-CITY' value i.c_2_r_2_4,
                                    'C_2_R_2_4-CITY_LOCAL' value i.c_2_r_2_4_local,
                                    'C_2_R_2_5-STATE_OR_PROVINCE' value i.c_2_r_2_5,
                                    'C_2_R_2_6-POSTCODE' value i.c_2_r_2_6,
                                    'C_2_R_2_6-POSTCODE_LOCAL' value i.c_2_r_2_6_local,
                                    'C_2_R_2_7-TELEPHONE' value i.c_2_r_2_7,
                                    'C_2_R_2_7-TELEPHONE_LOCAL' value i.c_2_r_2_7_local,
                                    'C_2_R_3-COUNTRY_CODE' value i.c_2_r_3,
                                    'C_2_R_4-QUALIFICATION' value nvl(
                                to_char(lk.lv_numval2),
                                i.c_2_r_4
                            ), -- This code list uses custom, internal IDs and null Flavours
                                    'C_2_R_4_KR_1' value to_char(i.c_2_r_4_kr_1),   -- HLP-1855: Added missing fields
                                    'C_2_R_5-PRIMARY_SOURCE_FOR_REG_PURPOSE_FLAG' value to_char(i.c_2_r_5),
                                    'REPORTER_EMAIL_ADDRESS' value i.reporteremailaddress,
                                    'REPORTER_EMAIL_ADDRESS_LOCAL' value i.reporteremailaddress_local,
                                    'ORGANIZATION_NUMBER' value i.organization_number,   -- HLP-4254: DKMA Custom fields
                                    'REPORTER_INTERMEDIARY' value get_intermediary_code(i.intermediary_id),  -- HLP-8402: Add Intermediary fields
                                    'REPORTER_INTERMEDIARY_TYPE' value get_intermediary_type_code(i.intermediary_type_id),  -- HLP-8402: Add Intermediary fields
                                    'IS_REPORTER_CONTACTABLE_FLAG' value get_boolean_code(i.is_reporter_contactable_flag),
                                    'IS_CORRESPONDENCE_CONTACT_FLAG' value get_boolean_code(i.is_correspondence_contact_flag),
                                    'REPORT_MEDIA' value i.report_media,
                                    'REPORTER_ID' value i.reporter_id,
                                    'AR_ADDRESS' value i.ar_address,
                                    'AR_BUILDING_NUM' value i.ar_building_num,
                                    'AR_SINGLE_REG_NUM' value i.ar_single_reg_num,
                                    'INITR_ALLOW_CONTACT' value i.initr_allow_contact,
                                    'INITR_ALT_EMAIL' value i.initr_alt_email,
                                    'INITR_ALT_FNAME' value i.initr_alt_fname,
                                    'INITR_ALT_LNAME' value i.initr_alt_lname,
                                    'INITR_ALT_PHONE' value i.initr_alt_phone,
                                    'INITR_ALT_PHONE_EXT' value i.initr_alt_phone_ext,
                                    'INITR_FAC_REPORT_NUM' value i.initr_fac_report_num,
                                    'INITR_INFORM_MDSO' value i.initr_inform_mdso,
                                    'INITR_PO_BOX' value i.initr_po_box,
                                    'INITR_ROLE' value i.initr_role,
                                    'INITR_ROLE_OTHER' value i.initr_role_other,
                                    'INITR_STREET_NUM' value i.initr_street_num,
                                    'MFR_ADDRESS' value i.mfr_address,
                                    'MFR_BUILDING_NUM' value i.mfr_building_num,
                                    'MFR_ORG_ENTITY_ID' value i.mfr_org_entity_id,
                                    'MFR_SINGLE_REG_NUM' value i.mfr_single_reg_num,
                                    'IS_REPORTER_CONSENT_FLAG' value i.is_reporter_consent_flag,
                                    'IS_REPORTER_CONTACT_FU_FLAG' value i.is_reporter_contact_fu_flag,
                                    'C_2_R_1_1_LOCAL' value i.c_2_r_1_1_local,
                                    'C_2_R_1_2_LOCAL' value i.c_2_r_1_2_local,
                                    'C_2_R_1_3_LOCAL' value i.c_2_r_1_3_local,
                                    'C_2_R_1_4_LOCAL' value i.c_2_r_1_4_local,
                                    'C_2_R_2_1_LOCAL' value i.c_2_r_2_1_local,
                                    'C_2_R_2_2_LOCAL' value i.c_2_r_2_2_local,
                                    'C_2_R_2_4_LOCAL' value i.c_2_r_2_4_local,
                                    'C_2_R_2_6_LOCAL' value i.c_2_r_2_6_local,
                                    'C_2_R_2_7_LOCAL' value i.c_2_r_2_7_local,
                                    'REPORTEREMAILADDRESS_LOCAL' value i.reporteremailaddress_local,
                                    'HEALTHCARE_FACILITY_NAME' value i.healthcare_facility_name,
                                    'MFR_CONTACTED_FLAG' value i.mfr_contacted_flag,
                                    'ORGANIZATION_NUMBER' value i.organization_number,
                                    'OTHER_REPORTER_TYPE_TEXT' value i.other_reporter_type_text,
                                    'REPORTER_INSTITUTION' value i.reporter_institution,
                                    'STATUS_REPORTER' value i.status_reporter
                        returning clob)
                    returning clob)
                into v_result
                from
                    gom_e2br3_c_2_r i
                    left join gom_lv          lk on lk.lv_refid = 507
                                           and to_char(lk.lv_numval1) = i.c_2_r_4
                where
                        i.master_id = p_master_id
                    and i.revision = p_revision;

        end case;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_C_2_REPORTERS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_c_2_reporters;
 
   -- Get C.3 - Sender (1:1)
    function get_icsr_c_3_sender (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_C_3_SENDER', 'BEGIN p_Master_ID='
                                         || p_master_id
                                         || ', p_Revision='
                                         || p_revision);
 
      -- GOM_E2BR3_C = SAFETY_REPORT + SENDER + STUDY
        select
            json_object(
                'MASTER_ID' value to_char(sr.master_id),
                        'REVISION' value to_char(sr.revision),
                        'SEQ_NUM' value sr.id,
                        'C_3_1-SENDER_TYPE' value to_char(sr.c_3_1),
                        'C_3_1_KR_1' value to_char(c_3_1_kr_1),   -- HLP-1855: Added missing fields
                        'C_3_2-SENDER_ORG' value sr.c_3_2,
                        'C_3_3_1-SENDER_DEPT' value sr.c_3_3_1,
                        'C_3_3_2-SENDER_TITLE' value sr.c_3_3_2,
                        'C_3_3_3-SENDER_GIVEN_NAME' value sr.c_3_3_3,
                        'C_3_3_4-SENDER_MIDDLE_NAME' value sr.c_3_3_4,
                        'C_3_3_5-SENDER_FAMILY_NAME' value sr.c_3_3_5,
                        'C_3_4_1-SENDER_STREET_ADDRESS' value sr.c_3_4_1,
                        'C_3_4_2-SENDER_CITY' value sr.c_3_4_2,
                        'C_3_4_3-SENDER_STATE_OR_PROVINCE' value sr.c_3_4_3,
                        'C_3_4_4-SENDER_POSTCODE' value sr.c_3_4_4,
                        'C_3_4_5-SENDER_COUNTRY_CODE' value sr.c_3_4_5,
                        'C_3_4_6-SENDER_TELEPHONE' value sr.c_3_4_6,
                        'C_3_4_7-SENDER_FAX' value sr.c_3_4_7,
                        'C_3_4_8-SENDER_EMAIL' value sr.c_3_4_8
            returning clob)
        into v_result
        from
            gom_e2br3_c sr
        where
                sr.master_id = p_master_id
            and sr.revision = p_revision;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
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
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_C_4_LITERATURE_REFERENCES', 'BEGIN p_Master_ID='
                                                        || p_master_id
                                                        || ', p_Revision='
                                                        || p_revision);
      
      -- GOM_E2BR3_C_4_R = LITERATURE_REFERENCE
        select
            json_arrayagg(
                json_object(
               --'ID' VALUE to_char(I.ID),
                    'MASTER_ID' value to_char(i.master_id),
                            'REVISION' value to_char(i.revision),
                            'SEQ_NUM' value i.id,
                            'C_4_R_1-LITERATURE_REFERENCE' value i.c_4_r_1,
               --'C_4_R_2' VALUE I.C_4_R_2,  -- CLOB
                            'C_4_R_2-FILE_NAME' value i.c_4_r_2_file_name,
                            'C_4_R_2-MEDIA_TYPE' value i.c_4_r_2_media_type
                returning clob)
            returning clob)
        into v_result
        from
            gom_e2br3_c_4_r i
        where
                i.master_id = p_master_id
            and i.revision = p_revision;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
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
    function get_icsr_c_5_1_study_registrations (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_C_5_1_STUDY_REGISTRATIONS', 'BEGIN p_Master_ID='
                                                        || p_master_id
                                                        || ', p_Revision='
                                                        || p_revision);
 
      -- GOM_E2BR3_C_5_1_r = STUDY_REGISTRATION
        select
            json_arrayagg(
                json_object(
               --'ID' VALUE to_char(I.ID),
                    'MASTER_ID' value to_char(i.master_id),
                            'REVISION' value to_char(i.revision),
                            'SEQ_NUM' value i.id,
                            'C_5_1_R_1-STUDY-REG-NUMBER' value i.c_5_1_r_1,
                            'C_5_1_R_2-STUDY-REG-COUNTRY' value i.c_5_1_r_2,
                            'C_5_1_R_3-STUDY-REG-TYPE' value g.lv_charval1    -- HLP-6315
                returning clob)
            returning clob)
        into v_result
        from
            gom_e2br3_c_5_1_r i
            left join gom_lv            g on g.lv_refid = 1004
                                  and g.lv_numval1 = i.c_5_1_r_3
        where
                i.master_id = p_master_id
            and i.revision = p_revision;
      --AND   ROWNUM = 1;  -- TODO: Fix with Agg
        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_C_5_1_STUDY_REGISTRATIONS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_c_5_1_study_registrations;
 
   -- Get C.5 - Study (1:1)
    function get_icsr_c_5_study (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_study_regs clob;
        v_result     clob;
    begin
        log_debug('GET_ICSR_C_5_STUDY', 'BEGIN p_Master_ID='
                                        || p_master_id
                                        || ', p_Revision='
                                        || p_revision);
      
      -- Get Study Registrations
        v_study_regs := nvl(
            get_icsr_c_5_1_study_registrations(p_master_id, p_revision),
            '[ ]'
        );
 
      -- GOM_E2BR3_C = STUDY
        select
            json_object(
            --'ID' VALUE to_char(SR.ID),
                'MASTER_ID' value to_char(sr.master_id),
                        'REVISION' value to_char(sr.revision),
                        'SEQ_NUM' value sr.id,
                        'C_5_1-STUDY_REGISTRATIONS' value v_study_regs
            format json,
                        'C_5_2-STUDY_NAME' value sr.c_5_2,
                        'C_5_3-SPONSOR_STUDY_NUMBER' value sr.c_5_3,
                        'C_5_4-STUDY_TYPE' value to_char(sr.c_5_4),
                        'C_5_4_KR_1' value to_char(c_5_4_kr_1)   -- HLP-1855: Added missing fields
            returning clob)
        into v_result
        from
            gom_e2br3_c sr
        where
                sr.master_id = p_master_id
            and sr.revision = p_revision;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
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

    function get_icsr_c_x_references (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_study_regs clob;
        v_result     clob;
    begin
        log_debug('GET_ICSR_C_X_REFERENCES', 'BEGIN p_Master_ID='
                                             || p_master_id
                                             || ', p_Revision='
                                             || p_revision);
      
      -- Get Study Registrations
      --v_study_regs := NVL(GET_ICSR_C_5_1_STUDY_REGISTRATIONS (p_Master_ID, p_Revision), '[ ]');
 
      -- GOM_E2BR3_C = STUDY
        select
            json_object(
            --'ID' VALUE to_char(SR.ID),
                'MASTER_ID' value to_char(sr.master_id),
                        'REVISION' value to_char(sr.revision),
                        'REF_TYPE' value sr.ref_type,
                        'REF_VALUE' value sr.ref_value
            returning clob)
        into v_result
        from
            gom_e2br3_c_x_references sr
        where
                sr.master_id = p_master_id
            and sr.revision = p_revision;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_C_X_REFERENCES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_c_x_references;
   
   
 
   -- Get D.7.1.r - PATIENT_MEDICAL_HISTORY (repeatable)
    function get_icsr_d_7_1_patient_medical_histories (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_D_7_1_PATIENT_MEDICAL_HISTORIES', 'BEGIN p_Master_ID='
                                                              || p_master_id
                                                              || ', p_Revision='
                                                              || p_revision);
      
      -- D.7.1.r - PATIENT_MEDICAL_HISTORY
        select
            json_arrayagg(
                json_object(
               --'ID'                              VALUE to_char(I.ID),
                    'MASTER_ID' value to_char(i.master_id),
                            'REVISION' value to_char(i.revision),
                            'SEQ_NUM' value i.id,
                            'D_7_1_R_1A-MEDDRA_VERSION' value i.d_7_1_r_1a,
                            'D_7_1_R_1B-MEDDRA_CODE' value to_char(i.d_7_1_r_1b),
                            'D_7_1_R_1B_PT_CODE' value i.d_7_1_r_1b_pt_code,
                            'D_7_1_R_1B_HLT_CODE' value i.d_7_1_r_1b_hlt_code,
                            'D_7_1_R_1B_HLGT_CODE' value i.d_7_1_r_1b_hlgt_code,
                            'D_7_1_R_1B_SOC_CODE' value i.d_7_1_r_1b_soc_code,
                            'D_7_1_R_2-START_DATE' value i.d_7_1_r_2,
                            'D_7_1_R_3-CONTINUING' value i.d_7_1_r_3,
                            'D_7_1_R_4-END_DATE' value i.d_7_1_r_4,
                            'D_7_1_R_5-COMMENTS_TEXT' value i.d_7_1_r_5,
                            'D_7_1_R_5-COMMENTS_TEXT_LOCAL' value i.d_7_1_r_5_local,
                            'D_7_1_R_6-FAMILY_HISTORY' value i.d_7_1_r_6,
                            'D_7_1_R-LOCALTEXT' value i.d_7_1_r_5_local,   -- HLP-4254: DKMA Custom fields   -- HLP-10424: Data elements B8
                            'D_7_1_R-LOCALLANG' value i.d_7_1_r_locallang   -- HLP-4254: DKMA Custom fields
                returning clob)
            returning clob)
        into v_result
        from
            gom_e2br3_d_7_1_r i
        where
                i.master_id = p_master_id
            and i.revision = p_revision;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_D_7_1_PATIENT_MEDICAL_HISTORIES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_d_7_1_patient_medical_histories;

    function get_icsr_d_8_r_substance (
        p_master_id in number,
        p_revision  in number,
        p_pat_id    in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_D_8_R_SUBSTANCE', 'BEGIN p_Master_ID='
                                              || p_master_id
                                              || ', p_Revision='
                                              || p_revision);
        select
            json_arrayagg(
                json_object(
                    'MASTER_ID' value to_char(i.master_id),
                            'REVISION' value to_char(i.revision),
                            'SEQ_NUM' value i.id,
                            'SUBSTANCE_NAME' value i.substance_name,
                            'SUBSTANCE_STRENGTH_VALUE' value i.substance_strength_value,
                            'SUBSTANCE_STRENGTH_UNIT' value i.substance_strength_unit,
                            'SUBID' value i.subid,
                            'SUBID_VERSION' value i.subid_version,
                            'MIGRATION_SUBSTANCE_CODE' value i.migration_substance_code,
                            'MIGRATION_SUBSTANCE_TERM' value i.migration_substance_term,
                            'MIGRATION_SUBSTANCE_TYPE' value i.migration_substance_type,
                            'SUBID_TARGET_OVERRIDE' value i.subid_target_override,
                            'WHODRUG_ID' value i.whodrug_id,
                            'WHODRUG_VERSION' value i.whodrug_version,
                            'MAP_ICSR_SUBSTANCE_TERM_ID' value i.map_icsr_substance_term_id
                returning clob)
            returning clob)
        into v_result
        from
            gom_e2br3_d_8_r_substance i
        where
                i.master_id = p_master_id
            and i.revision = p_revision
            and i.gom_e2br3_d_8_r_id = p_pat_id;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_D_8_R_SUBSTANCE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_d_8_r_substance;
 
   -- Get D.8.r - PATIENT_PAST_DRUG (repeatable)
    function get_icsr_d_8_patient_past_drugs (
        p_master_id in number,
        p_revision  in number,
        p_flavor    in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_D_8_PATIENT_PAST_DRUGS', 'BEGIN p_Master_ID='
                                                     || p_master_id
                                                     || ', p_Revision='
                                                     || p_revision);
 
      -- GOM_E2BR3_D_8_R = PATIENT_PAST_DRUG
        case p_flavor
            when k_flavor_analytics then
 
            -- Analytics flavor
                select
                    json_arrayagg(
                        json_object(
                        --'ID'                                VALUE to_char(I.ID),
                            'MASTER_ID' value to_char(i.master_id),
                                    'REVISION' value to_char(i.revision),
                                    'SEQ_NUM' value i.id,
                                    'D_8_R_1-DRUG_NAME' value coalesce(pi.product_name_variation_display, pi.product_name_variation, i.drug_name_override
                                    , i.migration_drug_term, i.d_8_r_1),   -- ANALYTICS FLAVOR  HLP-4226: Really really populate D.8.r.1 (Drug name) with augmented info
                                    'D_8_R_1-DRUG_NAME_LOCAL' value i.d_8_r_1_local,
                                    'D_8_R_1_EU_1-INVENTED_NAME' value d_8_r_1_eu_1_invented_name,
                                    'D_8_R_1_EU_2-SCIENTIFIC_NAME' value d_8_r_1_eu_2_scientific_name,
                                    'D_8_R_1_EU_3-TRADEMARK_NAME' value d_8_r_1_eu_3_trademark_name,
                                    'D_8_R_1_EU_4-STRENGTH_NAME' value d_8_r_1_eu_4_strength_name,
                                    'D_8_R_1_EU_5-FORM_NAME' value d_8_r_1_eu_5_form_name,
                                    'D_8_R_1_EU_6_CONTAINER_NAME' value i.d_8_r_1_eu_6_container_name,
                                    'D_8_R_1_EU_8_INTENDED_USE' value i.d_8_r_1_eu_8_intended_use,
                                    'D_8_R_1_KR_1A' value i.d_8_r_1_kr_1a,
                                    'D_8_R_1_KR_1B' value i.d_8_r_1_kr_1b,
                                    'D_8_R_2A-MPID_VERSION' value i.d_8_r_2a,
                                    'D_8_R_2B-MPID_CODE' value coalesce(i.mpid_target_override, i.migration_drug_code, i.d_8_r_2b),   -- ANALYTICS FLAVOR
                                    'D_8_R_3A-PHPID_VERSION' value i.d_8_r_3a,
                                    'D_8_R_3B-PHPID_CODE' value coalesce(i.phpid_target_override, i.d_8_r_3b),   -- ANALYTICS FLAVOR   -- HLP-4226: Really really populate the PhPID
                                    'D_8_R_4-START_DATE' value i.d_8_r_4,
                                    'D_8_R_5-END_DATE' value i.d_8_r_5,
                                    'D_8_R_6A-INDICATION_MEDDRA_VERSION' value i.d_8_r_6a,
                                    'D_8_R_6B-INDICATION_MEDDRA_CODE' value i.d_8_r_6b,
                                    'D_8_R_7A-REACTION_MEDDRA_VERSION' value i.d_8_r_7a,
                                    'D_8_R_7B-REACTION_MEDDRA_CODE' value i.d_8_r_7b,
                        --'PRODUCT_TYPE'                      VALUE to_char(D.PRODUCT_TYPE),
                        --'UNIQUE_SAFETY_DB_PRODUCT_ID'       VALUE D.UNIQUE_SAFETY_DB_PRODUCT_ID,
                        --'UUID'                              VALUE D.UUID,   
                        --'D_8_R_1_KR_1A'                     VALUE I.D_8_R_1_KR_1A,
                        --'D_8_R_1_KR_1B'                     VALUE I.D_8_R_1_KR_1B,
                        --'WHODRUG_ID'                        VALUE I.WHODRUG_ID,
                        --'WHODRUG_VERSION'                   VALUE I.WHODRUG_VERSION,
                                    'TARGET_PI_CODE' value pi.halo_code,   -- ANALYTICS FLAVOR
                                    'TARGET_MPIDs_BY_SOURCE' value get_drug_src(p_mpd_pi_id => pi.mpd_pi_id)
                        format json,   -- ANALYTICS FLAVOR
                                    'CONDITION_TYPE_ID' value i.condition_type_id,
                                    'FORMULATION_FREETEXT' value i.formulation_freetext,
                                    'FORMULATION_FREETEXT_LOCAL' value i.formulation_freetext_local,
                                    'D_8_R_1_LOCAL' value i.d_8_r_1_local,
                                    'D_8_R_SUBSTANCE' value nvl(
                                get_icsr_d_8_r_substance(
                                    p_master_id => p_master_id,
                                    p_revision  => p_revision,
                                    p_pat_id    => i.id
                                ),
                                '[ ]'
                            )
                        format json returning clob)
                    returning clob)
                into v_result
                from
                    gom_e2br3_d_8_r   i
                    left join map_reported_term m on i.map_reported_term_id = m.map_reported_term_id
                    left join mpd_pi            pi on m.mpd_pi_id = pi.mpd_pi_id
                where
                        i.master_id = p_master_id
                    and i.revision = p_revision;

            else
 
            -- Default flavor
                select
                    json_arrayagg(
                        json_object(
                        --'ID'                                 VALUE to_char(I.ID),
                            'MASTER_ID' value to_char(i.master_id),
                                    'REVISION' value to_char(i.revision),
                                    'SEQ_NUM' value i.id,
                                    'D_8_R_1-DRUG_NAME' value coalesce(pi.product_name_variation_display, pi.product_name_variation, i.drug_name_override
                                    , i.migration_drug_term, i.d_8_r_1),   -- ANALYTICS FLAVOR  HLP-4226: Really really populate D.8.r.1 (Drug name) with augmented info
                                    'D_8_R_1-DRUG_NAME_LOCAL' value i.d_8_r_1_local,
                                    'D_8_R_1_EU_1-INVENTED_NAME' value d_8_r_1_eu_1_invented_name,
                                    'D_8_R_1_EU_2-SCIENTIFIC_NAME' value d_8_r_1_eu_2_scientific_name,
                                    'D_8_R_1_EU_3-TRADEMARK_NAME' value d_8_r_1_eu_3_trademark_name,
                                    'D_8_R_1_EU_4-STRENGTH_NAME' value d_8_r_1_eu_4_strength_name,
                                    'D_8_R_1_EU_5-FORM_NAME' value d_8_r_1_eu_5_form_name,
                                    'D_8_R_1_EU_6_CONTAINER_NAME' value i.d_8_r_1_eu_6_container_name,
                                    'D_8_R_1_EU_8_INTENDED_USE' value i.d_8_r_1_eu_8_intended_use,
                                    'D_8_R_1_KR_1A' value i.d_8_r_1_kr_1a,
                                    'D_8_R_1_KR_1B' value i.d_8_r_1_kr_1b,
                                    'D_8_R_2A-MPID_VERSION' value i.d_8_r_2a,
                                    'D_8_R_2B-MPID_CODE' value coalesce(i.mpid_target_override, i.migration_drug_code, i.d_8_r_2b),
                                    'D_8_R_3A-PHPID_VERSION' value i.d_8_r_3a,
                                    'D_8_R_3B-PHPID_CODE' value coalesce(i.phpid_target_override, i.d_8_r_3b),   -- ANALYTICS FLAVOR   -- HLP-4226: Really really populate the PhPID
                                    'D_8_R_4-START_DATE' value i.d_8_r_4,
                                    'D_8_R_5-END_DATE' value i.d_8_r_5,
                                    'D_8_R_6A-INDICATION_MEDDRA_VERSION' value i.d_8_r_6a,
                                    'D_8_R_6B-INDICATION_MEDDRA_CODE' value i.d_8_r_6b,
                                    'D_8_R_7A-REACTION_MEDDRA_VERSION' value i.d_8_r_7a,
                                    'D_8_R_7B-REACTION_MEDDRA_CODE' value i.d_8_r_7b,
                        --'D_8_R_1_KR_1A'                      VALUE I.D_8_R_1_KR_1A,
                        --'D_8_R_1_KR_1B'                      VALUE I.D_8_R_1_KR_1B,
                        --'WHODRUG_ID'                         VALUE I.WHODRUG_ID,
                        --'WHODRUG_VERSION'                    VALUE I.WHODRUG_VERSION,
                                    'CONDITION_TYPE_ID' value i.condition_type_id,
                                    'FORMULATION_FREETEXT_LOCAL' value i.formulation_freetext_local,
                                    'D_8_R_1_LOCAL' value i.d_8_r_1_local,
                                    'D_8_R_SUBSTANCE' value nvl(
                                get_icsr_d_8_r_substance(
                                    p_master_id => p_master_id,
                                    p_revision  => p_revision,
                                    p_pat_id    => i.id
                                ),
                                '[ ]'
                            )
                        format json returning clob)
                    returning clob)
                into v_result
                from
                    gom_e2br3_d_8_r   i
                    left join map_reported_term m on i.map_reported_term_id = m.map_reported_term_id
                    left join mpd_pi            pi on m.mpd_pi_id = pi.mpd_pi_id
                where
                        i.master_id = p_master_id
                    and i.revision = p_revision;

        end case;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_D_8_PATIENT_PAST_DRUGS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_d_8_patient_past_drugs;
   
 
   -- Get D.9.2.r - PATIENT_DEATH_CAUSE (repeatable)
    function get_icsr_d_9_2_patient_death_causes (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_D_9_2_PATIENT_DEATH_CAUSES', 'BEGIN p_Master_ID='
                                                         || p_master_id
                                                         || ', p_Revision='
                                                         || p_revision);
 
      -- GOM_E2BR3_D_9_2_R = PATIENT_DEATH_CAUSE
        select
            json_arrayagg(
                json_object(
                --'ID' VALUE to_char(I.ID),
                    'MASTER_ID' value to_char(i.master_id),
                            'REVISION' value to_char(i.revision),
                            'SEQ_NUM' value i.id,
                            'D_9_2_R_1A-COD_MEDDRA_VERSION' value i.d_9_2_r_1a,         -- Stupid length limit
                            'D_9_2_R_1B-COD_MEDDRA_CODE' value to_char(i.d_9_2_r_1b),   -- Stupid length limit
                            'D_9_2_R_1B_PT_CODE' value i.d_9_2_r_1b_pt_code,
                            'D_9_2_R_1B_HLT_CODE' value i.d_9_2_r_1b_hlt_code,
                            'D_9_2_R_1B_HLGT_CODE' value i.d_9_2_r_1b_hlgt_code,
                            'D_9_2_R_1B_SOC_CODE' value i.d_9_2_r_1b_soc_code,
                            'D_9_2_R_2-COD_TEXT' value i.d_9_2_r_2,                  -- Stupid length limit
                            'D_9_2_R-LOCALTEXT' value i.d_9_2_r_2_local,            -- HLP-4254: DKMA Custom fields   -- HLP-10424: Data elements B8
                            'D_9_2_R-LOCALLANG' value i.d_9_2_r_locallang,           -- HLP-4254: DKMA Custom fields
                            'D_9_2_R_2_LOCAL' value i.d_9_2_r_2_local
                returning clob)
            returning clob)
        into v_result
        from
            gom_e2br3_d_9_2_r i
        where
                i.master_id = p_master_id
            and i.revision = p_revision;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_D_9_2_PATIENT_DEATH_CAUSES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_d_9_2_patient_death_causes;
 
   -- Get D.9.4.r - PATIENT_DEATH --> AUTOPSY DETERMINED CAUSE OF DEATH (repeatable)
    function get_icsr_d_9_4_patient_deaths (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_D_9_4_PATIENT_DEATHS', 'BEGIN p_Master_ID='
                                                   || p_master_id
                                                   || ', p_Revision='
                                                   || p_revision);
      
      -- GOM_E2BR3_D_9_4_R = PATIENT_DEATH
        select
            json_arrayagg(
                json_object(
               --'ID' VALUE to_char(I.ID),
                    'MASTER_ID' value to_char(i.master_id),
                            'REVISION' value to_char(i.revision),
                            'SEQ_NUM' value i.id,
                            'D_9_4_R_1A-AUTOPSY_COD_MEDDRA_VERSION' value i.d_9_4_r_1a,            -- Stupid length limit
                            'D_9_4_R_1B-AUTOPSY_COD_MEDDRA_CODE' value to_char(i.d_9_4_r_1b),   -- Stupid length limit
                            'D_9_4_R_1B_PT_CODE' value i.d_9_4_r_1b_pt_code,
                            'D_9_4_R_1B_HLT_CODE' value i.d_9_4_r_1b_hlt_code,
                            'D_9_4_R_1B_HLGT_CODE' value i.d_9_4_r_1b_hlgt_code,
                            'D_9_4_R_1B_SOC_CODE' value i.d_9_4_r_1b_soc_code,
                            'D_9_4_R_2-AUTOPSY_COD_TEXT' value i.d_9_4_r_2,             -- Stupid length limit
                            'D_9_4_R_2-AUTOPSY_COD_TEXT_LOCAL' value i.d_9_4_r_2_local,   -- HLP-10424: Data elements B8
                            'D_9_4_R-LOCALLANG' value i.d_9_4_r_locallang,      -- HLP-4254: DKMA Custom fields
                            'D_9_4_R_2_LOCAL' value i.d_9_4_r_2_local
                returning clob)
            returning clob)
        into v_result
        from
            gom_e2br3_d_9_4_r i
        where
                i.master_id = p_master_id
            and i.revision = p_revision;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_D_9_4_PATIENT_DEATHS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_d_9_4_patient_deaths;
 
   -- Get D.10.7.1.r - PARENT_MEDICAL_HISTORY (repeatable)
    function get_icsr_d_10_7_1_parent_medical_histories (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_D_10_7_1_PARENT_MEDICAL_HISTORIES', 'BEGIN p_Master_ID='
                                                                || p_master_id
                                                                || ', p_Revision='
                                                                || p_revision);
      
      -- GOM_E2BR3_D_10_7_1_R = PARENT_MEDICAL_HISTORY
        select
            json_arrayagg(
                json_object(
               --'ID'                                 VALUE to_char(I.ID),
                    'MASTER_ID' value to_char(i.master_id),
                            'REVISION' value to_char(i.revision),
                            'SEQ_NUM' value i.id,
                            'D_10_7_1_R_1A-MEDDRA_VERSION' value i.d_10_7_1_r_1a,
                            'D_10_7_1_R_1B-MEDDRA_CODE' value to_char(i.d_10_7_1_r_1b),
                            'D_10_7_1_R_1B_PT_CODE' value i.d_10_7_1_r_1b_pt_code,
                            'D_10_7_1_R_1B_HLT_CODE' value i.d_10_7_1_r_1b_hlt_code,
                            'D_10_7_1_R_1B_HLGT_CODE' value i.d_10_7_1_r_1b_hlgt_code,
                            'D_10_7_1_R_1B_SOC_CODE' value i.d_10_7_1_r_1b_soc_code,
                            'D_10_7_1_R_2-START_DATE' value i.d_10_7_1_r_2,
                            'D_10_7_1_R_3-CONTINUING' value i.d_10_7_1_r_3,
                            'D_10_7_1_R_4-END_DATE' value i.d_10_7_1_r_4,
                            'D_10_7_1_R_5-COMMENTS_TEXT' value i.d_10_7_1_r_5,
                            'D_10_7_1_R_5-COMMENTS_TEXT_LOCAL' value i.d_10_7_1_r_5_local
                returning clob)
            returning clob)
        into v_result
        from
            gom_e2br3_d_10_7_1_r i
        where
                i.master_id = p_master_id
            and i.revision = p_revision;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_D_10_7_1_PARENT_MEDICAL_HISTORIES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_d_10_7_1_parent_medical_histories;

    function get_icsr_d_10_8_substance (
        p_master_id in number,
        p_revision  in number,
        p_par_id    in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_D_10_8_SUBSTANCE', 'BEGIN p_Master_ID='
                                               || p_master_id
                                               || ', p_Revision='
                                               || p_revision);
      
 
            -- Analytics flavor
        select
            json_arrayagg(
                json_object(
                    'MASTER_ID' value to_char(i.master_id),
                            'REVISION' value to_char(i.revision),
                            'SEQ_NUM' value i.id,
                            'MIGRATION_SUBSTANCE_CODE' value i.migration_substance_code,
                            'MIGRATION_SUBSTANCE_TERM' value i.migration_substance_term,
                            'MIGRATION_SUBSTANCE_TYPE' value i.migration_substance_type,
                            'SUBID' value i.subid,
                            'SUBID_TARGET_OVERRIDE' value i.subid_target_override,
                            'SUBID_VERSION' value i.subid_version,
                            'SUBSTANCE_NAME' value i.substance_name,
                            'SUBSTANCE_NAME_OVERRIDE' value i.substance_name_override,
                            'SUBSTANCE_STRENGTH_UNIT' value i.substance_strength_unit,
                            'SUBSTANCE_STRENGTH_VALUE' value i.substance_strength_value,
                            'WHODRUG_ID' value i.whodrug_id,
                            'WHODRUG_VERSION' value i.whodrug_version,
                            'MAP_ICSR_SUBSTANCE_TERM_ID' value i.map_icsr_substance_term_id
                returning clob)
            returning clob)
        into v_result
        from
            gom_e2br3_d_10_8_r_substance i
        where
                i.master_id = p_master_id
            and i.revision = p_revision
            and i.gom_e2br3_d_10_8_r_id = p_par_id;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_D_10_8_SUBSTANCE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_d_10_8_substance;
 
   -- Get D.10.8.r - PARENT_PAST_DRUG (repeatable)
    function get_icsr_d_10_8_parent_past_drugs (
        p_master_id in number,
        p_revision  in number,
        p_flavor    in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_D_10_8_PARENT_PAST_DRUGS', 'BEGIN p_Master_ID='
                                                       || p_master_id
                                                       || ', p_Revision='
                                                       || p_revision);
      
      -- GOM_E2BR3_D_10_8_R = PARENT_PAST_DRUG
        case p_flavor
            when k_flavor_analytics then
 
            -- Analytics flavor
                select
                    json_arrayagg(
                        json_object(
                     --'ID'                                      VALUE to_char(I.ID),
                            'MASTER_ID' value to_char(i.master_id),
                                    'REVISION' value to_char(i.revision),
                                    'SEQ_NUM' value i.id,
                     --'D_10_8_R_1-DRUG_NAME'                    VALUE I.D_10_8_R_1,
                                    'D_10_8_R_1-DRUG_NAME' value coalesce(pi.product_name_variation_display, pi.product_name_variation
                                    , i.drug_name_override, i.migration_drug_term, i.d_10_8_r_1),   -- ANALYTICS FLAVOR  HLP-4226: Really really populate D.10.8.r.1 (Drug name) with augmented info
                                    'D_10_8_R_1-DRUG_NAME_LOCAL' value i.d_10_8_r_1_local,
                                    'D_10_8_R_EU_1-INVENTED_NAME' value i.d_10_8_r_1_eu_1_invented_name,     -- TODO: Tag names wrong in output
                                    'D_10_8_R_EU_2-SCIENTIFIC_NAME' value i.d_10_8_r_1_eu_2_scientific_name,   -- TODO: Tag names wrong in output
                                    'D_10_8_R_EU_3-TRADEMARK_NAME' value i.d_10_8_r_1_eu_3_trademark_name,    -- TODO: Tag names wrong in output
                                    'D_10_8_R_EU_4-STRENGTH_NAME' value i.d_10_8_r_1_eu_4_strength_name,     -- TODO: Tag names wrong in output
                                    'D_10_8_R_EU_5-FORM_NAME' value i.d_10_8_r_1_eu_5_form_name,         -- TODO: Tag names wrong in output
                                    'D_10_8_R_2A-MPID_VERSION' value i.d_10_8_r_2a,
                                    'D_10_8_R_2B-MPID_CODE' value coalesce(i.mpid_target_override, i.d_10_8_r_2b),   -- ANALYTICS FLAVOR
                                    'D_10_8_R_3A-PHPID_VERSION' value i.d_10_8_r_3a,
                                    'D_10_8_R_3B-PHPID_CODE' value coalesce(i.phpid_target_override, i.d_10_8_r_3b),   -- HLP-4226: Really really populate the PhPID
                                    'D_10_8_R_4-START_DATE' value i.d_10_8_r_4,
                                    'D_10_8_R_5-END_DATE' value i.d_10_8_r_5,
                                    'D_10_8_R_6A-INDICATION_MEDDRA_VERSION' value i.d_10_8_r_6a,
                                    'D_10_8_R_6B-INDICATION_MEDDRA_CODE' value to_char(i.d_10_8_r_6b),
                                    'D_10_8_R_7A-INDICATION_MEDDRA_VERSION' value i.d_10_8_r_7a,
                                    'D_10_8_R_7B-INDICATION_MEDDRA_CODE' value to_char(i.d_10_8_r_7b),
                     --'PRODUCT_TYPE'                            VALUE to_char(D.PRODUCT_TYPE),
                     --'UNIQUE_SAFETY_DB_PRODUCT_ID'             VALUE D.UNIQUE_SAFETY_DB_PRODUCT_ID,
                     --'UUID'                                    VALUE D.UUID,   
                     --'D_10_8_R_1_KR_1A'                        VALUE I.D_10_8_R_1_KR_1A,
                     --'D_10_8_R_1_KR_1B'                        VALUE I.D_10_8_R_1_KR_1B,
                     --'WHODRUG_ID'                              VALUE I.WHODRUG_ID,
                     --'WHODRUG_VERSION'                         VALUE I.WHODRUG_VERSION,
                                    'TARGET_PI_CODE' value pi.halo_code,   -- ANALYTICS FLAVOR
                                    'TARGET_MPIDs_BY_SOURCE' value get_drug_src(p_mpd_pi_id => pi.mpd_pi_id)
                        format json,   -- ANALYTICS FLAVOR
                                    'FORMULATION_FREETEXT' value i.formulation_freetext,
                                    'FORMULATION_FREETEXT_LOCAL' value i.formulation_freetext_local,
                                    'D_10_8_R_1_LOCAL' value i.d_10_8_r_1_local,
                                    'D_10_8_R_SUBSTANCE' value nvl(
                                get_icsr_d_10_8_substance(
                                    p_master_id => p_master_id,
                                    p_revision  => p_revision,
                                    p_par_id    => i.id
                                ),
                                '[ ]'
                            )
                        format json returning clob)
                    returning clob)
                into v_result
                from
                    gom_e2br3_d_10_8_r i
                    left join map_reported_term  m on i.map_reported_term_id = m.map_reported_term_id
                    left join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
                where
                        i.master_id = p_master_id
                    and i.revision = p_revision;

            else
 
            -- Default flavour
                select
                    json_arrayagg(
                        json_object(
                     --'ID' VALUE to_char(I.ID),
                            'MASTER_ID' value to_char(i.master_id),
                                    'REVISION' value to_char(i.revision),
                                    'SEQ_NUM' value i.id,
                     --'D_10_8_R_1-DRUG_NAME'                    VALUE I.D_10_8_R_1,
                                    'D_10_8_R_1-DRUG_NAME' value coalesce(pi.product_name_variation_display, pi.product_name_variation
                                    , i.drug_name_override, i.migration_drug_term, i.d_10_8_r_1),   -- ANALYTICS FLAVOR  HLP-4226: Really really populate D.10.8.r.1 (Drug name) with augmented info
                                    'D_10_8_R_1-DRUG_NAME_LOCAL' value i.d_10_8_r_1_local,
                                    'D_10_8_R_1_EU_1-INVENTED_NAME' value i.d_10_8_r_1_eu_1_invented_name,
                                    'D_10_8_R_1_EU_2-SCIENTIFIC_NAME' value i.d_10_8_r_1_eu_2_scientific_name,
                                    'D_10_8_R_1_EU_3-TRADEMARK_NAME' value i.d_10_8_r_1_eu_3_trademark_name,
                                    'D_10_8_R_1_EU_4-STRENGTH_NAME' value i.d_10_8_r_1_eu_4_strength_name,
                                    'D_10_8_R_1_EU_5-FORM_NAME' value i.d_10_8_r_1_eu_5_form_name,
                                    'D_10_8_R_2A-MPID_VERSION' value i.d_10_8_r_2a,
                                    'D_10_8_R_2B-MPID_CODE' value i.d_10_8_r_2b,
                                    'D_10_8_R_3A-PHPID_VERSION' value i.d_10_8_r_3a,
                                    'D_10_8_R_3B-PHPID_CODE' value coalesce(i.phpid_target_override, i.d_10_8_r_3b),   -- HLP-4226: Really really populate the PhPID
                                    'D_10_8_R_4-START_DATE' value i.d_10_8_r_4,
                                    'D_10_8_R_5-END_DATE' value i.d_10_8_r_5,
                                    'D_10_8_R_6A-INDICATION_MEDDRA_VERSION' value i.d_10_8_r_6a,
                                    'D_10_8_R_6B-INDICATION_MEDDRA_CODE' value to_char(i.d_10_8_r_6b),
                                    'D_10_8_R_7A-INDICATION_MEDDRA_VERSION' value i.d_10_8_r_7a,
                                    'D_10_8_R_7B-INDICATION_MEDDRA_CODE' value to_char(i.d_10_8_r_7b),
                     --'PRODUCT_TYPE'                            VALUE to_char(D.PRODUCT_TYPE),
                     --'UNIQUE_SAFETY_DB_PRODUCT_ID'             VALUE D.UNIQUE_SAFETY_DB_PRODUCT_ID,
                     --'UUID'                                    VALUE D.UUID,   
                     --'D_10_8_R_1_KR_1A'                        VALUE I.D_10_8_R_1_KR_1A,
                     --'D_10_8_R_1_KR_1B'                        VALUE I.D_10_8_R_1_KR_1B,
                     --'WHODRUG_ID'                              VALUE I.WHODRUG_ID,
                     --'WHODRUG_VERSION'                         VALUE I.WHODRUG_VERSION,
                                    'FORMULATION_FREETEXT' value i.formulation_freetext,
                                    'FORMULATION_FREETEXT_LOCAL' value i.formulation_freetext_local,
                                    'D_10_8_R_1_LOCAL' value i.d_10_8_r_1_local,
                                    'D_10_8_R_SUBSTANCE' value nvl(
                                get_icsr_d_10_8_substance(
                                    p_master_id => p_master_id,
                                    p_revision  => p_revision,
                                    p_par_id    => i.id
                                ),
                                '[ ]'
                            )
                        format json returning clob)
                    returning clob)
                into v_result
                from
                    gom_e2br3_d_10_8_r i
                    left join map_reported_term  m on i.map_reported_term_id = m.map_reported_term_id
                    left join mpd_pi             pi on m.mpd_pi_id = pi.mpd_pi_id
                where
                        i.master_id = p_master_id
                    and i.revision = p_revision;

        end case;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_D_10_8_PARENT_PAST_DRUGS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_d_10_8_parent_past_drugs;
   
 
 
   -- Get D - Patient (1:1)
    function get_icsr_d_patient (
        p_master_id in number,
        p_revision  in number,
        p_flavor    in number
    ) return clob is

        v_patient_medical_histories clob;
        v_patient_past_drugs        clob;
        v_patient_death_causes      clob;
        v_patient_deaths            clob;
        v_parent_medical_histories  clob;
        v_parent_past_drugs         clob;
        v_result                    clob;
    begin
        log_debug('GET_ICSR_D_PATIENT', 'BEGIN p_Master_ID='
                                        || p_master_id
                                        || ', p_Revision='
                                        || p_revision);
      
      -- Get Patient Medical history
        v_patient_medical_histories := nvl(
            get_icsr_d_7_1_patient_medical_histories(p_master_id, p_revision),
            '[ ]'
        );
 
      -- Get Patient Past Drug history
        v_patient_past_drugs := nvl(
            get_icsr_d_8_patient_past_drugs(p_master_id, p_revision, p_flavor),
            '[ ]'
        );
 
      -- Get Patient Death Cause
        v_patient_death_causes := nvl(
            get_icsr_d_9_2_patient_death_causes(p_master_id, p_revision),
            '[ ]'
        );
 
      -- Get Patient Death
        v_patient_deaths := nvl(
            get_icsr_d_9_4_patient_deaths(p_master_id, p_revision),
            '[ ]'
        );
 
      -- Get Parent Medical History
        v_parent_medical_histories := nvl(
            get_icsr_d_10_7_1_parent_medical_histories(p_master_id, p_revision),
            '[ ]'
        );
 
      -- Get Parent Medical History
        v_parent_past_drugs := nvl(
            get_icsr_d_10_8_parent_past_drugs(p_master_id, p_revision, p_flavor),
            '[ ]'
        );
      
      -- GOM_E2BR3_D = PATIENT
        select
         --JSON_OBJECT ('D-PATIENT' VALUE
            json_object(
               --'ID' VALUE to_char(D.ID),
                'MASTER_ID' value to_char(d.master_id),
                        'REVISION' value to_char(d.revision),
                        'SEQ_NUM' value d.id,
                        'D_1-PATIENT_NAME' value d.d_1,
                        'D_1-PATIENT_NAME_LOCAL' value d.d_1_local,
                        'D_1_1_1-PATIENT_MED_RECORD_NUM' value d.d_1_1_1,
                        'D_1_1_2-PATIENT_SPECIALIST_RECORD_NUM' value d.d_1_1_2,
                        'D_1_1_3-PATIENT_HOSPITAL_RECORD_NUM' value d.d_1_1_3,
                        'D_1_1_4-PATIENT_INVESTIGATION_NUM' value d.d_1_1_4,
                        'D_2-AGE-INFORMATION' value
                    json_object(
                        'D_2_1-PATIENT_BIRTH_DATE' value d.d_2_1,
                  --'D_2_1_DKMA_1-DK_CPR_NO' VALUE D.D_2_PID,
                                'D_2_2A-ONSET_AGE_VALUE' value to_char(d.d_2_2a),
                                'D_2_2B-ONSET_AGE_UNIT' value d.d_2_2b,
                                'D_2_2_1A-GEST_PERIOD_VALUE' value to_char(d.d_2_2_1a),
                                'D_2_2_1B-GEST_PERIOD_UNIT' value d.d_2_2_1b,
                                'D_2_3-PATIENT_AGE_GROUP_CODE' value to_char(d.d_2_3)
                    ),
                        'D_3-PATIENT_WEIGHT' value to_char(d.d_3),
                        'D_4-PATIENT_HEIGHT' value to_char(d.d_4),
                        'D_5-PATIENT_GENDER' value d.d_5,
                        'D_6-PATIENT_LAST_MENSTRUAL_DATE' value d.d_6,
               -- D.7.1.r - Patient Medical Histories
                        'D_7_1-PATIENT_MEDICAL_HISTORIES' value v_patient_medical_histories
            format json,
                        'D_7_2-PATIENT_MED_HIST_TEXT' value d.d_7_2,
                        'D_7_2-PATIENT_MED_HIST_TEXT_LOCAL' value d.d_7_2_local,
                        'D_7_3-PATIENT_CONCOMITTANT_THERAPIES' value d.d_7_3,
                        'D_7_3-PATIENT_CONCOMITTANT_THERAPIES_LOCAL' value d.d_7_3_local,
               -- D.8.r - Patient Past Drugs
                        'D_8-PATIENT_PAST_DRUGS' value v_patient_past_drugs
            format json,
                        'D_9_1-PATIENT_DEATH_DATE' value d.d_9_1,
               -- D.9.2.r - Reported Cause(s) of Death
                        'D_9_2-PATIENT_DEATH_CAUSES' value v_patient_death_causes
            format json,
                        'D_9_3-PATIENT_AUTOPSY_DONE_FLAG' value d.d_9_3,
               -- D.9.4.r - Autopsy-determined Cause(s) of Death (repeatable)
                        'D_9_4-PATIENT_DEATHS' value v_patient_deaths
            format json,
               -- D.10 - PARENT
                        'D_10-PARENT' value
                    json_object(
                        'D_10_1-PARENT_IDENTIFICATION' value d.d_10_1,
                                'D_10_1-PARENT_IDENTIFICATION_LOCAL' value d.d_10_1_local,
                                'D_10_2_1-PARENT_BIRTH_DATE' value d.d_10_2_1,
                  --'D_10_2_1_DKMA_1-DK_CPR_NO' VALUE D.D_10_2_PID,
                                'D_10_2_2A-PARENT_AGE_VALUE' value to_char(d.d_10_2_2a),
                                'D_10_2_2B-PARENT_AGE_UNIT' value d.d_10_2_2b,
                                'D_10_3-PARENT_LAST_MENSTRUAL_DATE' value d.d_10_3,
                                'D_10_4-PARENT_WEIGHT' value to_char(d.d_10_4),
                                'D_10_5-PARENT_HEIGHT' value to_char(d.d_10_5),
                                'D_10_6-PARENT_GENDER' value d.d_10_6
                    ),
                        'D_10_7_1-PARENT_MEDICAL_HISTORY' value v_parent_medical_histories
            format json,
               -- D.10.7.1.r - Parent Medical History
                        'D_10_7_2-PARENT_MED_HIST_TEXT' value d.d_10_7_2,
                        'D_10_7_2-PARENT_MED_HIST_TEXT_LOCAL' value d.d_10_7_2_local,
               --'RESULTSTESTSPROCEDURES' VALUE D.RESULTSTESTSPROCEDURES,
               -- D.10.8.r - Parent Past Drug History
                        'D_10_8-PARENT_PAST_DRUGS' value v_parent_past_drugs
            format json,
                        'PATIENT_COMPANY_CODE' value patient_company_code,   -- Extension for MHRA
                        'PATIENT_GIVEN_NAME' value patient_given_name,   -- Extension for MHRA
                        'PATIENTETHNICITY' value patientethnicity,   -- HLP-3444: Extension for MHRA (RedAnt)
                        'PARENTAGEGROUP' value parentagegroup,   -- HLP-3444: Extension for MHRA (RedAnt)
                        'PARENT_SOCIALSEC_NUMBER' value parent_socialsec_number,   -- HLP-4254: DKMA Custom fields
                        'PATIENT_SOCIALSEC_NUMBER' value patient_socialsec_number,   -- HLP-4254: DKMA Custom fields
                        'IS_PREGNANT' value d.is_pregnant,
                        'PREG_DUE_DATE' value to_char(d.preg_due_date),
                        'PREG_NUM_OF_FETUS' value d.preg_num_of_fetus,
                        'PREG_PROSPECTIVE' value d.preg_prospective,
                        'IS_PREGNANT_ID' value d.is_pregnant_id,
                        'PATIENT_RACE' value d.patient_race,
                        'PARENT_RACE' value d.parent_race,
                        'CORONA_CONFIRMED_FLAG' value d.corona_confirmed_flag,
                        'IMDRF_MISSING_CODE_HEALTH_EFFECT' value d.imdrf_missing_code_health_effect,
                        'INCISION_SITE' value d.incision_site,
                        'NUM_PATIENTS_INVOLVED' value d.num_patients_involved,
                        'PATIENT_MEDICAL_INSTITUTION_LOCAL' value d.patient_medical_institution_local,
                        'PATIENT_PREGNANCY_DESCRIPTION_LOCAL' value d.patient_pregnancy_description_local,
                        'STUDY_PATIENT_NUM' value d.study_patient_num,
                        'NEONATE_DEL_DATE' value d.neonate_del_date,
                        'D_10_7_2-LOCAL' value d.d_10_7_2_local,
                        'PATIENT_ID' value d.patient_id,
                        'RANDOMIZATION_NUMBER' value d.randomization_number
            --)
            returning clob)
        into v_result
        from
            gom_e2br3_d d
        where
                d.master_id = p_master_id
            and d.revision = p_revision;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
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
 
   -- Get GET_ICSR_REACTION_CUSTOM_FIELDS
    function get_icsr_reaction_custom_fields (
        p_master_id        in number,
        p_revision         in number,
        p_reaction_id      in number,
        p_reaction_seq_num in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_REACTION_CUSTOM_FIELDS', 'BEGIN p_Reaction_ID='
                                                     || p_reaction_id
                                                     || ', p_Reaction_Seq_Num='
                                                     || p_reaction_seq_num);
      
      -- GOM_MASTER_METADATA
        select
         -- Dirty and filthy
            to_clob('['
                    ||
                    listagg(replace(
                        json_object(
                            '~FIELD_NAME~' value field_name
                        ),
                        '~FIELD_NAME~',
                        field_value
                    ),
                            ','
                            || chr(13) || chr(10)) within group(
                    order by
                        field_value
                    )
                    || ']')
        into v_result
        from
            (
                select
                    r.field_name,
                    r.field_value
                from
                    adr_reaction_field r
                where
                    r.adr_reaction_id = p_reaction_id
                union
                select
                    gmm.dataelement_name                         as field_name,
                    dbms_lob.substr(gmm.dataelement_value, 4000) as field_value   -- HLP-8402: Consolidation. --> HLP-8681 later on
                from
                    gom_master_metadata gmm
                where
                        gmm.master_id = p_master_id
                    and gmm.master_revision = p_revision
                    and upper(gmm.dataelement_name) like 'REACTION/%'
                    and gmm.score_type = 3
            );

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_REACTION_CUSTOM_FIELDS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_reaction_custom_fields;

    function get_icsr_dev_si_period (
        p_master_id  in number,
        p_revision   in number,
        p_dev_inc_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_DEV_SI_PERIOD', 'BEGIN p_Master_ID='
                                            || p_master_id
                                            || ', p_Revision='
                                            || p_revision);
        select
            json_arrayagg(
                json_object(
                    'MASTER_ID' value to_char(i.master_id),
                            'REVISION' value to_char(i.revision),
                            'COUNTRY_SIM_DEV' value i.country_sim_dev,
                            'COUNTRY_SIM_INC' value i.country_sim_inc,
                            'EEA_CH_TR_SIM_DEV' value i.eea_ch_tr_sim_dev,
                            'EEA_CH_TR_SIM_INC' value i.eea_ch_tr_sim_inc,
                            'END_DATE' value i.end_date,
                            'GOM_DEV_SI_PERIOD_ID' value to_char(i.gom_dev_si_period_id),
                            'GOM_DEV_SIMILAR_INCIDENTS_ID' value to_char(i.gom_dev_similar_incidents_id),
                            'PERIOD_TYPE_ID' value i.period_type_id,
                            'SEQ_NUM' value i.gom_dev_si_period_id,
                            'START_DATE' value i.start_date,
                            'WORLD_SIM_DEV' value i.world_sim_dev,
                            'WORLD_SIM_INC' value i.world_sim_inc
                returning clob)
            returning clob)
        into v_result
        from
            gom_dev_si_period i
        where
                i.master_id = p_master_id
            and i.revision = p_revision
            and i.gom_dev_similar_incidents_id = p_dev_inc_id;

        return v_result;
    exception
        when no_data_found then
            -- This will happen a lot
            return null;
        when others then
            -- Log Error
            log_error('GET_ICSR_DEV_SI_PERIOD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
            
            -- Make the caller aware
            raise;
    end get_icsr_dev_si_period;

    function get_icsr_dev_similar_inc (
        p_master_id in number,
        p_revision  in number,
        p_id        in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_DEV_SIMILAR_INC', 'BEGIN p_Master_ID='
                                              || p_master_id
                                              || ', p_Revision='
                                              || p_revision);
        select
            json_arrayagg(
                json_object(
                    'MASTER_ID' value to_char(i.master_id),
                            'REVISION' value to_char(i.revision),
                            'GOM_DEV_SIMILAR_INCIDENTS_ID' value to_char(i.gom_dev_similar_incidents_id),
                            'HOW_WERE_DETERMINED' value i.how_were_determined,
                            'IMDRF_CODES_ANNEX_A_FLAG' value i.imdrf_codes_annex_a_flag,
                            'IMDRF_CODES_ANNEX_C_FLAG' value i.imdrf_codes_annex_c_flag,
                            'MD_CODES_CHOICE1_CODE' value i.md_codes_choice1_code,
                            'MD_CODES_CHOICE1_TERM' value i.md_codes_choice1_term,
                            'NUMBER_BASED_ON' value i.number_based_on,
                            'NUMBER_BASED_ON_OTHER_NARRATIVE' value i.number_based_on_other_narrative,
                            'OTHER_IN_HOUSE_CODES' value i.other_in_house_codes,
                            'OTHER_IN_HOUSE_CODES_TEXT' value i.other_in_house_codes_text,
                            'OTHER_REPG_CODES_FLAG' value i.other_repg_codes_flag,
                            'OTHER_REPG_CODES_TEXT' value i.other_repg_codes_text,
                            'ROOT_CAUSE_CODES_CHOICE1_CODE' value i.root_cause_codes_choice1_code,
                            'ROOT_CAUSE_CODES_CHOICE1_TERM' value i.root_cause_codes_choice1_term,
                            'SIMILAR_VARIANT' value i.similar_variant,
                            'SIMILAR_VARIANT_DETAILS' value i.similar_variant_details,
                            'SI_PERIOD' value nvl(
                        get_icsr_dev_si_period(
                            p_master_id  => p_master_id,
                            p_revision   => p_revision,
                            p_dev_inc_id => i.gom_dev_similar_incidents_id
                        ),
                        '[ ]'
                    )
                format json returning clob)
            returning clob)
        into v_result
        from
            gom_dev_similar_incidents i
        where
                i.master_id = p_master_id
            and i.revision = p_revision
            and i.event_id = p_id;

        return v_result;
    exception
        when no_data_found then
            -- This will happen a lot
            return null;
        when others then
            -- Log Error
            log_error('GET_ICSR_DEV_SIMILAR_INC',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
            
            -- Make the caller aware
            raise;
    end get_icsr_dev_similar_inc;
 
   -- Get E - REACTION (repeatable)
    function get_icsr_e_reactions (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_E_REACTIONS', 'BEGIN p_Master_ID='
                                          || p_master_id
                                          || ', p_Revision='
                                          || p_revision);
      
      -- GOM_E2BR3_E = REACTION
        select
            json_arrayagg(
                json_object(
               --'ID' VALUE to_char(E.ID),
                    'MASTER_ID' value to_char(e.master_id),
                            'REVISION' value to_char(e.revision),
                            'SEQ_NUM' value e.id,
                            'E_I_1_1A-REACTION_TEXT_NATIVE_LANG' value e.e_i_1_1a,
                            'E_I_1_1B-REACTION_TEXT_LANG_CODE' value e.e_i_1_1b,
                            'E_I_1_2-REACTION_TEXT_TRANSLATION' value e.e_i_1_2,
               --'E_I_1_2-REACTION_TEXT_TRANSLATION_LOCAL'  VALUE E.E_I_1_2_LOCAL,  -- Dropped 
                            'E_I_2_1A-REACTION_MEDDRA_VERSION' value nvl(e.meddra_version_override, e.e_i_2_1a),   -- HLP-4357
                            'E_I_2_1B-REACTION_MEDDRA_CODE' value to_char(e.e_i_2_1b),
                            'E_I_3_1-TERM_HIGHLIGHTED' value to_char(e.e_i_3_1),
                            'E_I_3_2A-RESULTS_IN_DEATH_FLAG' value e.e_i_3_2a,
                            'E_I_3_2B-LIFE_THREATENING_FLAG' value e.e_i_3_2b,
                            'E_I_3_2C-PROLONGED_HOSP_FLAG' value e.e_i_3_2c,
                            'E_I_3_2D-DISABLING_FLAG' value e.e_i_3_2d,
                            'E_I_3_2E-CONGENITAL_ANOMALY_FLAG' value e.e_i_3_2e,
                            'E_I_3_2F-OTHER_MED_IMPORTANT_COND' value e.e_i_3_2f,
                            'E_I_4-START_DATE' value e.e_i_4,
                            'E_I_5-END_DATE' value e.e_i_5,
                            'E_I_6A-DURATION_VALUE' value to_char(e.e_i_6a),
                            'E_I_6B-DURATION_UNIT' value e.e_i_6b,
                            'E_I_7-OUTCOME_CODE' value to_char(e.e_i_7),
                            'E_I_8-MEDICAL_CONFIRMATION' value e.e_i_8,
                            'E_I_9-REACTION_COUNTRY_CODE' value e.e_i_9,
               --'E_I_INTENSITY'                    VALUE E.E_I_INTENSITY
                            'E_I_INTENSITY' value e.e_i_intensity,
                            'E_I_ONSET_LATENCY' value e.e_i_onset_latency,
                            'E_I_INTENSITY_LOCAL' value e.e_i_intensity_local,
                            'E_I_ONSET_LATENCY_LOCAL' value e.e_i_onset_latency_local,
               --'UUID'                             VALUE E.UUID,
                            'TREATMENT_POSSIBLE_FLAG' value
                        case e.treatment_possible_flag
                            when 1 then
                                'Y'
                            else
                                'N'
                        end,
                            'TREATMENT_DESCRIPTION_TEXT' value e.treatment_description_text,
                            'SERIOUSNESS_MILD' value e.seriousnessmild,   -- HLP-3444: Extension for MHRA (RedAnt)
                            'SERIOUSNESS_UNCOMFORTABLE' value e.seriousnessuncomfortable,   -- HLP-3444: Extension for MHRA (RedAnt)
                            'SERIOUSNESS_AFFECT_LIFESTYLE' value e.seriousnessaffectlifestyle,   -- HLP-3444: Extension for MHRA (RedAnt)
                            'IS_INFECTION' value e.is_infection,
                            'SORT_ORDER' value e.sort_order,
                            'DEV_CORONA_CONFIRMED_FLAG' value e.dev_corona_confirmed_flag,
                            'DEV_IMDRF_CODE_MISSING' value e.dev_imdrf_code_missing,
                            'SEQUELAE_FREETEXT' value e.sequelae_freetext,
                            'SEQUELAE_FREETEXT_LOCAL' value e.sequelae_freetext_local,
                            'TREATMENT_DESCRIPTION_TEXT' value e.treatment_description_text,
                            'TREATMENT_DESCRIPTION_TEXT_LOCAL' value e.treatment_description_text_local,
                            'DEV_BREAST_CAPSULECTOMY_FLAG' value e.dev_breast_capsulectomy_flag,
                            'DEV_COVID_TEST_CONFIRMED_FLAG' value e.dev_covid_test_confirmed_flag,
                            'DEV_COVID_TEST_DETAILS' value e.dev_covid_test_details,
                            'DEV_EVENT_PROCEDURE_TYPE' value e.dev_event_procedure_type,
                            'DEV_INCIDENT_CLASSIFICATION' value e.dev_incident_classification,
                            'DEV_MALFUNCTION_FLAG' value e.dev_malfunction_flag,
                            'DEV_MW_REPORT_TYPE' value e.dev_mw_report_type,
                            'DEV_RECEIPT_DATE' value e.dev_receipt_date,
                            'DEV_REMEDIAL_ACTION' value e.dev_remedial_action,
                            'DEV_REMEDIAL_ACTION_HCF' value e.dev_remedial_action,
                            'DEV_SERIOUSNESS_FLAG' value e.dev_seriousness_flag,
                            'DEV_SUMMARY_COUNT' value e.dev_summary_count,
                            'DEV_SUMMARY_FLAG' value e.dev_summary_flag,
                            'DEV_ADV_EVENT_FLAG' value e.dev_adv_event_flag,
                            'DEV_EVENT_DESC' value e.dev_event_desc,
                            'DEV_INJURY_STATUS' value e.dev_injury_status,
                            'DEV_EVENT_DESC_LOCAL' value e.dev_event_desc_local,
                            'CUSTOM' value get_icsr_reaction_custom_fields(
                        p_master_id        => p_master_id,
                        p_revision         => p_revision,
                        p_reaction_id      => e.id,
                        p_reaction_seq_num => e.id
                    )
                format json,
                            'DEV_SIMILAR_INC' value nvl(
                        get_icsr_dev_similar_inc(
                            p_master_id => p_master_id,
                            p_revision  => p_revision,
                            p_id        => e.id
                        ),
                        '[ ]'
                    )
                format json returning clob)
            returning clob)
        into v_result
        from
            gom_e2br3_e e
        where
                e.master_id = p_master_id
            and e.revision = p_revision;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_E_REACTIONS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_e_reactions;

    function get_icsr_e_x_references (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_E_X_REFERENCES', 'BEGIN p_Master_ID='
                                             || p_master_id
                                             || ', p_Revision='
                                             || p_revision);
      
      -- Get Study Registrations
--      v_study_regs := NVL(GET_ICSR_C_5_1_STUDY_REGISTRATIONS (p_Master_ID, p_Revision), '[ ]');
 
      -- GOM_E2BR3_C = STUDY
        select
            json_object(
            --'ID' VALUE to_char(SR.ID),
                'MASTER_ID' value to_char(sr.master_id),
                        'REVISION' value to_char(sr.revision),
                        'REF_TYPE' value sr.ref_type,
                        'REF_VALUE' value sr.ref_value
            returning clob)
        into v_result
        from
            gom_e2br3_e_x_references sr
        where
                sr.master_id = p_master_id
            and sr.revision = p_revision;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_E_X_REFERENCES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_e_x_references;
 
   -- Get F - TEST
    function get_icsr_f_tests (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_F_TESTS', 'BEGIN p_Master_ID='
                                      || p_master_id
                                      || ', p_Revision='
                                      || p_revision);
      
      -- F = TEST
        select
            json_arrayagg(
                json_object(
               --'ID' VALUE to_char(T.ID),
                    'MASTER_ID' value to_char(t.master_id),
                            'REVISION' value to_char(t.revision),
                            'SEQ_NUM' value t.id,
                            'F_R_1-TEST_DATE' value t.f_r_1,
                            'F_R_2_1-TEST_NAME_TEXT' value t.f_r_2_1,
                            'F_R_2_1-TEST_NAME_TEXT_LOCAL' value t.f_r_2_1_local,
                            'F_R_2_2A-TEST_MEDDRA_VERSION' value t.f_r_2_2a,
                            'F_R_2_2B-TEST_MEDDRA_CODE' value to_char(t.f_r_2_2b),
                            'F_R_3_1-TEST_RESULT_CODE' value to_char(t.f_r_3_1),
                            'F_R_3_2-TEST_RESULT_VALUE' value t.f_r_3_2,
                            'F_R_3_3-TEST_RESULT_UNIT' value t.f_r_3_3,
                            'F_R_3_4-TEST_RESULT_TEXT' value t.f_r_3_4,
                            'F_R_3_4-TEST_RESULT_TEXT_LOCAL' value t.f_r_3_4_local,
                            'F_R_4A-NORMAL_LOW_VALUE' value t.f_r_4,
                            'F_R_4B-NORMAL_LOW_UNIT' value t.f_r_4_unit,  -- HALO additional
                            'F_R_5A-NORMAL_HIGH_VALUE' value t.f_r_5,
                            'F_R_5B-NORMAL_HIGH_UNIT' value t.f_r_5_unit,  -- HALO additional
                            'F_R_6-COMMENTS_TEXT' value t.f_r_6,
                            'F_R_6-COMMENTS_TEXT_LOCAL' value t.f_r_6_local,
                            'F_R_7-MORE_INFO_AVAILABLE' value t.f_r_7,
                            'F_R_2_2B_HLGT_CODE' value t.f_r_2_2b_hlgt_code,
                            'F_R_2_2B_HLT_CODE' value t.f_r_2_2b_hlt_code,
                            'F_R_2_2B_PT_CODE' value t.f_r_2_2b_pt_code,
                            'F_R_2_2B_SOC_CODEE' value t.f_r_2_2b_soc_code
                returning clob)
            returning clob)
        into v_result
        from
            gom_e2br3_f_r t
        where
                t.master_id = p_master_id
            and t.revision = p_revision;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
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
 
   -- Get G = DRUG Sources MPIDs
    function get_drug_substance_src_subids (
        p_halo_code_substance in varchar2,
        p_halo_code_source    in varchar2
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_DRUG_SUBSTANCE_SRC_SUBIDS', 'BEGIN p_HALO_CODE_Substance='
                                                   || p_halo_code_substance
                                                   || ', p_Halo_Code_Source='
                                                   || p_halo_code_source);
      
      -- GOM_E2BR3_G_K_2_3_R = DRUG SUBSTANCE
        select
            json_arrayagg(
                json_object(
                    'SUBID' value src.public_subid
                returning clob)
            returning clob)
        into v_result
        from
            (
                select distinct
                    subid.public_subid
                from
                         mpd_substance s
                    join mpd_substance_subid subid on s.mpd_substance_id = subid.mpd_substance_id
                    join mpd_st_source       src on subid.mpd_st_source_id = s.mpd_st_source_id
                where
                        s.halo_code = upper(p_halo_code_substance)
                    and src.halo_code = upper(p_halo_code_source)
                    and s.replaced_date is null
                    and s.nullified_date is null
            ) src;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_DRUG_SUBSTANCE_SRC_SUBIDS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_drug_substance_src_subids;
 
   -- Get G_k_2_3_r = DRUG SUBSTANCE Sources
    function get_drug_substance_src (
        p_halo_code_substance in varchar2
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_DRUG_SUBSTANCE_SRC', 'BEGIN p_HALO_CODE_Substance=' || p_halo_code_substance);
      
      -- GOM_E2BR3_G_K_2_3_R = DRUG SUBSTANCE
        select
            json_arrayagg(
                json_object(
                    'HALO_CODE_SOURCE' value src.halo_code_source,
                            'TARGET_SUBIDs' value get_drug_substance_src_subids(
                        p_halo_code_substance => p_halo_code_substance,
                        p_halo_code_source    => src.halo_code_source
                    )
                format json returning clob)
            returning clob)
        into v_result
        from
            (
                select distinct
                    src.halo_code as halo_code_source
                from
                         mpd_substance s
                    join mpd_substance_subid subid on s.mpd_substance_id = subid.mpd_substance_id
                    join mpd_st_source       src on subid.mpd_st_source_id = s.mpd_st_source_id
                where
                        s.halo_code = upper(p_halo_code_substance)
                    and s.replaced_date is null
                    and s.nullified_date is null
            ) src;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_DRUG_SUBSTANCE_SRC',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_drug_substance_src;
 
   -- Get G_k_2_3_r - DRUG_SUBSTANCE
    function get_icsr_g_k_2_3_drug_substances (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_drug_seq_num in number,
        p_flavor       in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_G_k_2_3_DRUG_SUBSTANCES', 'BEGIN p_Drug_ID=' || p_drug_id);
      
      -- GOM_E2BR3_G_K_2_3_R = DRUG SUBSTANCE
        case p_flavor
         -- Include custom tags
            when k_flavor_analytics then
                select
                    json_arrayagg(
                        json_object(
                     --'ID' VALUE to_char(S.ID),
                     --'DRUG_ID' VALUE to_char(S.PRODUCT_ID),
                            'DRUG_SEQ_NUM' value p_drug_seq_num,   -- Passed down from parent Drug
                                    'MASTER_ID' value to_char(s.master_id),
                                    'REVISION' value to_char(s.revision),
                                    'SEQ_NUM' value s.id,
                                    'G_K_2_3_R_1-SUBSTANCE_NAME' value coalesce(ms.substance_preferred_name, s.substance_name_override
                                    , s.migration_substance_term, s.g_k_2_3_r_1),   -- HLP-4226
                                    'G_K_2_3_R_1-SUBSTANCE_NAME_LOCAL' value s.g_k_2_3_r_1_local,
                                    'G_K_2_3_R_1_KR_1A' value s.g_k_2_3_r_1_kr_1a,
                                    'G_K_2_3_R_1_KR_1B' value s.g_k_2_3_r_1_kr_1b,
                                    'G_K_2_3_R_2A-SUBSTANCE_CODE_VERSION' value to_char(s.g_k_2_3_r_2a),
                     --'G_K_2_3_R_2B-SUBSTANCE_CODE_VALUE' VALUE COALESCE(MS.HALO_CODE, S.SUBID_TARGET_OVERRIDE, S.MIGRATION_SUBSTANCE_CODE, S.G_K_2_3_R_2B),   -- HLP-4226
                                    'G_K_2_3_R_2B-SUBSTANCE_CODE_VALUE' value coalesce(
                                mpd_lookups.get_subid_from_mpd_substance_id(
                                    p_mpd_substance_id        => m.mpd_substance_id,
                                    p_mpd_st_source_halo_code => null
                                ),
                                s.subid_target_override,
                                s.migration_substance_code,
                                s.g_k_2_3_r_2b
                            ),   -- HLP-4226 + DKMA
                                    'G_K_2_3_R_3-STRENGTH_VALUE' value to_char(s.g_k_2_3_r_3a),
                                    'G_K_2_3_R_4-STRENGTH_UNIT' value s.g_k_2_3_r_3b,  -- G.k.2.3.r.4 - Strength (unit) MISSING - code mismatch
                                    'WHODRUG_ID' value s.whodrug_id,
                                    'MIGRATION_SUBSTANCE_TERM' value s.migration_substance_term,
                                    'MIGRATION_SUBSTANCE_CODE' value s.migration_substance_code,
                                    'MIGRATION_SUBSTANCE_TYPE' value s.migration_substance_type,
                     --'WHODRUG_VERSION' VALUE S.WHODRUG_VERSION
                                    'TARGET_SUBSTANCE_CODE' value ms.halo_code,   -- ANALYTICS FLAVOR
                                    'TARGET_SUBIDs_BY_SOURCE' value get_drug_substance_src(p_halo_code_substance => ms.halo_code)   -- ANALYTICS FLAVOR
                        returning clob)
                    returning clob)
                into v_result
                from
                    gom_e2br3_g_k_2_3_r     s
                    left join map_icsr_substance_term m on s.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                    left join mpd_substance           ms on m.mpd_substance_id = ms.mpd_substance_id
                where
                        s.master_id = p_master_id
                    and s.revision = p_revision
                    and s.product_id = p_drug_id;

            else
            -- Default
                select
                    json_arrayagg(
                        json_object(
                     --'ID' VALUE to_char(S.ID),
                     --'DRUG_ID' VALUE to_char(S.PRODUCT_ID),
                            'DRUG_SEQ_NUM' value p_drug_seq_num,   -- Passed down from parent Drug
                                    'MASTER_ID' value to_char(s.master_id),
                                    'REVISION' value to_char(s.revision),
                                    'G_K_2_3_R_1-SUBSTANCE_NAME' value coalesce(ms.substance_preferred_name, s.substance_name_override
                                    , s.migration_substance_term, s.g_k_2_3_r_1),   -- HLP-4226
                                    'G_K_2_3_R_1-SUBSTANCE_NAME_LOCAL' value s.g_k_2_3_r_1_local,
                                    'G_K_2_3_R_1_KR_1A' value s.g_k_2_3_r_1_kr_1a,
                                    'G_K_2_3_R_1_KR_1B' value s.g_k_2_3_r_1_kr_1b,
                                    'G_K_2_3_R_2A-SUBSTANCE_CODE_VERSION' value to_char(s.g_k_2_3_r_2a),
                     --'G_K_2_3_R_2B-SUBSTANCE_CODE_VALUE' VALUE COALESCE(S.SUBID_TARGET_OVERRIDE, S.MIGRATION_SUBSTANCE_CODE, S.G_K_2_3_R_2B),   -- HLP-4226.  HALO_CODE won't mean anything to externals
                                    'G_K_2_3_R_2B-SUBSTANCE_CODE_VALUE' value coalesce(
                                mpd_lookups.get_subid_from_mpd_substance_id(
                                    p_mpd_substance_id        => m.mpd_substance_id,
                                    p_mpd_st_source_halo_code => null
                                ),
                                s.migration_substance_code,
                                s.g_k_2_3_r_2b
                            ),   -- HLP-4226 + DKMA.  HALO_CODE won't mean anything to externals
                                    'G_K_2_3_R_3-STRENGTH_VALUE' value to_char(s.g_k_2_3_r_3a),
                                    'G_K_2_3_R_4-STRENGTH_UNIT' value s.g_k_2_3_r_3b,  -- G.k.2.3.r.4 - Strength (unit) MISSING - code mismatch
                                    'WHODRUG_ID' value s.whodrug_id,
                                    'MIGRATION_SUBSTANCE_TERM' value s.migration_substance_term,
                                    'MIGRATION_SUBSTANCE_CODE' value s.migration_substance_code,
                                    'MIGRATION_SUBSTANCE_TYPE' value s.migration_substance_type,
                                    'TARGET_SUBSTANCE_CODE' value ms.halo_code,   -- ANALYTICS FLAVOR
                                    'TARGET_SUBIDs_BY_SOURCE' value get_drug_substance_src(p_halo_code_substance => ms.halo_code),   -- ANALYTICS FLAVOR
                     --'WHODRUG_VERSION' VALUE S.WHODRUG_VERSION
                                    'SEQ_NUM' value s.id
                        returning clob)
                    returning clob)
                into v_result
                from
                    gom_e2br3_g_k_2_3_r     s
                    left join map_icsr_substance_term m on s.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                    left join mpd_substance           ms on m.mpd_substance_id = ms.mpd_substance_id
                where
                        s.master_id = p_master_id
                    and s.revision = p_revision
                    and s.product_id = p_drug_id;

        end case;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_G_k_2_3_DRUG_SUBSTANCES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_g_k_2_3_drug_substances;
 
   -- Get G_k_4_r - DOSAGE
    function get_icsr_g_k_4_dosages (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_drug_seq_num in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_G_k_4_DOSAGES', 'BEGIN p_Drug_ID=' || p_drug_id);
      
      -- GOM_E2BR3_G_K_4_R = DOSAGE
        select
            json_arrayagg(
                json_object(
               --'ID' VALUE to_char(D.ID),
               --'DRUG_ID' VALUE to_char(D.PRODUCT_ID),
                    'DRUG_SEQ_NUM' value p_drug_seq_num,   -- Passed down from parent Drug
                            'MASTER_ID' value to_char(d.master_id),
                            'REVISION' value to_char(d.revision),
                            'SEQ_NUM' value d.id,
                            'G_K_4_R_1A-DOSE_VALUE' value to_char(d.g_k_4_r_1a),
                            'G_K_4_R_1B-DOSE_UNIT' value d.g_k_4_r_1b,
                            'G_K_4_R_2-NUM_UNITS_IN_INTERVAL' value to_char(d.g_k_4_r_2),
                            'G_K_4_R_3-DEFINITION_OF_TIME_INTERVAL_UNIT' value d.g_k_4_r_3,
                            'G_K_4_R_4-DRUG_START_ADMIN_DATE' value d.g_k_4_r_4,
                            'G_K_4_R_5-DRUG_LAST_ADMIN_DATE' value d.g_k_4_r_5,
                            'G_K_4_R_6A-ADMIN_DURATION_VALUE' value to_char(d.g_k_4_r_6a),
                            'G_K_4_R_6B-ADMIN_DURATION_UNIT' value d.g_k_4_r_6b,
                            'G_K_4_R_7-BATCH_LOT_NUM' value d.g_k_4_r_7,
                            'G_K_4_R_7-BATCH_LOT_NUM_LOCAL' value d.g_k_4_r_7_local,
                            'G_K_4_R_8-DOSAGE_TEXT' value d.g_k_4_r_8,
                            'G_K_4_R_8-DOSAGE_TEXT_LOCAL' value d.g_k_4_r_8_local,
                            'G_K_4_R_9_1-PHARM_FORM_TEXT' value d.g_k_4_r_9_1,
                            'G_K_4_R_9_1-PHARM_FORM_TEXT_LOCAL' value d.g_k_4_r_9_1_local,
                            'G_K_4_R_9_2A-PHARM_FORM_VERSION' value d.g_k_4_r_9_2a,   -- WAS MISSING
                            'G_K_4_R_9_2B-PHARM_FORM_CODE' value d.g_k_4_r_9_2b,   -- WAS MISSING
                            'G_K_4_R_10_1-ADMIN_ROUTE_TEXT' value d.g_k_4_r_10_1,
                            'G_K_4_R_10_1-ADMIN_ROUTE_TEXT_LOCAL' value d.g_k_4_r_10_1_local,
               --'G_K_4_R_10_1_CODELIST' VALUE to_char(D.G_K_4_R_10_1_CODELIST,  --NOT IN ICH
                            'G_K_4_R_10_2A-ADMIN_ROUTE_VERSION' value d.g_k_4_r_10_2a,  -- G.k.4.r.10.2a   -- WAS MISSING
                            'G_K_4_R_10_2B-ADMIN_ROUTE_CODE' value d.g_k_4_r_10_2b,  -- G.k.4.r.10.2b   -- WAS MISSING
                            'G_K_4_R_11_1-PARENT_ADMIN_ROUTE_TEXT' value d.g_k_4_r_11_1,
               --'G_K_4_R_11_1_CODELIST' VALUE to_char(D.G_K_4_R_11_1_CODELIST),  --NOT IN ICH
                            'G_K_4_R_11_2A-PARENT_ADMIN_ROUTE_VERSION' value d.g_k_4_r_11_2a,   -- G.k.4.r.11.2a   -- WAS MISSING
                            'G_K_4_R_11_2B-PARENT_ADMIN_ROUTE_CODE' value d.g_k_4_r_11_2b,   -- G.k.4.r.11.2b   -- WAS MISSING
               --'FREQUENCY_B_4_K_5_3' VALUE to_char(D.FREQUENCY_B_4_K_5_3),  --NOT IN ICH
                            'EXPIRATION_DATE' value d.expiration_date,
                            'G_K_4_R_9_1_LOCAL' value d.g_k_4_r_9_1_local,
                            'G_K_4_R_10_1_LOCAL' value d.g_k_4_r_10_1_local,
                            'G_K_4_R_7_LOCAL' value d.g_k_4_r_7_local,
                            'G_K_4_R_8_LOCAL' value d.g_k_4_r_8_local,
                            'G_K_4_R_11_1_LOCAL' value d.g_k_4_r_11_1_local,
                            'DAILY_DOSAGE' value d.daily_dosage
                returning clob)
            returning clob)
        into v_result
        from
            gom_e2br3_g_k_4_r d
        where
                d.master_id = p_master_id
            and d.revision = p_revision
            and d.product_id = p_drug_id;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_G_k_4_DOSAGES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_g_k_4_dosages;
 
   -- Get G_k_7_r = DRUG_INDICATION
    function get_icsr_g_k_7_drug_indications (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_drug_seq_num in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_G_k_7_DRUG_INDICATIONS', 'BEGIN p_Drug_ID=' || p_drug_id);
      
      -- GOM_E2BR3_G_K_7_R = DRUG_INDICATION
        select
            json_arrayagg(
                json_object(
               --'ID' VALUE to_char(I.ID),
                    'DRUG_SEQ_NUM' value p_drug_seq_num,   -- Passed down from parent Drug
                            'MASTER_ID' value to_char(i.master_id),
                            'REVISION' value to_char(i.revision),
                            'SEQ_NUM' value i.id,
                            'G_K_7_R_1-DRUG_IND_TEXT' value i.g_k_7_r_1,
                            'G_K_7_R_1-DRUG_IND_TEXT_LOCAL' value i.g_k_7_r_1_local,
                            'G_K_7_R_2A-DRUG_IND_MEDDRA_VERSION' value i.g_k_7_r_2a,
                            'G_K_7_R_2B-DRUG_IND_MEDDRA_CODE' value to_char(i.g_k_7_r_2b),
                            'G_K_7_R_2B_HLGT_CODE' value i.g_k_7_r_2b_hlgt_code,
                            'G_K_7_R_2B_HLT_CODE' value i.g_k_7_r_2b_hlt_code,
                            'G_K_7_R_2B_PT_CODE' value i.g_k_7_r_2b_pt_code,
                            'G_K_7_R_2B_SOC_CODE' value i.g_k_7_r_2b_soc_code,
                            'G_K_7_R_1_LOCAL' value i.g_k_7_r_1_local
                returning clob)
            returning clob)
        into v_result
        from
            gom_e2br3_g_k_7_r i
        where
                i.master_id = p_master_id
            and i.revision = p_revision
            and i.product_id = p_drug_id;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_G_k_7_DRUG_INDICATIONS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_g_k_7_drug_indications;
 
   -- Get G.k.9.i.2.r = Assessmnent of relatedness of Drug to Reaction (Child, repeatable)
    function get_icsr_g_k_9_i_2_drug_reaction_assessments (
        p_master_id        in number,
        p_revision         in number,
        p_drug_id          in number,
        p_drug_seq_num     in number,
        p_reaction_id      in number,
        p_reaction_seq_num in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_G_k_9_i_2_DRUG_REACTION_ASSESSMENTS', 'BEGIN p_Drug_ID='
                                                                  || p_drug_id
                                                                  || ', p_Drug_Seq_Num='
                                                                  || p_drug_seq_num
                                                                  || ', p_Reaction_ID='
                                                                  || p_reaction_id
                                                                  || ', p_Reaction_Seq_Num='
                                                                  || p_reaction_seq_num);
      
      -- GOM_E2BR3_G_K_9_I = DRUG_REACTION_ASSESS
        select
            json_arrayagg(
                json_object(
               --'ID' VALUE to_char(I.ID),
               --'DRUG_ID' VALUE to_char(I.PRODUCT_ID),
                    'SEQ_NUM' value i.id,
                            'DRUG_SEQ_NUM' value p_drug_seq_num,   -- Passed down from parent Drug
               --'REACTION_ID' VALUE to_char(I.EVENT_ID),
                            'REACTION_SEQ_NUM' value p_reaction_seq_num,   -- Passed down from parent Reaction
                            'MASTER_ID' value to_char(i.master_id),
                            'REVISION' value to_char(i.revision),
               -- Assessments (BEWARE: child in same table!)
                            'G_K_9_I_2_R_1-ASSESSMENT_SOURCE' value i.g_k_9_i_2_r_1,
                            'G_K_9_I_2_R_2-ASSESSMENT-METHOD' value i.g_k_9_i_2_r_2,
                            'G_K_9_I_2_R_2-ASSESSMENT-METHOD_LOCAL' value i.g_k_9_i_2_r_2_local,
                            'G_K_9_I_2_R_3-ASSESSMENT-RESULT' value i.g_k_9_i_2_r_3,
                            'G_K_9_I_2_R_2_KR_1' value to_char(i.g_k_9_i_2_r_2_kr_1),   -- HLP-1855: Added missing fields
                            'G_K_9_I_2_R_3_KR_1' value to_char(i.g_k_9_i_2_r_3_kr_1),   -- HLP-1855: Added missing fields
                            'G_K_9_I_2_R_3_KR_2' value to_char(i.g_k_9_i_2_r_3_kr_2),   -- HLP-1855: Added missing fields
                            'G_K_9_I_2_R_2_LOCAL' value i.g_k_9_i_2_r_2_local,
                            'DEV_EVENT_DESC' value i.dev_event_desc,
                            'DEV_EVENT_DESC_LOCAL' value i.dev_event_desc_local
               -- The below ARE child level fields, but not desired in this API
               --'AE_DECHALLENGE' VALUE I.AE_DECHALLENGE,
               --'AE_RECHALLENGE' VALUE I.AE_RECHALLENGE,
               --'AER_DECHALLENGE' VALUE I.AER_DECHALLENGE,
               --'AER_RECHALLENGE' VALUE I.AER_RECHALLENGE,
                returning clob)
            returning clob)
        into v_result
        from
            gom_e2br3_g_k_9_i i
        where
                i.master_id = p_master_id
            and i.revision = p_revision
            and i.product_id = p_drug_id
            and i.event_id = p_reaction_id;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_G_k_9_i_2_DRUG_REACTION_ASSESSMENTS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_g_k_9_i_2_drug_reaction_assessments;
 
   -- Get G.k.9.i = DRUG_REACTION (Parent)
    function get_icsr_g_k_9_i_drug_reactions (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_drug_seq_num in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_G_k_9_i_DRUG_REACTIONS', 'BEGIN p_Drug_ID=' || p_drug_id);
      
      -- GOM_E2BR3_G_K_9_I = DRUG_REACTION + DRUG_REACTION_ASSESS
        select
            json_arrayagg(
                json_object(
               --'ID' VALUE to_char(I.ID),
               --'DRUG_ID' VALUE to_char(I.PRODUCT_ID),
                    'DRUG_SEQ_NUM' value p_drug_seq_num,   -- Passed down from parent Drug
               --'REACTION_ID' VALUE to_char(I.EVENT_ID),
                            'REACTION_SEQ_NUM' value to_char(i.event_id),  -- Only the PK can be trusted as a unique sequence
                            'MASTER_ID' value to_char(i.master_id),
                            'REVISION' value to_char(i.revision),
                            'SEQ_NUM' value rownum,  -- Can't use PK because the model is broken
               -- Drug Reaction (parent, this one)
                            'G_K_9_I_1-REACTION_ASSESSED' value i.g_k_9_i_1,
                            'G_K_9_I_2_DRUG_REACTION_ASSESSMENTS' value nvl(
                        get_icsr_g_k_9_i_2_drug_reaction_assessments(
                            p_master_id        => p_master_id,
                            p_revision         => p_revision,
                            p_drug_id          => p_drug_id,
                            p_drug_seq_num     => p_drug_seq_num,
                            p_reaction_id      => i.event_id,
                            p_reaction_seq_num => i.event_id
                        ),
                        '[ ]'
                    )
                format json,
                            'G_K_9_I_3_1A-FIRST_DOSE_ONSET_TIME_VALUE' value to_char(i.g_k_9_i_3_1a),
                            'G_K_9_I_3_1B-FIRST_DOSE_ONSET_TIME_UNIT' value i.g_k_9_i_3_1b,
                            'G_K_9_I_3_2A-LAST_DOSE_ONSET_TIME_VALUE' value to_char(i.g_k_9_i_3_2a),
                            'G_K_9_I_3_2B-LAST_DOSE_ONSET_TIME_UNIT' value i.g_k_9_i_3_2b,
                            'G_K_9_I_4-REACTION_RECUR_READMIN_FLAG' value i.g_k_9_i_4
                  -- Assessments (BEWARE: child in same table!)
                  --'G_K_9_I_2_R_1-ASSESSMENT_SOURCE' VALUE I.G_K_9_I_2_R_1,
                  --'G_K_9_I_2_R_2-ASSESSMENT-METHOD' VALUE I.G_K_9_I_2_R_2,
                  --'G_K_9_I_2_R_3-ASSESSMENT-RESULT' VALUE I.G_K_9_I_2_R_3,
                  --'G_K_9_I_2_R_2_KR_1' VALUE to_char(I.G_K_9_I_2_R_2_KR_1),   -- HLP-1855: Added missing fields
                  --'G_K_9_I_2_R_3_KR_1' VALUE to_char(I.G_K_9_I_2_R_3_KR_1),   -- HLP-1855: Added missing fields
                  --'G_K_9_I_2_R_3_KR_2' VALUE to_char(I.G_K_9_I_2_R_3_KR_2),   -- HLP-1855: Added missing fields
                  --XMLElement("AE_DECHALLENGE", I.AE_DECHALLENGE),
                  --XMLElement("AE_RECHALLENGE", I.AE_RECHALLENGE),
                  --XMLElement("AER_DECHALLENGE", I.AER_DECHALLENGE),
                  --XMLElement("AER_RECHALLENGE", I.AER_RECHALLENGE)
                returning clob)
            returning clob)
        into v_result
        from
            (
         -- Get distinct values at the Drug-Event matrix level - ignore child Assessments
         -- HLP-4197: Nasty hack to make data disappear
                select
                    idd.seq_num,
                    idd.master_id,
                    idd.revision,
                    idd.product_id,
                    idd.event_id,
                    idd.g_k_9_i_1,
                    idd.g_k_9_i_3_1a,
                    idd.g_k_9_i_3_1b,
                    idd.g_k_9_i_3_2a,
                    idd.g_k_9_i_3_2b,
                    idd.g_k_9_i_4
                from
                    (
                        select
                            i2.seq_num,
                            i2.master_id,
                            i2.revision,
                            i2.product_id,
                            i2.event_id,
                            i2.g_k_9_i_1,
                            i2.g_k_9_i_3_1a,
                            i2.g_k_9_i_3_1b,
                            i2.g_k_9_i_3_2a,
                            i2.g_k_9_i_3_2b,
                            i2.g_k_9_i_4,
               -- HLP-4197: Choose the oldest record which looks good, per case, Drug+Event
                            row_number()
                            over(partition by i2.master_id,
                                              i2.revision,
                                              i2.product_id,
                                              i2.event_id
                                 order by
                                     nvl2(g_k_9_i_1, 1, 0) + nvl2(g_k_9_i_3_1a, 1, 0) + nvl2(g_k_9_i_3_1b, 1, 0) + nvl2(g_k_9_i_3_2a,
                                     1, 0) + nvl2(g_k_9_i_3_2b, 1, 0) + nvl2(g_k_9_i_4, 1, 0) desc,
                                     id asc
                            ) rn
                        from
                            gom_e2br3_g_k_9_i i2
                        where
                                i2.master_id = p_master_id
                            and i2.revision = p_revision
                            and i2.product_id = p_drug_id
                    ) idd
                where
                    idd.rn = 1
                order by
                    idd.seq_num,
                    idd.event_id
            ) i;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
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
    function get_icsr_g_k_10_drug_additionals (
        p_master_id    in number,
        p_revision     in number,
        p_drug_id      in number,
        p_drug_seq_num in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_G_k_10_DRUG_ADDITIONALS', 'BEGIN p_Drug_ID=' || p_drug_id);
      
      -- GOM_E2BR3_G_K_10_R = DRUG_ADDITIONAL
        select
            json_arrayagg(
                json_object(
               --'ID' VALUE to_char(I.ID),
               --'DRUG_ID' VALUE to_char(I.PRODUCT_ID),
                    'DRUG_SEQ_NUM' value p_drug_seq_num,   -- Passed down from parent Drug
                            'MASTER_ID' value to_char(i.master_id),
                            'REVISION' value to_char(i.revision),
                            'SEQ_NUM' value i.id,
                            'G_K_10-DRUG_ADDITIONAL_CODE' value to_char(i.g_k_10_r)
                returning clob)
            returning clob)
        into v_result
        from
            gom_e2br3_g_k_10_r i
        where
                i.master_id = p_master_id
            and i.revision = p_revision
            and i.product_id = p_drug_id;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_G_k_10_DRUG_ADDITIONALS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_g_k_10_drug_additionals;
 
   -- Get G = DRUG Sources MPIDs
    function get_drug_src_mp_phpids (
        p_mpd_pi_id        in number,
        p_halo_code_source in varchar2
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_DRUG_SRC_MP_PHPIDS', 'BEGIN p_MPD_PI_ID='
                                            || p_mpd_pi_id
                                            || ', p_Halo_Code_Source='
                                            || p_halo_code_source);
      
      -- GOM_E2BR3_G_K = DRUG
        select
            json_arrayagg(
                json_object(
                    'PHPID' value src.public_phpid
                returning clob)
            returning clob)
        into v_result
        from
            (
                select distinct
                    phpid.public_phpid
                from
                         mpd_pi_link_mp x
                    join mpd_mp             mp on x.mpd_mp_id = mp.mpd_mp_id
                    join gom_process_master gpm_mp on mp.master_id = gpm_mp.master_id
                                                      and mp.revision = gpm_mp.revision
                                                      and gpm_mp.current_revision = 1
                                                      and nvl(gpm_mp.master_deactivated, 0) = 0
                    join mpd_mp_pp          pp on mp.mpd_mp_id = pp.mpd_mp_id
                    join mpd_mp_pp_phpid    phpid on pp.mpd_mp_pp_id = phpid.mpd_mp_pp_id
                    left join mpd_st_source      s on phpid.mpd_st_source_id = s.mpd_st_source_id   -- HALO_CODE of Source could be NULL - we still want the PhPIDs
                where
                        x.mpd_pi_id = p_mpd_pi_id
                    and nvl(s.halo_code, 'NULL') = nvl(
                        upper(p_halo_code_source),
                        'NULL'
                    )   -- HALO_CODE of Source could be NULL - we still want the PhPIDs
                    and x.nullified_date is null
            ) src;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_DRUG_SRC_MP_PHPIDS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_drug_src_mp_phpids;
 
   -- Get G = DRUG Sources MPIDs
    function get_drug_src_mpids (
        p_mpd_pi_id        in number,
        p_halo_code_source in varchar2
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_DRUG_SRC_MPIDS', 'BEGIN p_MPD_PI_ID='
                                        || p_mpd_pi_id
                                        || ', p_Halo_Code_Source='
                                        || p_halo_code_source);
      
      -- GOM_E2BR3_G_K = DRUG
        select
            json_arrayagg(
                json_object(
                    'MPID' value src.public_mpid
                returning clob)
            returning clob)
        into v_result
        from
            (
                select distinct
                    mpid.public_mpid
                from
                         mpd_pi_link_mp x
                    join mpd_mp             mp on x.mpd_mp_id = mp.mpd_mp_id
                    join gom_process_master gpm_mp on mp.master_id = gpm_mp.master_id
                                                      and mp.revision = gpm_mp.revision
                                                      and gpm_mp.current_revision = 1
                                                      and nvl(gpm_mp.master_deactivated, 0) = 0
                    join mpd_mp_mpid        mpid on mp.mpd_mp_id = mpid.mpd_mp_id
                    left join mpd_st_source      s on mpid.mpd_st_source_id = s.mpd_st_source_id   -- HALO_CODE of Source could be NULL - we still want the MPIDs
                where
                        x.mpd_pi_id = p_mpd_pi_id
                    and nvl(s.halo_code, 'NULL') = nvl(
                        upper(p_halo_code_source),
                        'NULL'
                    )   -- HALO_CODE of Source could be NULL - we still want the MPIDs
                    and x.nullified_date is null
            ) src;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_DRUG_SRC_MPIDS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_drug_src_mpids;
 
   -- Get G = DRUG Sources
    function get_drug_src (
        p_mpd_pi_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_DRUG_SRC', 'BEGIN p_MPD_PI_ID=' || p_mpd_pi_id);
      
      -- GOM_E2BR3_G_K = DRUG
        select
            json_arrayagg(
                json_object(
                    'HALO_CODE_SOURCE' value src.halo_code_source,
                            'TARGET_MPIDs' value get_drug_src_mpids(
                        p_mpd_pi_id        => p_mpd_pi_id,
                        p_halo_code_source => src.halo_code_source
                    )
                format json,
                            'TARGET_PHPIDs' value get_drug_src_mp_phpids(
                        p_mpd_pi_id        => p_mpd_pi_id,
                        p_halo_code_source => src.halo_code_source
                    )
                format json returning clob)
            returning clob)
        into v_result
        from
            (
                select distinct
                    s.halo_code as halo_code_source
                from
                         mpd_pi_link_mp x
                    join mpd_mp             mp on x.mpd_mp_id = mp.mpd_mp_id
                    join gom_process_master gpm_mp on mp.master_id = gpm_mp.master_id
                                                      and mp.revision = gpm_mp.revision
                                                      and gpm_mp.current_revision = 1
                                                      and nvl(gpm_mp.master_deactivated, 0) = 0
                    join mpd_mp_mpid        mpid on mp.mpd_mp_id = mpid.mpd_mp_id
                    left join mpd_st_source      s on mpid.mpd_st_source_id = s.mpd_st_source_id   -- HALO_CODE of Source could be NULL - we still want the MPIDs
                where
                        x.mpd_pi_id = p_mpd_pi_id
                    and x.nullified_date is null
            ) src;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_DRUG_SRC',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_drug_src;

    function get_icsr_dev_distrib_country (
        p_master_id in number,
        p_revision  in number,
        p_dev_id    in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_DEV_DISTRIB_COUNTRY', 'BEGIN p_Master_ID='
                                                  || p_master_id
                                                  || ', p_Revision='
                                                  || p_revision);
        select
            json_arrayagg(
                json_object(
--               'MASTER_ID' VALUE to_char(I.MASTER_ID),
--               'REVISION' VALUE to_char(I.REVISION),
                    'COUNTRY_VALUE' value i.country_value,
                    'COUNTRY_REGION_TYPE_ID' value i.country_region_type_id
                returning clob)
            returning clob)
        into v_result
        from
            gom_dev_distrib_country i,
            gom_e2br3_g_k_device    d
        where
                d.master_id = p_master_id
            and d.revision = p_revision
            and d.gom_e2br3_g_k_device_id = i.gom_e2br3_g_k_device_id;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_DEV_DISTRIB_COUNTRY',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_dev_distrib_country;

    function get_icsr_dev_nb_num (
        p_master_id in number,
        p_revision  in number,
        p_dev_id    in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_DEV_NB_NUM', 'BEGIN p_Master_ID='
                                         || p_master_id
                                         || ', p_Revision='
                                         || p_revision);
        select
            json_arrayagg(
                json_object(
--               'MASTER_ID' VALUE to_char(I.MASTER_ID),
--               'REVISION' VALUE to_char(I.REVISION),
                    'DEV_NB_TYPE_ID' value i.dev_nb_type_id,
                    'NB_NUM_VALUE' value i.nb_num_value
                returning clob)
            returning clob)
        into v_result
        from
            gom_dev_nb_num       i,
            gom_e2br3_g_k_device d
        where
                d.master_id = p_master_id
            and d.revision = p_revision
            and d.gom_e2br3_g_k_device_id = i.gom_e2br3_g_k_device_id;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_DEV_NB_NUM',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_dev_nb_num;

    function get_icsr_device_mfr_code (
        p_master_id   in number,
        p_revision    in number,
        p_mfr_code_id in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_DEVICE_MFR_CODE', 'BEGIN p_Master_ID='
                                              || p_master_id
                                              || ', p_Revision='
                                              || p_revision);
        select
            json_arrayagg(
                json_object(
--               'MASTER_ID' VALUE to_char(I.MASTER_ID),
--               'REVISION' VALUE to_char(I.REVISION),
                    'CODE_CHOICE_TYPE_ID' value i.code_choice_type_id,
                    'CODE_CHOICE_VALUE' value i.code_choice_value,
                    'SEQ_SIGNIFICANCE' value i.seq_significance
                returning clob)
            returning clob)
        into v_result
        from
            gom_dev_mfr_inv_code_choice i,
            gom_dev_mfr_inv             d
        where
                d.master_id = p_master_id
            and d.revision = p_revision
            and d.gom_dev_mfr_inv_id = i.gom_dev_mfr_inv_id;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_DEVICE_MFR_CODE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_device_mfr_code;

    function get_icsr_dev_mfr_inv (
        p_master_id in number,
        p_revision  in number,
        p_dev_id    in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_DEV_MFR_INV', 'BEGIN p_Master_ID='
                                          || p_master_id
                                          || ', p_Revision='
                                          || p_revision);
        select
            json_arrayagg(
                json_object(
                    'MASTER_ID' value to_char(i.master_id),
                            'REVISION' value to_char(i.revision),
                            'CORRECTIVE_ACTION' value i.corrective_action,
                            'CORRECTIVE_ACTION_NARRATIVE' value i.corrective_action_narrative,
                            'CORRECTIVE_ACTION_SCHEDULE_NARRATIVE' value i.corrective_action_schedule_narrative,
                            'CREATED_DATE' value i.created_date,
                            'DEV_EVAL_BY_MFR' value i.dev_eval_by_mfr,
                            'FINAL_COMMENTS_NARRATIVE' value i.final_comments_narrative,
                            'FURTHER_INVESTIGATION_NARRATIVE' value i.further_investigation_narrative,
                            'IMDRF_MISSING_CODE_CAUSE_INV_NARRATIVE' value i.imdrf_missing_code_cause_inv_narrative,
                            'IMDRF_MISSING_COMP_CODES_NARRATIVE' value i.imdrf_missing_comp_codes_narrative,
                            'INITIAL_CORREC_ACTION_NARRATIVE' value i.initial_correc_action_narrative,
                            'INTERNAL_OUTCOME' value i.internal_outcome,
                            'INTERNAL_OUTCOME_NOTES' value i.internal_outcome_notes,
                            'INTERVENTION_REQUIRED_FLAG' value i.intervention_required_flag,
                            'INVESTIGATION_COMPLETED_FLAG' value i.investigation_completed_flag,
                            'OTHER_REASON_NON_EVAL' value i.other_reason_non_eval,
                            'PRELIM_ANALYSIS' value i.prelim_analysis,
                            'PROC_CAUSALITY_COMPANY' value i.proc_causality_company,
                            'PROC_CAUSALITY_REPORTED' value i.proc_causality_reported,
                            'PTC_FLAG' value i.ptc_flag,
                            'PTC_ID_DEVICE' value i.ptc_id_device,
                            'RATIONALE_NO_REVIEW' value i.rationale_no_review,
                            'REASON_NON_EVAL' value i.reason_non_eval,
                            'REPORTABLE_MALFUNCTION_FLAG' value i.reportable_malfunction_flag,
                            'RISK_ADEQUATE_FLAG' value i.risk_adequate_flag,
                            'RISK_RESULTS' value i.risk_results,
                            'RISK_REVIEWED_FLAG' value i.risk_reviewed_flag,
                            'ROOT_CAUSE_CONFIRMED' value i.root_cause_confirmed,
                            'ROOT_CAUSES' value i.root_causes,
                            'WHY_NOT_REPORTABLE' value i.why_not_reportable,
                            'MFR_CODE_CHOICE' value nvl(
                        get_icsr_device_mfr_code(
                            p_master_id   => p_master_id,
                            p_revision    => p_revision,
                            p_mfr_code_id => i.gom_dev_mfr_inv_id
                        ),
                        '[ ]'
                    )
                format json returning clob)
            returning clob)
        into v_result
        from
            gom_dev_mfr_inv i
        where
                i.master_id = p_master_id
            and i.revision = p_revision
            and i.gom_e2br3_g_k_device_id = p_dev_id;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_DEV_MFR_INV',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_dev_mfr_inv;

    function get_icsr_g_k_device (
        p_master_id in number,
        p_revision  in number,
        p_drug_id   in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_G_k_DEVICE', 'BEGIN p_Master_ID=' || p_master_id);
      
      -- GOM_E2BR3_G_K_4_R = DOSAGE
        select
            json_arrayagg(
                json_object(
                    'MASTER_ID' value to_char(d.master_id),
                            'REVISION' value to_char(d.revision),
                            'BR_EXPLANT_SURGEON' value d.br_explant_surgeon,
                            'BR_IMPLANT_SURGEON' value d.br_implant_surgeon,
                            'CATALOG_REF_NUM' value d.catalog_ref_num,
                            'CATALOG_REF_NUM_OVERRIDE' value d.catalog_ref_num_override,
                            'CE_MARK' value d.ce_mark,
                            'CERTIFYING_AUTH' value d.certifying_auth,
                            'CERTIFYING_AUTH_NUM' value d.certifying_auth_num,
                            'COVID_RELATED_FLAG' value d.covid_related_flag,
                            'CREATED_DATE' value d.created_date,
                            'DEFECTIVE_QTY' value d.defective_qty,
                            'DEV_ACCESSORIES' value d.dev_accessories,
                            'DEV_AGE' value d.dev_age,
                            'DEV_AGE_UNIT' value d.dev_age_unit,
                            'DEV_ASSOCIATED' value d.dev_associated,
                            'DEV_AVAIL_FOR_EVAL' value d.dev_avail_for_eval,
                            'DEV_CLASS' value d.dev_class,
                            'DEV_CLASS_IVDD' value d.dev_class_ivdd,
                            'DEV_CLASS_IVDR' value d.dev_class_ivdr,
                            'DEV_CLASS_IVDR_ID' value d.dev_class_ivdr_id,
                            'DEV_CLASS_MDD' value d.dev_class_mdd,
                            'DEV_CLASS_MDR' value d.dev_class_mdr,
                            'DEV_CLASS_MDR_ID' value d.dev_class_mdr_id,
                            'DEV_COMPONENT_NAME' value d.dev_component_name,
                            'DEV_DESCRIPTION' value d.dev_description,
                            'DEV_DESCRIPTION_OVERRIDE' value d.dev_description_override,
                            'DEV_EXPIRY_DATE' value d.dev_expiry_date,
                            'DEV_FIRMWARE_VER' value d.dev_firmware_ver,
                            'DEV_IMPLANT_REASON' value d.dev_implant_reason,
                            'GOM_E2BR3_G_K_ID' value d.gom_e2br3_g_k_id,
                            'DEV_MARKET_DATE_MONTH' value d.dev_market_date_month,
                            'DEV_MARKET_DATE_TYPE' value d.dev_market_date_type,
                            'DEV_MARKET_DATE_YEAR' value d.dev_market_date_year,
                            'DEV_MFR_DATE' value d.dev_mfr_date,
                            'DEV_MFR_DATE_LOCAL' value d.dev_mfr_date_local,
                            'DEV_RETURNED_TO_MFR' value d.dev_returned_to_mfr,
                            'DEV_SERV_BY3_PARTY' value d.dev_serv_by3_party,
                            'DEV_SOFTWARE_VER' value d.dev_software_ver,
                            'DEV_SOFTWARE_VER_LOCAL' value d.dev_software_ver_local,
                            'DEV_TYPE' value d.dev_type,
                            'DEVICE_LAST_MAINTAINED_DATE' value d.device_last_maintained_date,
                            'DEVID_TARGET_OVERRIDE' value d.devid_target_override,
                            'EXPLANT_FACILITY_NAME' value d.explant_facility_name,
                            'EXPLANT_INDICATION' value d.explant_indication,
                            'EXPLANTED_DATE_FROM' value d.explanted_date_from,
                            'EXPLANTED_DATE_TO' value d.explanted_date_to,
                            'IMPLANT_DURATION_DAYS' value d.implant_duration_days,
                            'IMPLANT_DURATION_MONTHS' value d.implant_duration_months,
                            'IMPLANT_DURATION_YEARS' value d.implant_duration_years,
                            'IMPLANT_FACILITY_NAME' value d.implant_facility_name,
                            'IMPLANT_FILLER' value d.implant_filler,
                            'IMPLANT_LEFTRIGHT' value d.implant_leftright,
                            'IMPLANT_PROFILE' value d.implant_profile,
                            'IMPLANT_VOLUME' value d.implant_volume,
                            'IMPLANTED_DATE_FROM' value d.implanted_date_from,
                            'IMPLANTED_DATE_TO' value d.implanted_date_to,
                            'IVD_DEVICE_DESC' value d.ivd_device_desc,
                            'LOT_BATCH_NUM' value d.lot_batch_num,
                            'LOT_BATCH_NUM_LOCAL' value d.lot_batch_num_local,
                            'MODEL_NUM' value d.model_num,
                            'MODEL_NUM_OVERRIDE' value d.model_num_override,
                            'MUSCLE_PLACEMENT' value d.muscle_placement,
                            'NOMENCLATURE_CODE' value d.nomenclature_code,
                            'NOMENCLATURE_CODE_TEXT' value d.nomenclature_code_text,
                            'NOMENCLATURE_SYSTEM' value d.nomenclature_system,
                            'NOMENCLATURE_SYSTEM_OTHER' value d.nomenclature_system_other,
                            'NUM_OF_DEVICES_INVOLVED' value d.num_of_devices_involved,
                            'PRODUCT_NAME_OVERRIDE' value d.product_name_override,
                            'MAP_REPORTED_DEVICE_ID' value d.map_reported_device_id,
                            'SERIAL_NUM' value d.serial_num,
                            'TRADEMARK_NAME' value d.trademark_name,
                            'TRADEMARK_NAME_OVERRIDE' value d.trademark_name_override,
                            'UDI_DI' value d.udi_di,
                            'UDI_DI_BASIC' value d.udi_di_basic,
                            'UDI_DI_BASIC_LOCAL' value d.udi_di_basic_local,
                            'UDI_DI_UNIT_USE' value d.udi_di_unit_use,
                            'UDI_OVERRIDE' value d.udi_override,
                            'UDI_PI' value d.udi_pi,
                            'DEV_CURRENT_DEV_LOC' value d.dev_current_dev_loc,
                            'DEV_CURRENT_DEV_LOC_LOCAL' value d.dev_current_dev_loc_local,
                            'DEV_CURRENT_DEV_LOC_OTHER' value d.dev_current_dev_loc_other,
                            'DEV_CURRENT_DEV_LOC_OTHER_LOCAL' value d.dev_current_dev_loc_other_local,
                            'DEV_OPERATOR_AT_EVENT' value d.dev_operator_at_event,
                            'DEV_OPERATOR_AT_EVENT_LOCAL' value d.dev_operator_at_event_local,
                            'DEV_OPERATOR_AT_EVENT_OTHER' value d.dev_operator_at_event_other,
                            'DEV_OPERATOR_AT_EVENT_OTHER_LOCAL' value d.dev_operator_at_event_other_local,
                            'DEV_PATIENT_REMEDIAL_ACTION' value d.dev_patient_remedial_action,
                            'DEV_USAGE' value d.dev_usage,
                            'DEV_USAGE_LOCAL' value d.dev_usage_local,
                            'DEV_USAGE_OTHER' value d.dev_usage_other,
                            'DEV_USAGE_OTHER_LOCAL' value d.dev_usage_other_local,
                            'PRODUCT_NAME' value d.product_name,
                            'FDA_EXEMPTION_NUM' value d.fda_exemption_num,
                            'INCISION_SITE' value d.incision_site,
                            'MEDICAL_DEVICE_INFO' value d.medical_device_info,
                            'REMEDIAL_ACTION_FLAG' value d.remedial_action_flag,
                            'REMEDIAL_ACTION_INITIATED_ID' value d.remedial_action_initiated_id,
                            'REMEDIAL_ACTION_INITIATED_OTHER' value d.remedial_action_initiated_other,
                            'REPORT_TYPE_MEDWATCH' value d.report_type_medwatch,
                            'NOMENCLATURE_CT' value d.nomenclature_ct,
                            'DISTRIB_COUNTRY' value nvl(
                        get_icsr_dev_distrib_country(
                            p_master_id => p_master_id,
                            p_revision  => p_revision,
                            p_dev_id    => d.gom_e2br3_g_k_device_id
                        ),
                        '[ ]'
                    )
                format json,
                            'MFR_INV' value nvl(
                        get_icsr_dev_mfr_inv(
                            p_master_id => p_master_id,
                            p_revision  => p_revision,
                            p_dev_id    => d.gom_e2br3_g_k_device_id
                        ),
                        '[ ]'
                    )
                format json,
                            'DEV_NB_NUM' value nvl(
                        get_icsr_dev_nb_num(
                            p_master_id => p_master_id,
                            p_revision  => p_revision,
                            p_dev_id    => d.gom_e2br3_g_k_device_id
                        ),
                        '[ ]'
                    )
                format json returning clob)
            returning clob)
        into v_result
        from
            gom_e2br3_g_k_device d
        where
                d.master_id = p_master_id
            and d.revision = p_revision
            and d.gom_e2br3_g_k_id = p_drug_id;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_G_k_DEVICE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_g_k_device;
    
   -- Get G = DRUG
    function get_icsr_g_drugs (
        p_master_id in number,
        p_revision  in number,
        p_flavor    in number
    ) return clob is
   --FUNCTION GET_ICSR_G_DRUGS (p_Master_ID IN NUMBER, p_Revision IN NUMBER, p_Flavor IN NUMBER, p_Halo_Code_Source IN VARCHAR2) RETURN CLOB IS

        v_result clob;
    begin
        log_debug('GET_ICSR_G_DRUGS', 'BEGIN p_Master_ID='
                                      || p_master_id
                                      || ', p_Revision='
                                      || p_revision
                                      || ', p_Flavor='
                                      || p_flavor);
      
      -- GOM_E2BR3_G_K = DRUG
        case p_flavor
            when k_flavor_analytics then
 
            -- Analytics flavor
                with src as (
               -- Get ICSR Drugs with Map
                    select
                        d.id as adr_drug_id,
                        m.mpd_pi_id,
                        d.*
                    from
                        gom_e2br3_g_k     d
                        left join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
                    where
                            d.master_id = p_master_id
                        and d.revision = p_revision
                ), mp_info as (
               -- HLP-4383: New EU extension field for DKMA - Get MP Parts 
                    select
                        src.adr_drug_id,
                        min(mp.invented_name_part)   invented_name_part,
                        min(mp.scientific_name_part) scientific_name_part,
                        min(mp.trademark_name_part)  trademark_name_part,
                        min(mp.strength_part)        strength_part,
                        min(mp.pharm_form_part)      pharm_form_part
                    from
                             src
                        join mpd_pi_link_mp     x on src.mpd_pi_id = x.mpd_pi_id
                        join mpd_mp             mp on x.mpd_mp_id = mp.mpd_mp_id
                        join gom_process_master gpm_mp on mp.master_id = gpm_mp.master_id
                                                          and mp.revision = gpm_mp.revision
                                                          and gpm_mp.current_revision = 1
                                                          and nvl(gpm_mp.master_deactivated, 0) = 0
                    where
                        x.nullified_date is null
                    group by
                        src.adr_drug_id
                    having
                        count(1) = 1
                ), whodd as (
               -- WHODD Single MPIDs
                    select
                        src.adr_drug_id,
                        max(mpid.public_mpid) as whodrug_mpid
                    from
                             src
                        join mpd_pi_link_mp     x on src.mpd_pi_id = x.mpd_pi_id
                        join mpd_mp             mp on x.mpd_mp_id = mp.mpd_mp_id
                        join mpd_mp_mpid        mpid on mp.mpd_mp_id = mpid.mpd_mp_id
                        join mpd_st_source      s on mpid.mpd_st_source_id = s.mpd_st_source_id
                        join gom_process_master gpm_mp on mp.master_id = gpm_mp.master_id
                                                          and mp.revision = gpm_mp.revision
                                                          and gpm_mp.current_revision = 1
                                                          and nvl(gpm_mp.master_deactivated, 0) = 0
                    where
                            s.halo_code = (
                                select
                                    s2.halo_code
                                from
                                    mpd_st_source s2
                                where
                                        s2.sender_local_code = 'WHODD'
                                    and s2.replaced_date is null
                                    and s2.nullified_date is null
                            )
                        and nvl(gpm_mp.master_deactivated, 0) = 0
                        and gpm_mp.current_revision = 1
                        and x.nullified_date is null
                    group by
                        src.adr_drug_id
                    having
                        count(distinct mpid.public_mpid) = 1
                )
                select
                    json_arrayagg(
                        json_object(
                     --'ID' VALUE to_char(SRC.ID),
                            'MASTER_ID' value to_char(src.master_id),
                                    'REVISION' value to_char(src.revision),
                                    'SEQ_NUM' value src.id,
                                    'G_K_1-CHARACTERISATION' value to_char(src.g_k_1),
                                    'G_K_2_1_1A-MPID_VERSION' value src.g_k_2_1_1a,
                     --'G_K_2_1_1B-MPID_CODE' VALUE MPD_EXPORT_JSON.GET_UNIQUE_MPID_FOR_PI (M.MPD_PI_ID),   -- ANALYTICS FLAVOR
                                    'G_K_2_1_1B-MPID_CODE' value coalesce(pi.halo_code, src.mpid_target_override, src.migration_drug_code
                                    , src.g_k_2_1_1b),   -- ANALYTICS FLAVOR   -- HLP-4226: Really really populate the MPID
                                    'G_K_2_1_2A-PHPID_VERSION' value src.g_k_2_1_2a,
                     --'G_K_2_1_2B-PHPID_CODE' VALUE MPD_EXPORT_JSON.GET_UNIQUE_PHPID_FOR_PI (M.MPD_PI_ID),   -- ANALYTICS FLAVOR
                                    'G_K_2_1_2B-PHPID_CODE' value coalesce(src.phpid_target_override, src.g_k_2_1_2b),   -- ANALYTICS FLAVOR   -- HLP-4226: Really really populate the PhPID
                                    'G_K_2_1_KR_1A' value src.g_k_2_1_kr_1a,   -- HLP-1855: Added missing fields
                                    'G_K_2_1_KR_1B' value src.g_k_2_1_kr_1b,   -- HLP-1855: Added missing fields
                                    'G_K_2_2-DRUG_NAME_VERBATIM' value src.g_k_2_2,
                                    'G_K_2_2-DRUG_NAME' value coalesce(pi.product_name_variation_display, pi.product_name_variation, src.drug_name_override
                                    , src.migration_drug_term, src.g_k_2_2),   -- ANALYTICS FLAVOR  HLP-4226: Really really populate G.k.2.2 (Drug name) with augmented info
                                    'G_K_2_2-DRUG_NAME_LOCAL' value src.g_k_2_2_local,
                                    'G_K_2_2_EU_1-INVENTED_NAME' value nvl(g_k_2_2_eu_1_invented_name, mp_info.invented_name_part),   -- HLP-4383: New EU extension field for DKMA
                                    'G_K_2_2_EU_2-SCIENTIFIC_NAME' value nvl(g_k_2_2_eu_2_scientific_name, mp_info.scientific_name_part
                                    ),   -- HLP-4383: New EU extension field for DKMA
                                    'G_K_2_2_EU_3-TRADEMARK_NAME' value nvl(g_k_2_2_eu_3_trademark_name, mp_info.trademark_name_part)
                                    ,   -- HLP-4383: New EU extension field for DKMA
                                    'G_K_2_2_EU_4-STRENGTH_NAME' value nvl(g_k_2_2_eu_4_strength_name, mp_info.strength_part),   -- HLP-4383: New EU extension field for DKMA
                                    'G_K_2_2_EU_5-FORM_NAME' value nvl(g_k_2_2_eu_5_form_name, mp_info.pharm_form_part),   -- HLP-4383: New EU extension field for DKMA
                                    'G_K_2_3-SUBSTANCES' value nvl(
                                get_icsr_g_k_2_3_drug_substances(
                                    p_master_id    => p_master_id,
                                    p_revision     => p_revision,
                                    p_drug_id      => src.id,
                                    p_drug_seq_num => src.id,
                                    p_flavor       => p_flavor
                                ),
                                '[ ]'
                            )
                        format json,  -- Active Substances,
                                    'G_K_2_4-DRUG_OBTAINED_COUNTRY_CODE' value src.g_k_2_4,
                                    'G_K_2_5-BLINDED_FLAG' value coalesce(
                                decode(
                                    nvl(src.blinded_derived_flag, 0),
                                    1,
                                    'TRUE',
                                    'FALSE'
                                ),
                                src.g_k_2_5
                            ),
                                    'G_K_3_1-AUTH_NUM' value src.g_k_3_1,
                                    'G_K_3_2-AUTH_COUNTRY' value src.g_k_3_2,
                                    'G_K_3_3-MAH' value src.g_k_3_3,
                                    'G_K_3_3-MAH_LOCAL' value src.g_k_3_3_local,
                                    'G_K_4' value nvl(
                                get_icsr_g_k_4_dosages(
                                    p_master_id    => p_master_id,
                                    p_revision     => p_revision,
                                    p_drug_id      => src.id,
                                    p_drug_seq_num => src.id
                                ),
                                '[ ]'
                            )
                        format json,  -- Dosages
                                    'G_K_5A-CUM_DOSE_TO_FIRST_REACTION_VALUE' value to_char(src.g_k_5a),
                                    'G_K_5B-CUM_DOSE_TO_FIRST_REACTION_UNIT' value src.g_k_5b,
                                    'G_K_6A-GEST_PERIOD_VALUE' value to_char(src.g_k_6a),
                                    'G_K_6B-GEST_PERIOD_UNIT' value src.g_k_6b,
                                    'G_K_7' value nvl(
                                get_icsr_g_k_7_drug_indications(
                                    p_master_id    => p_master_id,
                                    p_revision     => p_revision,
                                    p_drug_id      => src.id,
                                    p_drug_seq_num => src.id
                                ),
                                '[ ]'
                            )
                        format json,  -- Drug Indications
                                    'G_K_8-ACTION_TAKEN' value to_char(src.g_k_8),
                                    'G_K_9_I' value nvl(
                                get_icsr_g_k_9_i_drug_reactions(
                                    p_master_id    => p_master_id,
                                    p_revision     => p_revision,
                                    p_drug_id      => src.id,
                                    p_drug_seq_num => src.id
                                ),
                                '[ ]'
                            )
                        format json,  -- Drug Reactions
                                    'G_K_10' value nvl(
                                get_icsr_g_k_10_drug_additionals(
                                    p_master_id    => p_master_id,
                                    p_revision     => p_revision,
                                    p_drug_id      => src.id,
                                    p_drug_seq_num => src.id
                                ),
                                '[ ]'
                            )
                        format json,  -- Drug Additional
                                    'G_K_11-DRUG_ADDITIONAL_INFO_TEXT' value src.g_k_11,
                                    'G_K_11-DRUG_ADDITIONAL_INFO_TEXT_LOCAL' value src.g_k_11_local,
                     --'PRODUCT_TYPE' VALUE to_char(SRC.PRODUCT_TYPE),
                     --'UNIQUE_SAFETY_DB_PRODUCT_ID' VALUE SRC.UNIQUE_SAFETY_DB_PRODUCT_ID,
                     --'UUID' VALUE SRC.UUID,            
                                    'WHODRUG_ID' value nvl(src.whodrug_id, whodd.whodrug_mpid),   -- DL: TODO: This is not the proper WHODD MPID
                                    'WHODRUG_VERSION' value src.whodrug_version,   -- DL: TODO: This is not the proper WHODD Version
                                    'TARGET_PI_CODE' value pi.halo_code,   -- ANALYTICS FLAVOR
                        --MPD_EXPORT_JSON.GET_SP_FOR_PI_AS_JSON (M.MPD_PI_ID),   -- ANALYTICS FLAVOR
                                    'TARGET_MPIDs_BY_SOURCE' value get_drug_src(p_mpd_pi_id => pi.mpd_pi_id)
                        format json,   -- ANALYTICS FLAVOR
                                    'ACUTE_FLAG' value src.acute_flag,
                                    'BIOAVAILABILITY_FLAG' value src.bioavailability_flag,   -- MHRA Extension
                                    'BLACK_TRIANGLE_FLAG' value src.black_triangle_flag,   -- MHRA Extension
                                    'BT_ASSESSOR_FLAG' value src.bt_assessor_flag,   -- MHRA Extension
                                    'CONTROLLED_RELEASE_FLAG' value src.controlled_release_flag,   -- MHRA Extension
                                    'DRUG_SOURCE' value src.drugsource,   -- HLP-3444: Extension for MHRA (RedAnt)
                                    'DRUG_SOURCE_TEXT' value src.drugsourcetext,   -- HLP-3444: Extension for MHRA (RedAnt)
                                    'WHODRUG_ID' value src.whodrug_id,
                                    'DRUGSOURCETEXT' value src.drugsourcetext,
                                    'DRUGSOURCETEXT_LOCAL' value src.drugsourcetext_local,
                                    'FORMULATION_FREETEXT' value src.formulation_freetext,
                                    'FORMULATION_FREETEXT_LOCAL' value src.formulation_freetext_local,
                                    'G_K_DEVICE' value nvl(
                                get_icsr_g_k_device(
                                    p_master_id => p_master_id,
                                    p_revision  => p_revision,
                                    p_drug_id   => src.id
                                ),
                                '[ ]'
                            )
                        format json,
                                    'G_K_11_LOCAL' value src.g_k_11_local,
                                    'G_K_2_2_LOCAL' value src.g_k_2_2_local,
                                    'G_K_3_3_LOCAL' value src.g_k_3_3_local
                        returning clob)
                    returning clob)
                into v_result
                from
                    src
                    left join mpd_pi pi on ( src.mpd_pi_id = pi.mpd_pi_id )
                    left join mp_info on ( src.adr_drug_id = mp_info.adr_drug_id )
                    left join whodd on ( src.adr_drug_id = whodd.adr_drug_id );

            else
 
            -- Default flavour
                with src as (
               -- Get ICSR Drugs with Map
                    select
                        d.id as adr_drug_id,
                        m.mpd_pi_id,
                        d.*
                    from
                        gom_e2br3_g_k     d
                        left join map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
                    where
                            d.master_id = p_master_id
                        and d.revision = p_revision
                ), mp_info as (
               -- HLP-4383: New EU extension field for DKMA - Get MP Parts
                    select
                        src.adr_drug_id,
                        min(mp.invented_name_part)   invented_name_part,
                        min(mp.scientific_name_part) scientific_name_part,
                        min(mp.trademark_name_part)  trademark_name_part,
                        min(mp.strength_part)        strength_part,
                        min(mp.pharm_form_part)      pharm_form_part
                    from
                             src
                        join mpd_pi_link_mp     x on src.mpd_pi_id = x.mpd_pi_id
                        join mpd_mp             mp on x.mpd_mp_id = mp.mpd_mp_id
                        join gom_process_master gpm_mp on mp.master_id = gpm_mp.master_id
                                                          and mp.revision = gpm_mp.revision
                                                          and gpm_mp.current_revision = 1
                                                          and nvl(gpm_mp.master_deactivated, 0) = 0
                                                          and x.nullified_date is null
                    group by
                        src.adr_drug_id
                    having
                        count(1) = 1
                ), whodd as (
               -- WHODD Single MPIDs
                    select
                        src.adr_drug_id,
                        max(mpid.public_mpid) as whodrug_mpid
                    from
                             src
                        join mpd_pi_link_mp     x on src.mpd_pi_id = x.mpd_pi_id
                        join mpd_mp             mp on x.mpd_mp_id = mp.mpd_mp_id
                        join mpd_mp_mpid        mpid on mp.mpd_mp_id = mpid.mpd_mp_id
                        join mpd_st_source      s on mpid.mpd_st_source_id = s.mpd_st_source_id
                        join gom_process_master gpm_mp on mp.master_id = gpm_mp.master_id
                                                          and mp.revision = gpm_mp.revision
                                                          and gpm_mp.current_revision = 1
                                                          and nvl(gpm_mp.master_deactivated, 0) = 0
                    where
                            s.halo_code = (
                                select
                                    s2.halo_code
                                from
                                    mpd_st_source s2
                                where
                                        s2.sender_local_code = 'WHODD'
                                    and s2.replaced_date is null
                                    and s2.nullified_date is null
                            )
                        and x.nullified_date is null
                    group by
                        src.adr_drug_id
                    having
                        count(distinct mpid.public_mpid) = 1
                )
                select
                    json_arrayagg(
                        json_object(
                     --'ID' VALUE to_char(SRC.ID),
                            'MASTER_ID' value to_char(src.master_id),
                                    'REVISION' value to_char(src.revision),
                                    'SEQ_NUM' value src.id,
                                    'G_K_1-CHARACTERISATION' value to_char(src.g_k_1),
                                    'G_K_2_1_1A-MPID_VERSION' value src.g_k_2_1_1a,
                     --'G_K_2_1_1B-MPID_CODE' VALUE SRC.G_K_2_1_1B,
                                    'G_K_2_1_1B-MPID_CODE' value coalesce(src.mpid_target_override, src.migration_drug_code, src.g_k_2_1_1b
                                    ),   -- HLP-4226: Really really populate the MPID, but HALO_CODE won't mean anything to externals
                                    'G_K_2_1_2A-PHPID_VERSION' value src.g_k_2_1_2a,
                                    'G_K_2_1_2B-PHPID_CODE' value coalesce(src.phpid_target_override, src.g_k_2_1_2b),   -- HLP-4226: Really really populate the PhPID
                     --'G_K_2_2-DRUG_NAME' VALUE SRC.G_K_2_2,
                                    'G_K_2_2-DRUG_NAME_VERBATIM' value src.g_k_2_2,
                                    'G_K_2_2-DRUG_NAME' value coalesce(pi.product_name_variation_display, pi.product_name_variation, src.drug_name_override
                                    , src.migration_drug_term, src.g_k_2_2),   -- HLP-4226: Really really populate G.k.2.2 (Drug name) with augmented info
                                    'G_K_2_2-DRUG_NAME_LOCAL' value src.g_k_2_2_local,
                                    'G_K_2_2_EU_1-INVENTED_NAME' value nvl(g_k_2_2_eu_1_invented_name, mp_info.invented_name_part),   -- HLP-4383: New EU extension field for DKMA
                                    'G_K_2_2_EU_2-SCIENTIFIC_NAME' value nvl(g_k_2_2_eu_2_scientific_name, mp_info.scientific_name_part
                                    ),   -- HLP-4383: New EU extension field for DKMA
                                    'G_K_2_2_EU_3-TRADEMARK_NAME' value nvl(g_k_2_2_eu_3_trademark_name, mp_info.trademark_name_part)
                                    ,   -- HLP-4383: New EU extension field for DKMA
                                    'G_K_2_2_EU_4-STRENGTH_NAME' value nvl(g_k_2_2_eu_4_strength_name, mp_info.strength_part),   -- HLP-4383: New EU extension field for DKMA
                                    'G_K_2_2_EU_5-FORM_NAME' value nvl(g_k_2_2_eu_5_form_name, mp_info.pharm_form_part),   -- HLP-4383: New EU extension field for DKMA
                                    'G_K_2_3-SUBSTANCES' value nvl(
                                get_icsr_g_k_2_3_drug_substances(
                                    p_master_id    => p_master_id,
                                    p_revision     => p_revision,
                                    p_drug_id      => src.id,
                                    p_drug_seq_num => src.id,
                                    p_flavor       => p_flavor
                                ),
                                '[ ]'
                            )
                        format json,  -- Active Substances,
                                    'G_K_2_4-DRUG_OBTAINED_COUNTRY_CODE' value src.g_k_2_4,
                                    'G_K_2_5-BLINDED_FLAG' value src.g_k_2_5,
                                    'G_K_3_1-AUTH_NUM' value src.g_k_3_1,
                                    'G_K_3_2-AUTH_COUNTRY' value src.g_k_3_2,
                                    'G_K_3_3-MAH' value src.g_k_3_3,
                                    'G_K_3_3-MAH_LOCAL' value src.g_k_3_3_local,
                                    'G_K_4' value nvl(
                                get_icsr_g_k_4_dosages(
                                    p_master_id    => p_master_id,
                                    p_revision     => p_revision,
                                    p_drug_id      => src.id,
                                    p_drug_seq_num => src.id
                                ),
                                '[ ]'
                            )
                        format json,  -- Dosages
                                    'G_K_5A-CUM_DOSE_TO_FIRST_REACTION_VALUE' value to_char(src.g_k_5a),
                                    'G_K_5B-CUM_DOSE_TO_FIRST_REACTION_UNIT' value src.g_k_5b,
                                    'G_K_6A-GEST_PERIOD_VALUE' value to_char(src.g_k_6a),
                                    'G_K_6B-GEST_PERIOD_UNIT' value src.g_k_6b,
                                    'G_K_7' value nvl(
                                get_icsr_g_k_7_drug_indications(
                                    p_master_id    => p_master_id,
                                    p_revision     => p_revision,
                                    p_drug_id      => src.id,
                                    p_drug_seq_num => src.id
                                ),
                                '[ ]'
                            )
                        format json,  -- Drug Indications
                                    'G_K_8-ACTION_TAKEN' value to_char(src.g_k_8),
                                    'G_K_9_I' value nvl(
                                get_icsr_g_k_9_i_drug_reactions(
                                    p_master_id    => p_master_id,
                                    p_revision     => p_revision,
                                    p_drug_id      => src.id,
                                    p_drug_seq_num => src.id
                                ),
                                '[ ]'
                            )
                        format json,  -- Drug Reactions
                                    'G_K_10' value nvl(
                                get_icsr_g_k_10_drug_additionals(
                                    p_master_id    => p_master_id,
                                    p_revision     => p_revision,
                                    p_drug_id      => src.id,
                                    p_drug_seq_num => src.id
                                ),
                                '[ ]'
                            )
                        format json,  -- Drug Additional
                                    'G_K_11-DRUG_ADDITIONAL_INFO_TEXT' value src.g_k_11,
                                    'G_K_11-DRUG_ADDITIONAL_INFO_TEXT_LOCAL' value src.g_k_11_local,
                     --'PRODUCT_TYPE' VALUE to_char(SRC.PRODUCT_TYPE),
                     --'UNIQUE_SAFETY_DB_PRODUCT_ID' VALUE SRC.UNIQUE_SAFETY_DB_PRODUCT_ID,
                     --'UUID' VALUE SRC.UUID,            
                                    'TARGET_PI_CODE' value pi.halo_code,
                        --MPD_EXPORT_JSON.GET_SP_FOR_PI_AS_JSON (M.MPD_PI_ID),
                                    'WHODRUG_ID' value nvl(src.whodrug_id, whodd.whodrug_mpid),   -- DL: TODO: This is not the proper WHODD MPID
                                    'WHODRUG_VERSION' value src.whodrug_version,   -- DL: TODO: This is not the proper WHODD Version
                                    'G_K_2_1_KR_1A' value src.g_k_2_1_kr_1a,   -- HLP-1855: Added missing fields
                                    'G_K_2_1_KR_1B' value src.g_k_2_1_kr_1b,   -- HLP-1855: Added missing fields
                                    'ACUTE_FLAG' value src.acute_flag,
                                    'BIOAVAILABILITY_FLAG' value src.bioavailability_flag,   -- MHRA Extension
                                    'BLACK_TRIANGLE_FLAG' value src.black_triangle_flag,   -- MHRA Extension
                                    'BT_ASSESSOR_FLAG' value src.bt_assessor_flag,   -- MHRA Extension
                                    'CONTROLLED_RELEASE_FLAG' value src.controlled_release_flag,   -- MHRA Extension
                                    'DRUG_SOURCE' value src.drugsource,   -- HLP-3444: Extension for MHRA (RedAnt)
                                    'DRUG_SOURCE_TEXT' value src.drugsourcetext,   -- HLP-3444: Extension for MHRA (RedAnt)
                                    'WHODRUG_ID' value src.whodrug_id,
                                    'DRUGSOURCETEXT' value src.drugsourcetext,
                                    'DRUGSOURCETEXT_LOCAL' value src.drugsourcetext_local,
                                    'FORMULATION_FREETEXT' value src.formulation_freetext,
                                    'G_K_DEVICE' value nvl(
                                get_icsr_g_k_device(
                                    p_master_id => p_master_id,
                                    p_revision  => p_revision,
                                    p_drug_id   => src.id
                                ),
                                '[ ]'
                            )
                        format json,
                                    'FORMULATION_FREETEXT_LOCAL' value src.formulation_freetext_local,
                                    'G_K_11_LOCAL' value src.g_k_11_local,
                                    'G_K_2_2_LOCAL' value src.g_k_2_2_local,
                                    'G_K_3_3_LOCAL' value src.g_k_3_3_local
                        returning clob)
                    returning clob)
                into v_result
                from
                    src
                    left join mpd_pi pi on ( src.mpd_pi_id = pi.mpd_pi_id )
                    left join mp_info on ( src.adr_drug_id = mp_info.adr_drug_id )
                    left join whodd on ( src.adr_drug_id = whodd.adr_drug_id );

        end case;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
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
    function get_icsr_h_3_sender_diagnoses (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_H_3_SENDER_DIAGNOSES', 'BEGIN p_Master_ID='
                                                   || p_master_id
                                                   || ', p_Revision='
                                                   || p_revision);
      
      -- GOM_E2BR3_H_3_R = SENDER_DIAGNOSIS
        select
            json_arrayagg(
                json_object(
               --'ID' VALUE to_char(I.ID),
                    'MASTER_ID' value to_char(i.master_id),
                            'REVISION' value to_char(i.revision),
                            'SEQ_NUM' value i.id,
                            'H_3_R_1A-DIAGNOSIS_MEDDRA_VERSION' value i.h_3_r_1a,
                            'H_3_R_1B-DIAGNOSIS_MEDDRA_CODE' value to_char(i.h_3_r_1b),
                            'H_3_R_1B_HLGT_CODE' value i.h_3_r_1b_hlgt_code,
                            'H_3_R_1B_HLT_CODE' value i.h_3_r_1b_hlt_code,
                            'H_3_R_1B_PT_CODE' value i.h_3_r_1b_pt_code,
                            'H_3_R_1B_SOC_CODE' value i.h_3_r_1b_soc_code
                returning clob)
            returning clob)
        into v_result
        from
            gom_e2br3_h_3_r i
        where
                i.master_id = p_master_id
            and i.revision = p_revision;
 
      --LOG_DEBUG('GET_ICSR_H_3_SENDER_DIAGNOSES', 'END');
        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_H_3_SENDER_DIAGNOSES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_h_3_sender_diagnoses;
 
   -- Get H.5.r = REPORTER_COMMENTS
    function get_icsr_h_5_reporter_comments (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_H_5_REPORTER_COMMENTS', 'BEGIN p_Master_ID='
                                                    || p_master_id
                                                    || ', p_Revision='
                                                    || p_revision);
 
      -- GOM_E2BR3_H_5_R = REPORTER_COMMENTS
        select
            json_arrayagg(
                json_object(   
               --'ID'                                   VALUE to_char(I.ID),
                    'MASTER_ID' value to_char(i.master_id),
                            'REVISION' value to_char(i.revision),
                            'SEQ_NUM' value i.id,
                            'H_5_R_1A-REPORTER_COMMENTS_TEXT' value i.h_5_r_1a,
                            'H_5_R_1B-REPORTER_COMMENTS_LANG_CODE' value i.h_5_r_1b,
                            'ADDITIONAL_COMMENT_NARRATIVE' value i.additional_comment_narrative,
                            'ADDITIONAL_COMMENT_NARRATIVE_LOCAL' value i.additional_comment_narrative_local
                returning clob)
            returning clob)
        into v_result
        from
            gom_e2br3_h_5_r i
        where
                i.master_id = p_master_id
            and i.revision = p_revision;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_H_5_REPORTER_COMMENTS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_h_5_reporter_comments;
 
   -- Get H = SUMMARY (1:1)
    function get_icsr_h_summary (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_sender_diagnoses  clob;
        v_reporter_comments clob;
        v_result            clob;
    begin
        log_debug('GET_ICSR_H_SUMMARY', 'BEGIN p_Master_ID='
                                        || p_master_id
                                        || ', p_Revision='
                                        || p_revision);
        v_sender_diagnoses := nvl(
            get_icsr_h_3_sender_diagnoses(p_master_id, p_revision),
            '[ ]'
        );
        v_reporter_comments := nvl(
            get_icsr_h_5_reporter_comments(p_master_id, p_revision),
            '[ ]'
        );
      
      -- GOM_E2BR3_H = SUMMARY
        select
            json_object(
            --'ID'                                          VALUE to_char(I.ID),
                'MASTER_ID' value to_char(i.master_id),
                        'REVISION' value to_char(i.revision),
                        'SEQ_NUM' value i.id,
                        'H_1-CASE_NARRATIVE' value i.h_1,
            --'H_1_COMPREHEND-CASE_NARRARTIVE_COMPREHEND'   VALUE I.H_1_COMPREHEND,
                        'H_2-REPORTER_COMMENTS_TEXT' value i.h_2,
                        'H_4-SENDER_COMMENTS_TEXT' value i.h_4,
            --'CASE_SER_CALCULATED'                         VALUE I.CASE_SER_CALCULATED,
                        'H_3-SENDER_DIAGNOSES' value v_sender_diagnoses
            format json,
                        'H_5-REPORTER_COMMENTS' value v_reporter_comments
            format json,
                        'ADDITIONAL_NOTES' value i.additional_notes
            returning clob)
        into v_result
        from
            gom_e2br3_h i
        where
                i.master_id = p_master_id
            and i.revision = p_revision;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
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

    function get_icsr_event_adjudication (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_EVENT_ADJUDICATION', 'BEGIN p_Master_ID='
                                                 || p_master_id
                                                 || ', p_Revision='
                                                 || p_revision);
        select
            json_object(
                'MASTER_ID' value to_char(i.master_id),
                        'REVISION' value to_char(i.revision),
                        'SEQ_NUM' value i.gom_event_adjudication_id,
                        'EVENT_ADJUDICATION_RESULT' value i.event_adjudication_result,
                        'GRADE' value i.grade
            returning clob)
        into v_result
        from
            gom_event_adjudication i
        where
                i.master_id = p_master_id
            and i.revision = p_revision;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_EVENT_ADJUDICATION',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr_event_adjudication;
    
   -- Get GET_ICSR_CUSTOM_FIELDS
    function get_icsr_custom_fields (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_result    clob;
        v_temp_clob clob;
    begin
        log_debug('GET_ICSR_CUSTOM_FIELDS', 'BEGIN p_Master_ID='
                                            || p_master_id
                                            || ', p_Revision='
                                            || p_revision);
    
        -- Create a temporary CLOB for the JSON result
        dbms_lob.createtemporary(v_result, true);
    
        -- Loop through the combined data set and build the JSON string
        for rec in (
            with src as (
                select
                    gmm.dataelement_name                                  as field_name,
                    to_char(dbms_lob.substr(gmm.dataelement_value, 4000)) as field_value
                from
                    gom_master_metadata gmm
                where
                        gmm.master_id = p_master_id
                    and gmm.master_revision = p_revision
                    and gmm.score_type = 3
                    and upper(gmm.dataelement_name) not like 'REACTION/%'
                union
                select
                    sr.field_name,
                    sr.field_value
                from
                    adr_safety_report_field sr
                where
                        sr.master_id = p_master_id
                    and sr.revision = p_revision
            )
            select
                field_name,
                field_value
            from
                src
        ) loop
            -- Create JSON object
            v_temp_clob :=
                json_object(
                    '~FIELD_NAME~' value rec.field_value
                );
            v_temp_clob := replace(v_temp_clob, '~FIELD_NAME~', rec.field_name);
    
--            LOG_DEBUG('GET_ICSR_CUSTOM_FIELDS', 'Processing field: ' || rec.FIELD_NAME || ', value: ' || rec.FIELD_VALUE);
--            LOG_DEBUG('GET_ICSR_CUSTOM_FIELDS', 'Temporary CLOB: ' || v_temp_clob);
    
            -- Append comma if v_result is not empty
            if dbms_lob.getlength(v_result) > 0 then
                dbms_lob.writeappend(v_result, 2, ', ');
--                LOG_DEBUG('GET_ICSR_CUSTOM_FIELDS', 'Appending comma to result');
            end if;
    
            -- Append the JSON object to the result
            dbms_lob.writeappend(v_result,
                                 length(v_temp_clob),
                                 v_temp_clob);
--            LOG_DEBUG('GET_ICSR_CUSTOM_FIELDS', 'Appended to result: ' || v_temp_clob);
        end loop;
    
        -- Wrap the result in square brackets to form a JSON array
        v_result := '['
                    || v_result
                    || ']';
    
--        LOG_DEBUG('GET_ICSR_CUSTOM_FIELDS', 'Final JSON result: ' || v_result);
        return v_result;
    exception
        when no_data_found then
            -- This will happen a lot
            log_debug('GET_ICSR_CUSTOM_FIELDS', 'No data found for p_Master_ID='
                                                || p_master_id
                                                || ', p_Revision='
                                                || p_revision);
            return null;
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
 
   -- Get GET_ICSR_KEYWORDS
    function get_icsr_keywords (
        p_master_id in number,
        p_revision  in number
    ) return clob is
        v_result clob;
    begin
        log_debug('GET_ICSR_KEYWORDS', 'BEGIN p_Master_ID='
                                       || p_master_id
                                       || ', p_Revision='
                                       || p_revision);
 
      -- GOM_PROCESS_MASTER_X_KEYWORDS
        select
            json_arrayagg(
                json_object(
                    'CONTEXT' value to_char(k.context),
                            'CONTEXT_TIME' value to_char(k.modified_time, 'rrrr-mm-dd hh24:mi:ss'),   --HLP-7043  -- HLP-8402: Consolidation.
                            'KEYWORD' value to_char(k.keyword),
                            'CONFIDENCE' value to_char(k.confidence),
                            'SCORE' value to_char(k.score)
                returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    context,
                    keyword,
                    confidence,
                    score,
                    create_time,
                    modified_time,
                    modified_by  -- HLP-8402: Consolidation.
                from
                    gom_process_master_x_keywords gmm
                where
                    gmm.master_id = p_master_id
            ) k;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR_KEYWORDS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
   
         -- Make the caller aware
            raise;
    end get_icsr_keywords;

    function get_icsr (
        p_master_id in number,
        p_revision  in number,
        p_flavor    in number
    ) return clob is

        v_revision            number := p_revision;
        v_ident_json          clob;
        v_reporter_json       clob;
        v_sender_json         clob;
        v_lit_refs_json       clob;
        v_study_json          clob;
        v_patient_json        clob;
        v_reactions_json      clob;
        v_tests_json          clob;
        v_drugs_json          clob;
        v_summary_json        clob;
        v_custom_json         clob;
        v_keywords_json       clob;
        v_e_x_references_json clob;
        v_c_x_references_json clob;
        v_result              clob;
    begin
        log_debug('GET_ICSR_BY_PK', 'BEGIN p_Master_ID='
                                    || p_master_id
                                    || ', p_Revision='
                                    || p_revision);
      
      -- Check this exists.  If not an exception will be thrown, and the top level block below won't be returned.
        if p_revision is not null then
         -- Validate the Master_ID + Revision specified
            select
                gpm.revision
            into v_revision
            from
                     gom_process_master gpm
                join gom_e2br3_c sr on gpm.master_id = sr.master_id
                                       and gpm.revision = sr.revision
            where
                    sr.master_id = p_master_id
                and sr.revision = p_revision;

        else
         -- Get the latest Revision
            select
                gpm.revision
            into v_revision
            from
                     gom_process_master gpm
                join gom_e2br3_c sr on gpm.master_id = sr.master_id
                                       and gpm.revision = sr.revision
            where
                    gpm.master_id = p_master_id
                and gpm.current_revision = 1;

        end if;
      
      -- Get main sections of ICSR
        v_ident_json := get_icsr_c_1_ident(p_master_id, v_revision);
        v_reporter_json := nvl(
            get_icsr_c_2_reporters(p_master_id, v_revision, p_flavor),
            '[ ]'
        );
        v_sender_json := get_icsr_c_3_sender(p_master_id, v_revision);
        v_lit_refs_json := nvl(
            get_icsr_c_4_literature_references(p_master_id, v_revision),
            '[ ]'
        );
        v_study_json := get_icsr_c_5_study(p_master_id, v_revision);
        v_patient_json := get_icsr_d_patient(p_master_id, v_revision, p_flavor);
        v_reactions_json := nvl(
            get_icsr_e_reactions(p_master_id, v_revision),
            '[ ]'
        );
        v_tests_json := nvl(
            get_icsr_f_tests(p_master_id, v_revision),
            '[ ]'
        );
        v_drugs_json := nvl(
            get_icsr_g_drugs(p_master_id, v_revision, p_flavor),
            '[ ]'
        );
        v_summary_json := get_icsr_h_summary(p_master_id, v_revision);
        v_c_x_references_json := nvl(
            get_icsr_c_x_references(p_master_id, v_revision),
            '[ ]'
        );
        v_e_x_references_json := nvl(
            get_icsr_e_x_references(p_master_id, v_revision),
            '[ ]'
        );

      
      -- Generate top level sections block
        case p_flavor
            when k_flavor_analytics then
            -- Include Custom
                v_custom_json := nvl(
                    get_icsr_custom_fields(p_master_id, v_revision),
                    '[ ]'
                );
                v_keywords_json := nvl(
                    get_icsr_keywords(p_master_id, v_revision),
                    '[ ]'
                );
                select
                    json_object(
                        'ICHICSR_R3' value
                            json_object(
                                'C_1-IDENT' value v_ident_json
                            format json,
                                'C_2-REPORTERS' value v_reporter_json
                            format json,
                                'C_3-SENDER' value v_sender_json
                            format json,
                                'C_4-LITERATURE_REFERENCES' value v_lit_refs_json
                            format json,
                                'C_5-STUDY' value v_study_json
                            format json,
                                        'C_X_REFERENCES' value v_c_x_references_json
                            format json,
                                'D-PATIENT' value v_patient_json
                            format json,
                                'E-REACTIONS' value v_reactions_json
                            format json,
                                'E_X_REFERENCES' value v_e_x_references_json
                            format json,
                                'F-TESTS' value v_tests_json
                            format json,
                                        'G-DRUGS' value v_drugs_json
                            format json,
                                'H-SUMMARY' value v_summary_json
                            format json,
                                'CUSTOM' value v_custom_json
                            format json,
                                'KEYWORDS' value v_keywords_json
                            format json)
                    returning clob)
                into v_result
                from
                    dual;

            else
            -- Default
                select
                    json_object(
                        'ICHICSR_R3' value
                            json_object(
                                'C_1-IDENT' value v_ident_json
                            format json,
                                'C_2-REPORTERS' value v_reporter_json
                            format json,
                                'C_3-SENDER' value v_sender_json
                            format json,
                                'C_4-LITERATURE_REFERENCES' value v_lit_refs_json
                            format json,
                                'C_X_REFERENCES' value v_c_x_references_json
                            format json,
                                        'C_5-STUDY' value v_study_json
                            format json,
                                'D-PATIENT' value v_patient_json
                            format json,
                                'E-REACTIONS' value v_reactions_json
                            format json,
                                'E_X_REFERENCES' value v_e_x_references_json
                            format json,
                                'F-TESTS' value v_tests_json
                            format json,
                                        'G-DRUGS' value v_drugs_json
                            format json,
                                'H-SUMMARY' value v_summary_json
                            format json)
                    returning clob)
                into v_result
                from
                    dual;

        end case;

        return v_result;
    exception
        when no_data_found then
         -- This will happen a lot
            log_error('GET_ICSR_BY_PK',
                      'Aborting because ICSR not found by PK: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
        when others then
         -- Log Error
            log_error('GET_ICSR_BY_PK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr;
 
   ---- Wrapper to get ICSR by Master_ID + Revision
   --FUNCTION GET_ICSR (p_Master_ID IN NUMBER, p_Revision IN NUMBER, p_Flavor IN NUMBER) RETURN CLOB IS
   --
   --   v_PK          NUMBER;
   --   v_HALO_json   CLOB;
   --   
   --BEGIN
   --   LOG_DEBUG('GET_ICSR', 'BEGIN p_Master_ID=' || p_Master_ID || ', p_Revision=' || p_Revision || ', p_Flavor=' || p_Flavor);
   --   
   --   SELECT
   --      I.ID
   --   INTO
   --      v_PK
   --   FROM  GOM_E2BR3_C I
   --   WHERE I.MASTER_ID = p_Master_ID
   --   AND   I.REVISION = p_Revision;
   --   
   --   v_HALO_json := GET_ICSR_BY_PK (p_Unique_ICSR_ID => v_PK, p_Flavor => p_Flavor);
   --   
   --   LOG_DEBUG ('GET_ICSR', 'Return result');
   --   
   --   RETURN v_HALO_json;
   --   
   --EXCEPTION
   --   WHEN NO_DATA_FOUND THEN
   --      -- This will happen a lot
   --      RETURN NULL;
   --   WHEN OTHERS THEN
   --      -- Log Error
   --      LOG_ERROR ('GET_ICSR', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
   --
   --      -- Make the caller aware
   --      RAISE;
   --END GET_ICSR;
 
   -- Wrapper to get latest version by Master ID only
    function get_icsr (
        p_master_id in number,
        p_flavor    in number
    ) return clob is
        v_pk               number;
        v_halo_json        clob;
        v_current_revision number;
    begin
        log_debug('GET_ICSR', 'BEGIN p_Master_ID='
                              || p_master_id
                              || ', p_Flavor='
                              || p_flavor);
      
      -- Get the latest revision
        v_current_revision := icsr_management.get_current_revision(p_master_id);
      
      -- Build
        v_halo_json := get_icsr(
            p_master_id => p_master_id,
            p_revision  => v_current_revision,
            p_flavor    => p_flavor
        );

        log_debug('GET_ICSR', 'Return result');
        return v_halo_json;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_ICSR',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_icsr;

    function wrap_icsr_header (
        p_icsr_json_content in clob
    ) return clob is
        v_result_json clob;
    begin
        log_debug('WRAP_ICSR_HEADER', 'BEGIN');
        select
            json_object(
                'ICHICSR_message' value
                    json_object(
                        'N_2-MESSAGE_HEADER' value
                            json_object(
                                'N_2_R_1-MESSAGE_IDENTIFIER' value null,
                                        'N_2_R_2-MESSAGE_SENDER_IDENTIFIER' value null,
                                        'N_2_R_3-MESSAGE_RECEIVER_IDENTIFIER' value null,
                                        'N_2_R_4-DATE_OF_MESSAGE_CREATION' value to_char(current_date, 'rrrrmmdd hh24miss')
                            )
                        format json
                    )
                format json,
                        'N2-BODY' value p_icsr_json_content
            format json returning clob)
        into v_result_json
        from
            dual;

        return v_result_json;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('WRAP_ICSR_HEADER',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end wrap_icsr_header;

    function wrap_batch_wrapper (
        p_icsr_content_with_header_json in clob
    ) return clob is
        v_result_json clob;
    begin
        log_debug('WRAP_BATCH_WRAPPER', 'BEGIN');
        select
            json_object(
                'ICHICSR_batch_wrapper' value
                    json_object(
                        'N_1-TRANSMISSION_IDENTIFICATION' value
                            json_object(
                                'N_1_1-TYPE_OF_MESSAGES_IN_BATCH' value null,
                                        'N_1_2-BATCH_NUMBER' value null,
                                        'N_1_3-BATCH_SENDER_IDENTIFIER' value null,
                                        'N_1_4-BATCH_RECEIVER_IDENTIFIER' value null,
                                        'N_1_5-DATE_OF_MESSAGE_CREATION' value to_char(current_date, 'rrrrmmdd hh24miss')
                            )
                        format json
                    )
                format json,
                        'N1-BODY' value p_icsr_content_with_header_json
            format json returning clob)
        into v_result_json
        from
            dual;

        return v_result_json;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('WRAP_BATCH_WRAPPER',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end wrap_batch_wrapper;

    function wrap_halo_msg (
        p_ichicsrs in clob
    ) return clob is
        v_result_json clob;
    begin
        log_debug('WRAP_HALO_MSG', 'BEGIN');
 
      -- Finally wrap as HALO message
        log_debug('WRAP_HALO_MSG', 'Wrap as HALO_message');
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'ICHICSR_messages' value p_ichicsrs
                    format json)
            returning clob)
        into v_result_json
        from
            dual;

        return v_result_json;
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

    function get_halo_icsr_msg (
        p_master_id in number,
        p_revision  in number,
        p_flavor    in number
    ) return clob is
        v_icsr_content_json clob;
        v_icsr_header_json  clob;
        v_icsr_batch_json   clob;
        v_result_json       clob;
    begin
        log_debug('GET_HALO_ICSR_MSG_BY_PK', 'BEGIN p_Master_ID='
                                             || p_master_id
                                             || ', p_Revision='
                                             || p_revision
                                             || ', p_Flavor='
                                             || p_flavor);
      
      -- Pass the parcel, in reverse...
        log_debug('GET_HALO_ICSR_MSG_BY_PK', 'Wrapping 4 levels...');
        v_icsr_content_json := get_icsr(
            p_master_id => p_master_id,
            p_revision  => p_revision,
            p_flavor    => p_flavor
        );

        v_icsr_header_json := wrap_icsr_header(v_icsr_content_json);
        v_icsr_batch_json := wrap_batch_wrapper(v_icsr_header_json);
        v_result_json := wrap_halo_msg(v_icsr_batch_json);
        log_debug('GET_HALO_ICSR_MSG_BY_PK', 'Return result');
        return v_result_json;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_HALO_ICSR_MSG_BY_PK',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_halo_icsr_msg;
   --
   ---- Wrapper to get ICSR by Master_ID + Revision
   --FUNCTION GET_HALO_ICSR_MSG (p_Master_ID IN NUMBER, p_Revision IN NUMBER, p_Flavor IN NUMBER) RETURN CLOB IS
   --
   --   v_PK          NUMBER;
   --   v_HALO_json   CLOB;
   --   
   --BEGIN
   --   LOG_DEBUG('GET_HALO_ICSR_MSG', 'BEGIN p_Master_ID=' || p_Master_ID || ', p_Revision=' || p_Revision || ', p_Flavor=' || p_Flavor);
   --   
   --   SELECT
   --      I.ID
   --   INTO
   --      v_PK
   --   FROM  GOM_E2BR3_C I
   --   WHERE I.MASTER_ID = p_Master_ID
   --   AND   I.REVISION = p_Revision;
   --   
   --   v_HALO_json := GET_HALO_ICSR_MSG_BY_PK (v_PK, p_Flavor);
   --   
   --   LOG_DEBUG('GET_HALO_ICSR_MSG', 'Return result');
   --   
   --   RETURN v_HALO_json;
   --   
   --EXCEPTION
   --   WHEN NO_DATA_FOUND THEN
   --      -- This will happen a lot
   --      RETURN NULL;
   --   WHEN OTHERS THEN
   --      -- Log Error
   --      LOG_ERROR ('GET_HALO_ICSR_MSG', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
   --
   --      -- Make the caller aware
   --      RAISE;
   --END GET_HALO_ICSR_MSG;
 
   -- Wrapper to get latest version by Master ID only
    function get_halo_icsr_msg (
        p_master_id in number,
        p_flavor    in number
    ) return clob is
        v_halo_json        clob;
        v_current_revision number;
    begin
        log_debug('GET_HALO_ICSR_MSG', 'BEGIN p_Master_ID='
                                       || p_master_id
                                       || ', p_Flavor='
                                       || p_flavor);
      
      -- Get the latest revision
        v_current_revision := icsr_management.get_current_revision(p_master_id);
      
      -- Build   
        v_halo_json := get_halo_icsr_msg(
            p_master_id => p_master_id,
            p_revision  => v_current_revision,
            p_flavor    => p_flavor
        );

        log_debug('GET_HALO_ICSR_MSG', 'Return result');
        return v_halo_json;
    exception
        when no_data_found then
         -- This will happen a lot
            return null;
        when others then
         -- Log Error
            log_error('GET_HALO_ICSR_MSG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_halo_icsr_msg;
 
   -- Wrapper to get by a list of Unique ICSR IDs
    function get_halo_icsr_msg (
        p_master_id_list in varchar2,
        p_flavor         in number
    ) return clob is
        v_icsr_content_json clob;
        v_icsr_header_json  clob;
        v_icsr_batch_json   clob;
        v_result_json       clob;
    begin
        log_debug('GET_HALO_ICSR_MSG', 'BEGIN p_Master_ID_List=' || p_master_id_list);
        select
            json_arrayagg(get_icsr(
                p_master_id => t.column_value,
                p_flavor    => p_flavor
            ) format json returning clob)
        into v_icsr_content_json
        from
            table ( halo_db_util.list_to_table(p_master_id_list) ) t;
 
      -- Pass the parcel, in reverse...
        log_debug('GET_HALO_ICSR_MSG', 'Wrapping 3 levels...');
        v_icsr_header_json := wrap_icsr_header(v_icsr_content_json);
        v_icsr_batch_json := wrap_batch_wrapper(v_icsr_header_json);
        v_result_json := wrap_halo_msg(v_icsr_batch_json);
        return v_result_json;
    exception
        when others then
         -- Log Error
            log_error('GET_HALO_ICSR_MSG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_halo_icsr_msg;
 
   -- Wrapper to get by a list of Unique ICSR IDs + Revisions passed in a JSON form
    function get_halo_icsr_msg (
        p_request_json in clob
    ) return clob is
        v_icsr_content_json clob;
        v_icsr_header_json  clob;
        v_icsr_batch_json   clob;
        v_result_json       clob;
    begin
        log_debug('GET_HALO_ICSR_MSG', 'BEGIN p_Request_JSON=' || p_request_json);
      
      -- Incoming request format:   {"IDlist":[{"haloUniqueID":"11","revision":"1"},{"haloUniqueID":"12","revision":"2"}]}

        select
            json_arrayagg(get_icsr(
                p_master_id => trim(t.master_id),
                p_revision  => trim(t.revision),
                p_flavor    => nvl(t.flavor, 1)
            ) format json returning clob)
        into v_icsr_content_json
        from
                json_table ( p_request_json, '$.IDlist[*]' null on error
                    columns (
                        master_id varchar2 path '$.haloUniqueID',
                        revision number path '$.revision',
                        flavor number path '$.flavor'
                    )
                )
            t;
 
      -- Pass the parcel, in reverse...
        log_debug('GET_HALO_ICSR_MSG', 'Wrapping 3 levels...');
        v_icsr_header_json := wrap_icsr_header(v_icsr_content_json);
        v_icsr_batch_json := wrap_batch_wrapper(v_icsr_header_json);
        v_result_json := wrap_halo_msg(v_icsr_batch_json);
        return v_result_json;
    exception
        when others then
         -- Log Error
            log_error('GET_HALO_ICSR_MSG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_halo_icsr_msg;
 
   ---- Get list of ICSRs
   --FUNCTION GET_HALO_ICSR_LIST_MSG (p_Date_From IN DATE, p_Date_To IN DATE, p_Last_Approved_Revision IN BOOLEAN) RETURN CLOB IS
   --
   --   v_result                   CLOB := NULL;
   --   v_last_approved_revision   NUMBER := CASE p_Last_Approved_Revision WHEN TRUE THEN 1 ELSE 0 END;
   --
   --BEGIN
   --   LOG_DEBUG('GET_HALO_ICSR_LIST_MSG', 'BEGIN p_From_Date=' || to_char(p_Date_From, 'rrrr/mm/dd hh24:mi:ss') || ', p_To_Date=' || to_char(p_Date_To, 'rrrr/mm/dd hh24:mi:ss') || ', v_last_approved_revision=' || TO_CHAR(v_last_approved_revision));
   --
   --   -- Wrap into a JSON array
   --   SELECT
   --      JSON_OBJECT ('HALO_message' VALUE
   --         JSON_OBJECT ('ICHICSR_list' VALUE
   --            JSON_ARRAYAGG (
   --               JSON_OBJECT (
   --                  'haloUniqueID' VALUE GM.MASTER_ID,
   --                  'wwid' VALUE I.C_1_1,
   --                  'revision' VALUE  GM.REVISION,
   --                  'revisionDate' VALUE  TO_CHAR(GM.MASTER_CREATETIME, 'DD-MON-YYYY HH24:MI:SS'),
   --                  'status' VALUE  DECODE(GM.MASTER_DEACTIVATED, 1, 'Nullified', 'Active'),
   --                  'lastModifiedDate' VALUE  TO_CHAR(GM.MASTER_LASTCHANGED, 'DD-MON-YYYY HH24:MI:SS'),
   --                  'CurrentRevision' VALUE CASE WHEN GM.CURRENT_REVISION = 1 THEN 'Y' ELSE 'N' END,
   --                  'ApprovedRevision' VALUE CASE WHEN GM.MASTER_APPROVED_REVISION = 1 THEN 'Y' ELSE 'N' END
   --                  RETURNING CLOB
   --            ) RETURNING CLOB
   --         )  RETURNING CLOB
   --      )  RETURNING CLOB
   --   )
   --   INTO  V_RESULT
   --   FROM  GOM_PROCESS_MASTER GM
   --   JOIN  GOM_E2BR3_C I ON I.MASTER_ID = GM.MASTER_ID AND I.REVISION = GM.REVISION
   --   WHERE GM.MASTER_LASTCHANGED >= NVL(p_Date_From, TO_DATE('1900/01/01 00:00:00', 'rrrr/mm/dd hh24:mi:ss'))
   --   AND   GM.MASTER_LASTCHANGED <= NVL(p_Date_To, TO_DATE('9999/01/01 00:00:00', 'rrrr/mm/dd hh24:mi:ss'))
   --   AND   GM.MASTER_WF_ID = k_WF_ICHICSR_ID
   --   AND
   --   ( 
   --      (NVL(v_last_approved_revision, 0) = 1 AND GM.MASTER_APPROVED_REVISION = 1)
   --      OR
   --      (NVL(v_last_approved_revision, 0) = 0)
   --   );
   --   --AND I.REPLACED_DATE IS NULL
   --   --AND I.NULLIFIED_DATE IS NULL
   --   --AND ROWNUM <= 1000;
   --
   --   RETURN v_result;
   --   
   --EXCEPTION
   --   WHEN OTHERS THEN
   --      -- Log Error
   --      LOG_ERROR ('GET_HALO_ICSR_LIST_MSG', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
   --
   --      -- Make the caller aware
   --      RAISE;
   --END GET_HALO_ICSR_LIST_MSG;
 
   -- Get list of ICSRs
    function get_halo_icsr_list_msg (
        p_date_from         in date,
        p_date_to           in date,
        p_approved_revision in number,
        p_start_master_id   in number
    ) return clob is

        v_approved_rev_only number := nvl(p_approved_revision, 0);
        v_resume_master_id  number := nvl(p_start_master_id, 0);
        v_result            clob := null;
    begin
        log_debug('GET_HALO_ICSR_LIST_MSG',
                  'BEGIN p_From_Date='
                  || to_char(p_date_from, 'rrrr/mm/dd hh24:mi:ss')
                  || ', p_To_Date='
                  || to_char(p_date_to, 'rrrr/mm/dd hh24:mi:ss')
                  || ', v_approved_rev_only='
                  || to_char(v_approved_rev_only));
 
      -- Wrap into a JSON array
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'ICHICSR_list' value json_arrayagg(
                            json_object(
                     --'HALO_UNIQUE_ID'       VALUE SRC.MASTER_ID,
                                'WWID' value src.wwid,
                                        'MASTER_ID' value src.master_id,
                                        'REVISION' value src.revision,
                     --'REVISION_DATE'        VALUE TO_CHAR(SRC.MASTER_CREATETIME, 'DD-MON-YYYY HH24:MI:SS'),
                     --'STATUS'               VALUE DECODE(SRC.MASTER_DEACTIVATED, 1, 'Nullified', 'Active'),
                                        'CREATED_DATE' value to_char(src.master_createtime, 'rrrr-mm-dd hh24:mi:ss'),   -- Was REVISION_DATE
                                        'UPDATED_DATE' value to_char(
                                    nvl(src.master_lastchanged, src.master_createtime),
                                    'rrrr-mm-dd hh24:mi:ss'
                                ),
                                        'MODIFIED_DATE' value to_char(src.api_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- How it should be
                                        'NULLIFIED_DATE' value to_char(src.api_nullified_date, 'rrrr-mm-dd hh24:mi:ss'),
                                        'LAST_MODIFIED_DATE' value to_char(src.last_modified_date, 'rrrr-mm-dd hh24:mi:ss'),   -- New
                                        'CURRENT_REVISION' value
                                    case
                                        when src.current_revision = 1 then
                                            'Y'
                                        else
                                            'N'
                                    end,
                                        'APPROVED_REVISION' value
                                    case
                                        when master_approved_revision = 1 then
                                            'Y'
                                        else
                                            'N'
                                    end,
                                        'SENDER_LOCAL_CODE' value src.sender_local_code
                            returning clob)
                        returning clob)
                    returning clob)
            returning clob)
        into v_result
        from
            (
                select
                    gpm.master_id,
                    gpm.revision,
                    gpm.current_revision,
                    gpm.master_approved_revision,
                    gpm.master_createtime,
                    gpm.master_deactivated,
                    nvl(wf_task_instance_lastchanged, gpm.master_lastchanged) master_lastchanged,
                    gpm.api_modified_date,
                    gpm.api_nullified_date,
                    gpm.last_modified_date,
                    i.c_1_1                                                   as wwid,
                    gpm.source_system_ref                                     as sender_local_code
                from
                         gom_process_master gpm
                    join gom_e2br3_c          i on i.master_id = gpm.master_id
                                          and i.revision = gpm.revision
                    left join gom_wf_task_instance ins on gpm.master_id = ins.wf_task_processrecordid
                                                          and gpm.revision = ins.process_record_revision
                                                          and ins.wf_task_instance_taskid in (
                        select
                            *
                        from
                            table ( halo_db_util.list_to_table(k_task_instance_taskid) )
                    )
                                                          and 1 = 1 -- cust-680
                where
                        nvl(wf_task_instance_lastchanged, gpm.master_lastchanged) >= nvl(p_date_from, to_date('1900/01/01 00:00:00', 'rrrr/mm/dd hh24:mi:ss'
                        ))
                    and nvl(wf_task_instance_lastchanged, gpm.master_lastchanged) <= nvl(p_date_to, to_date('9999/01/01 00:00:00', 'rrrr/mm/dd hh24:mi:ss'
                    ))
                    and gpm.master_id >= v_resume_master_id
                    and gpm.master_wf_id in (
                        select
                            *
                        from
                            table ( halo_db_util.list_to_table(k_wf_ichicsr_id) )
                    )
                    and nvl(gpm.master_deactivated, 0) = 0   -- HLP-7214
                    and ( ( ( v_approved_rev_only = 1 )
                            and gpm.master_approved_revision = 1 )
                          or ( nvl(v_approved_rev_only, 0) = 0 ) )
                order by
                    gpm.master_id,
                    gpm.revision   -- Must match HALO_UNIQUE_ID
            ) src
        where
            rownum <= k_page_size;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_HALO_ICSR_LIST_MSG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
 
         -- Make the caller aware
            raise;
    end get_halo_icsr_list_msg;

end icsr_export_json;
/

