-- liquibase formatted sql
-- changeset HALO:1764243448319 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\generate_halo_hv_json.sql
-- sqlcl_snapshot src/database/halo/functions/generate_halo_hv_json.sql:null:a1143c94c0a23612a25202b236cf38fef33bff62:create

create or replace function halo.generate_halo_hv_json (
    p_master_id in number
) return clob is 
------------------------------------------------ 
-- Purpose:            generates the JSON body for the Haemovigilance status update that send back to VigilanceHub
-- Input/Output:       p_master_id: master_id of the Haemovigilance record 
--                     returns: Haemovigilance Incident status JSON
-- Version:            1.0, 2025-07-08 JD HLP-13780 MHRA Bloods Backport 
------------------------------------------------ 
    v_json           clob;
    l_event_type     number;  -- 1 = SAE / 2 = SAR

    l_hv_master_id   number;
    l_footnote_wf_id number := gom_get_common_profile_value('Haemovigilance', 'Footnote Workflow ID');
    l_sae_wf_id      number := gom_get_common_profile_value('Haemovigilance', 'SAE Workflow ID');
    l_sar_wf_id      number := gom_get_common_profile_value('Haemovigilance', 'SAR Workflow ID');
begin

    /*check report type (footnote or incident)*/
    begin
        select
            case
                when master_wf_id = l_footnote_wf_id then
                    master_parent_id --Footnote
                when master_wf_id in ( l_sae_wf_id, l_sar_wf_id ) then
                    master_id
            end
        into l_hv_master_id
        from
            gom_process_master
        where
                master_id = p_master_id
            and current_revision = 1;

    exception
        when others then
            return null;
    end;

    begin
        select
            case
                when master_wf_id = l_sae_wf_id then
                    1
                when master_wf_id = l_sar_wf_id then
                    2
            end
        into l_event_type
        from
            gom_process_master
        where
                master_id = l_hv_master_id
            and current_revision = 1;

    exception
        when others then
            return null;
    end;

    if l_event_type = 1 then
        select
            json_object(
                'envelope' value
                    json_object(
                        'receiverOrganisation' value
                            json_object(
                                'id' value(
                                    select
                                        o.sender_local_code
                                    from
                                        gom_process_master m,
                                        gom_orgentities    o
                                    where
                                            o.orgentities_id = m.master_id
                                        and o.revision = m.revision
                                        and m.current_revision = 1
                                        and nvl(m.master_deactivated, 0) = 0
                                        and m.master_id = c.child_num_2
                                )
                            )
                    ),
                        'reportType' value 'sabreSAE',
                        'report' value
                    json_object(
                        'hvrId' value m.source_system_ref,
                                'reportStatus' value decode(c.child_date_2, null, 'Notification', 'Confirmation'),--notification or confirmation? / maybe use eventConfirmed (CHILD_NUM_20)
                                'reportExcluded' value decode(c.child_num_7, 1, 'Yes', 'No'),
                                'regulatorStatus' value c.child_char255_12,--Pending MHRA Review, Confirmation required, Excluded, Closed
                                'reporterStatus' value c.child_char255_13,--Submit Confirmation, No Action, Submit Footnote (only set if current status is No Action)
                                'submittedNtf' value to_char(c.child_date_1, 'yyyymmdd'),
                                'submittedCnf' value to_char(c.child_date_2, 'yyyymmdd'),
                                'orgCode' value(
                            select
                                o.sender_local_code
                            from
                                gom_process_master m,
                                gom_orgentities    o
                            where
                                    o.orgentities_id = m.master_id
                                and o.revision = m.revision
                                and m.current_revision = 1
                                and nvl(m.master_deactivated, 0) = 0
                                and m.master_id = c.child_num_2
                        ),
                                'orgName' value(
                            select
                                master_title
                            from
                                gom_process_master
                            where
                                    current_revision = 1
                                and nvl(master_deactivated, 0) = 0
                                and master_id = c.child_num_2
                        ),
                                'orgAddress' value(
                            select
                                o.orgentities_address
                            from
                                gom_process_master m,
                                gom_orgentities    o
                            where
                                    o.orgentities_id = m.master_id
                                and o.revision = m.revision
                                and m.current_revision = 1
                                and nvl(m.master_deactivated, 0) = 0
                                and m.master_id = c.child_num_2
                        ),
                                'reporterIdNtf' value c.child_char255_27,
                                'reporterNameNtf' value c.child_char255_1,
                                'reporterPhoneNtf' value c.child_char255_2,
                                'reporterPositionNtf' value c.child_char255_4,
                                'reporterIdCnf' value c.child_char255_28,
                                'reporterEmailCnf' value replace(c.child_char255_18, ' ', ''),
                                'reporterPhoneCnf' value c.child_char255_19,
                                'reporterPositionCnf' value c.child_char255_20,
                                'localReferenceNumber' value c.child_char4000_1,
                                'hospitalConsultant' value c.child_char255_5,
                                'incidentLocation' value c.child_char255_25,
                                'linkedEstablishment' value c.child_char255_26,
                                'incidentType' value 'Serious Adverse Event',
                                'reportedLocally' value decode(c.child_num_4, 1, 'Yes', 'No'),
                                'beReported' value decode(c.child_num_5, 1, 'Yes', 'No'),
                                'beName' value c.child_char255_6,
                                'beConsultant' value c.child_char255_7,
                                'component' value(
                            select
                                json_arrayagg(lv.lv_charval1)
                            from
                                (
                                    select
                                        column_value cmpnt_id
                                    from
                                        table(apex_string.split(c.child_char4000_3, ':'))
                                )      splt,
                                gom_lv lv
                            where
                                    lv.lv_refid = 104205
                                and lv.lv_numval1 = splt.cmpnt_id
                        ),
                                'reporterEmailNtf' value replace(c.child_char255_3, ' ', ''),
                                            --'furtherDetails' value c.CHILD_CLOB,
                                            --'furtherDetails' value (SELECT JSON_VALUE(il.incident_json, '$.report.furtherDetails')
                                            --        from gom_incident_import_log il where il.master_id = m.master_id),
                                'furtherDetails' value(
                            select
                                (
                                    select
                                        *
                                    from
                                        json_table(to_clob(il.incident_json),
                                '$."report"[*]'
                                            columns(
                                                furtherdetails clob path '$.furtherDetails'
                                            )
                                        )
                                )
                            from
                                gom_incident_import_log il
                            where
                                    il.master_id = m.master_id
                                and rownum = 1
                        ),
                                'dob' value to_char(c.child_date_6, 'yyyymmdd'),
                                'age' value to_char(c.child_num_18),
                                            --'age' value c.CHILD_NUM_18,
                                'sex' value(
                            select
                                lv_charval1
                            from
                                gom_lv
                            where
                                    lv_refid = 511
                                and lv_numval1 = c.child_num_19
                        ),
                                'reporterNameCnf' value c.child_char255_17,
                                'eventConfirmedDate' value to_char(c.child_date_7, 'yyyymmdd'),
                                'eventDateCnf' value to_char(c.child_date_8, 'yyyymmdd'),
                                'eventConfirmed' value decode(c.child_num_20, 1, 'Yes', 'No'),
                                'eventDateNtf' value to_char(c.child_date_5, 'yyyymmdd'),
                                'deviation' value(
                            select
                                lv_charval1
                            from
                                gom_lv
                            where
                                    lv_refid = 104203
                                and lv_numval1 = c.child_num_16
                        ),
                                'deviationOther' value c.child_char255_16,
                                'specification' value(
                            select
                                lv_charval1
                            from
                                gom_lv
                            where
                                    lv_refid = 104204
                                and lv_numval1 = c.child_num_17
                        ),
                                'specificationOther' value c.child_char4000_2,
                                'componentTransfused' value decode(c.child_num_21, 1, 'Yes', 'No'),
                                'rootCauseAnalysis' value c.child_clob_1,
                                'correctiveMeasures' value c.child_clob_2,
                                'hvrDateTimeStamp' value to_char(null, 'YYYY-MM-DD"T"HH24:MI:SS.FF3"Z"')
											--,'referredToInspectorate' value decode(c.CHILD_NUM_8,1,'Yes','No')
                    absent on null),
                        'attachments' value(
                    select
                        json_query(il.incident_json, '$.attachments[*]' returning clob with wrapper)
                    from
                        gom_incident_import_log il
                    where
                            il.master_id = m.master_id
                        and il.is_migrated = 0
                )
            absent on null returning clob)
        into v_json
        from
            gom_process_master m,
            gom_process_child  c
        where
                m.master_id = l_hv_master_id
            and m.current_revision = 1
            and m.master_id = c.child_id (+)
            and m.revision = c.child_revision (+)
            and c.page_id (+) = 5040;

    elsif l_event_type = 2 then
        select
            json_object(
                'envelope' value
                    json_object(
                        'receiverOrganisation' value
                            json_object(
                                'id' value(
                                    select
                                        o.sender_local_code
                                    from
                                        gom_process_master m,
                                        gom_orgentities    o
                                    where
                                            o.orgentities_id = m.master_id
                                        and o.revision = m.revision
                                        and m.current_revision = 1
                                        and nvl(m.master_deactivated, 0) = 0
                                        and m.master_id = c.child_num_2
                                )
                            )
                    ),
                        'reportType' value 'sabreSAR',
                        'report' value
                    json_object(
                        'hvrId' value m.source_system_ref,
                                'reportStatus' value decode(c.child_date_2, null, 'Notification', 'Confirmation'),--notification or confirmation? / maybe use reactionConfirmed (CHILD_NUM_20)
                                'reportExcluded' value decode(c.child_num_7, 1, 'Yes', 'No'),
                                'regulatorStatus' value c.child_char255_12,--Pending MHRA Review, Confirmation required, Excluded, Closed
                                'reporterStatus' value c.child_char255_13,--Submit Confirmation, No Action, Submit Footnote (only set if current status is No Action)
                                'submittedNtf' value to_char(c.child_date_1, 'yyyymmdd'),
                                'submittedCnf' value to_char(c.child_date_2, 'yyyymmdd'),
                                'orgCode' value(
                            select
                                o.sender_local_code
                            from
                                gom_process_master m,
                                gom_orgentities    o
                            where
                                    o.orgentities_id = m.master_id
                                and o.revision = m.revision
                                and m.current_revision = 1
                                and nvl(m.master_deactivated, 0) = 0
                                and m.master_id = c.child_num_2
                        ),
                                'orgName' value(
                            select
                                master_title
                            from
                                gom_process_master
                            where
                                    current_revision = 1
                                and nvl(master_deactivated, 0) = 0
                                and master_id = c.child_num_2
                        ),
                                'orgAddress' value(
                            select
                                o.orgentities_address
                            from
                                gom_process_master m,
                                gom_orgentities    o
                            where
                                    o.orgentities_id = m.master_id
                                and o.revision = m.revision
                                and m.current_revision = 1
                                and nvl(m.master_deactivated, 0) = 0
                                and m.master_id = c.child_num_2
                        ),
                                'reporterIdNtf' value c.child_char255_27,
                                'reporterNameNtf' value c.child_char255_1,
                                'reporterPhoneNtf' value c.child_char255_2,
                                'reporterPositionNtf' value c.child_char255_4,
                                'reporterIdCnf' value c.child_char255_28,
                                'reporterEmailCnf' value replace(c.child_char255_18, ' ', ''),
                                'reporterPhoneCnf' value c.child_char255_19,
                                'reporterPositionCnf' value c.child_char255_20,
                                'localReferenceNumber' value c.child_char4000_1,
                                'hospitalConsultant' value c.child_char255_5,
                                'incidentLocation' value c.child_char255_25,
                                'linkedEstablishment' value c.child_char255_26,
                                'incidentType' value 'Serious Adverse Reaction',
                                'reportedLocally' value decode(c.child_num_4, 1, 'Yes', 'No'),
                                'beReported' value decode(c.child_num_5, 1, 'Yes', 'No'),
                                'beName' value c.child_char255_6,
                                'beConsultant' value c.child_char255_7,
                                'transfusionDate' value to_char(c.child_date_8, 'yyyymmdd'),
                                'transfusionTime' value c.child_char255_29,
                                'reactionStartDate' value to_char(c.child_date_5, 'yyyymmdd'),
                                'reactionEndDate' value to_char(c.child_date_7, 'yyyymmdd'),
                                'imputabilityNtf' value(
                            select
                                lv_charval1
                            from
                                gom_lv
                            where
                                    lv_refid = 104211
                                and lv_numval1 = c.child_num_17
                        ),
                                'componentNtf' value(
                            select
                                json_arrayagg(lv.lv_charval1)
                            from
                                (
                                    select
                                        column_value cmpnt_id
                                    from
                                        table(apex_string.split(c.child_char4000_2, ':'))
                                )      splt,
                                gom_lv lv
                            where
                                    lv.lv_refid = 104205
                                and lv.lv_numval1 = splt.cmpnt_id
                        ),
                                'reporterEmailNtf' value replace(c.child_char255_3, ' ', ''),
                                'reactionTypeNtf' value(
                            select
                                lv_charval1
                            from
                                gom_lv
                            where
                                    lv_refid = 104209
                                and lv_numval1 = c.child_num_16
                        ),
                                'reactionTypeOtherNtf' value c.child_char4000_5,
                                            --'furtherDetails' value c.CHILD_CLOB,
                                            --'furtherDetails' value (SELECT JSON_VALUE(il.incident_json, '$.report.furtherDetails')
                                            --        from gom_incident_import_log il where il.master_id = m.master_id),
                                'furtherDetails' value(
                            select
                                regexp_replace((
                                    select
                                        furtherdetails
                                    from
                                        json_table(to_clob(il.incident_json),
                                               '$."report"[*]'
                                            columns(
                                                furtherdetails clob path '$.furtherDetails'
                                            )
                                        )
                                ),
                                               'Transfusion Date/Time.*',
                                               '')
                            from
                                gom_incident_import_log il
                            where
                                    il.master_id = m.master_id
                                and rownum = 1
                        ),
                                'componentOtherNtf' value c.child_char255_16,
                                'dob' value to_char(c.child_date_6, 'yyyymmdd'),
                                'age' value to_char(c.child_num_18),
                                            --'age' value c.CHILD_NUM_18,
                                'sex' value(
                            select
                                lv_charval1
                            from
                                gom_lv
                            where
                                    lv_refid = 511
                                and lv_numval1 = c.child_num_19
                        ),
                                'reporterNameCnf' value c.child_char255_17,
                                'reactionConfirmedDate' value to_char(c.child_date_9, 'yyyymmdd'),
                                'reactionDateCnf' value to_char(c.child_date_10, 'yyyymmdd'),
                                'reactionConfirmed' value decode(c.child_num_20, 1, 'Yes', 'No'),
                                'reactionTypeChange' value decode(c.child_num_21, 1, 'Yes', 'No'),
                                'reactionTypeCnf' value(
                            select
                                lv_charval1
                            from
                                gom_lv
                            where
                                    lv_refid = 104209
                                and lv_numval1 = c.child_num_22
                        ),
                                'reactionTypeOtherCnf' value c.child_char4000_3,
                                'componentCnf' value(
                            select
                                json_arrayagg(lv.lv_charval1)
                            from
                                (
                                    select
                                        column_value cmpnt_id
                                    from
                                        table(apex_string.split(c.child_char4000_4, ':'))
                                )      splt,
                                gom_lv lv
                            where
                                    lv.lv_refid = 104205
                                and lv.lv_numval1 = splt.cmpnt_id
                        ),
                                'componentOtherCnf' value c.child_char255_22,
                                'clinicalOutcome' value(
                            select
                                lv_charval1
                            from
                                gom_lv
                            where
                                    lv_refid = 104210
                                and lv_numval1 = c.child_num_23
                        ),
                                'imputabilityCnf' value(
                            select
                                lv_charval1
                            from
                                gom_lv
                            where
                                    lv_refid = 104211
                                and lv_numval1 = c.child_num_24
                        ),
                                'report' value c.child_clob_1,
                                'hvrDateTimeStamp' value to_char(null, 'YYYY-MM-DD"T"HH24:MI:SS.FF3"Z"')
											--,'referredToInspectorate' value decode(c.CHILD_NUM_8,1,'Yes','No')
                    absent on null),
                        'attachments' value(
                    select
                        json_query(il.incident_json, '$.attachments[*]' returning clob with wrapper)
                    from
                        gom_incident_import_log il
                    where
                            il.master_id = m.master_id
                        and il.is_migrated = 0
                )
            absent on null returning clob)
        into v_json
        from
            gom_process_master m,
            gom_process_child  c
        where
                m.master_id = l_hv_master_id
            and m.current_revision = 1
            and m.master_id = c.child_id (+)
            and m.revision = c.child_revision (+)
            and c.page_id (+) = 5041;

    end if;

    return v_json;
end generate_halo_hv_json;
/

