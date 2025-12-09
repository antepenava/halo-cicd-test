-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329953857 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_safety_report.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_safety_report.sql:null:5fa8f48bfdf3443753597357645ed6b7a6880b15:create

create or replace force editionable view interface_datamart.vw_adr_safety_report (
    adr_safety_report_id,
    master_id,
    revision,
    seq_num,
    c_1_1,
    c_1_cn_1,
    c_1_cn_2,
    c_1_cn_3,
    c_1_2,
    c_1_2_raw,
    c_1_3,
    c_1_3_decode,
    c_1_4,
    c_1_5,
    c_1_6_1,
    c_1_6_1_r_1,
    c_1_6_1_r_2,
    c_1_7,
    c_1_7_decode,
    c_1_8_1,
    c_1_8_2,
    c_1_8_2_decode,
    c_1_9_1,
    c_1_9_1_nf_decode,
    c_1_11_1,
    c_1_11_1_decode,
    c_1_11_2,
    c_1_11_2_local,
    c_3_1,
    c_3_1_decode,
    c_3_1_kr_1,
    c_3_2,
    c_3_3_1,
    c_3_3_2,
    c_3_3_3,
    c_3_3_4,
    c_3_3_5,
    c_3_4_1,
    c_3_4_2,
    c_3_4_3,
    c_3_4_4,
    c_3_4_5,
    c_3_4_6,
    c_3_4_7,
    c_3_4_8,
    c_5_2,
    c_5_2_local,
    c_5_3,
    c_5_4,
    c_5_4_decode,
    c_5_4_kr_1,
    unblinded_case,
    unblinded_data,
    invalid_case,
    category,
    batch_number,
    batch_date,
    sender_identifier,
    receiver_identifier,
    message_number,
    fupermissionreporter,
    fupermissionreporter_decode,
    fupermissiongp,
    fupermissiongp_decode,
    reportedtohcp,
    reportedtohcp_decode,
    hcpreported,
    hcpreported_decode,
    ackpermissionhcp,
    ackpermissionhcp_decode,
    otherdrugs,
    otherdrugs_decode,
    study_arm,
    study_id,
    study_center,
    study_protocol_num,
    report_visibility_type,
    central_receipt_date,
    study_type_other_id,
    safety_received_date,
    causality_assessment,
    dev_report_date,
    dev_mfr_awareness_date,
    dev_adv_event_from_date,
    dev_adv_event_to_date,
    dev_report_next_date,
    dev_mfr_ref_num,
    dev_eudamed_ref_num,
    dev_trend_other_nca_recpt,
    dev_fsca_incident_ref_num,
    dev_fcsa_mfr_internal_num,
    dev_fsca_nca_coordinating,
    dev_nca_name,
    dev_nca_address,
    dev_nca_eudamed_num,
    dev_nca_ref_num,
    dev_report_type,
    dev_subm_required_flag,
    last_modified_date,
    source_rowid
) as
    select
        src.id                              as adr_safety_report_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.c_1_1,
        src.c_1_cn_1,
        src.c_1_cn_2,
        src.c_1_cn_3,
        src.c_1_2,
        src.c_1_2_raw,   -- Pre-B1?
        src.c_1_3,
        (
            select
                lv_charval1
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 500
                and lk.lv_numval1 = src.c_1_3
        )                                   as c_1_3_decode,
        src.c_1_4,
        src.c_1_5,
        src.c_1_6_1,
        src.c_1_6_1_r_1,
        src.c_1_6_1_r_2,
        src.c_1_7,
        (
            select
                lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                lk.lv_refid in ( 607, 502, 501 )
                and lk.lv_charval1 = src.c_1_7
        )                                   as c_1_7_decode,
        src.c_1_8_1,
        src.c_1_8_2,
        (
            select
                lv_charval1
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 503
                and lk.lv_numval1 = src.c_1_8_2
        )                                   as c_1_8_2_decode,
        src.c_1_9_1,
        (
            select
                lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 501
                and lk.lv_charval1 = src.c_1_9_1
        )                                   as c_1_9_1_nf_decode,
        src.c_1_11_1,
        (
            select
                lv_charval1
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 504
                and lk.lv_numval1 = src.c_1_11_1
        )                                   as c_1_11_1_decode,
        src.c_1_11_2,
        src.c_1_11_2_local,   -- B5
        src.c_3_1,
        decode(src.c_3_1, 1, 'Pharmaceutical Company', 2, 'Regulatory Authority',
               3, 'Health Professional', 4, 'Regional Pharmacovigilance Centre', 5,
               'WHO collaborating centres for international drug monitoring', 6, 'Other (e.g. distributor or other organisation)', 7,
               'Patient / Consumer',
               null)                        as c_3_1_decode,
        src.c_3_1_kr_1,
        src.c_3_2,
        src.c_3_3_1,
        src.c_3_3_2,
        src.c_3_3_3,
        src.c_3_3_4,
        src.c_3_3_5,
        src.c_3_4_1,
        src.c_3_4_2,
        src.c_3_4_3,
        src.c_3_4_4,
        src.c_3_4_5,
        src.c_3_4_6,
        src.c_3_4_7,
        src.c_3_4_8,
        src.c_5_2,
        src.c_5_2_local,   -- B5
        src.c_5_3,
   --SRC.C_5_3_LOCAL,   -- B5   -- Dropped
        src.c_5_4,
        (
            select
                lv_charval1
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 506
                and lk.lv_numval1 = src.c_5_4
        )                                   as c_5_4_decode,
        src.c_5_4_kr_1,
        src.unblinded_case,
        src.unblinded_data,
        src.invalid_case,
        src.category,
        src.batch_number,
        src.batch_date,
        src.sender_identifier,
        src.receiver_identifier,
        src.message_number,
        src.fupermissionreporter,
        decode(src.fupermissionreporter, 0, 'No', 1, 'Yes',
               2, 'NA', 3, 'Unknown', null) as fupermissionreporter_decode,
        src.fupermissiongp,
        decode(src.fupermissiongp, 0, 'No', 1, 'Yes',
               2, 'NA', 3, 'Unknown', null) as fupermissiongp_decode,
        src.reportedtohcp,
        decode(src.reportedtohcp, 0, 'No', 1, 'Yes',
               2, 'NA', 3, 'Unknown', null) as reportedtohcp_decode,
        src.hcpreported,
        decode(src.hcpreported, 0, 'No', 1, 'Yes',
               2, 'NA', 3, 'Unknown', null) as hcpreported_decode,
        src.ackpermissionhcp,
        decode(src.ackpermissionhcp, 0, 'No', 1, 'Yes',
               2, 'NA', 3, 'Unknown', null) as ackpermissionhcp_decode,
        src.otherdrugs,
        decode(src.otherdrugs, 0, 'No', 1, 'Yes',
               2, 'NA', 3, 'Unknown', null) as otherdrugs_decode,
        src.study_arm,
        src.study_id,   -- B3
        src.study_center,   -- B4
        src.study_protocol_num,   -- B3
        src.report_visibility_type,
        src.central_receipt_date,
        src.study_type_other_id,   -- B3
        src.safety_received_date,   -- B4
        src.causality_assessment,   -- B4
        src.dev_report_date,   -- B5 ("Added 6.0 Combo")
        src.dev_mfr_awareness_date,   -- B5 ("Added 6.0 Combo")
        src.dev_adv_event_from_date,   -- B5 ("Added 6.0 Combo")
        src.dev_adv_event_to_date,   -- B5 ("Added 6.0 Combo")
        src.dev_report_next_date,   -- B5 ("Added 6.0 Combo")
        src.dev_mfr_ref_num,   -- B5 ("Added 6.0 Combo")
        src.dev_eudamed_ref_num,   -- B5 ("Added 6.0 Combo")
        src.dev_trend_other_nca_recpt,   -- B5 ("Added 6.0 Combo")
        src.dev_fsca_incident_ref_num,   -- B5 ("Added 6.0 Combo")
        src.dev_fcsa_mfr_internal_num,   -- B5 ("Added 6.0 Combo")
        src.dev_fsca_nca_coordinating,   -- B5 ("Added 6.0 Combo")
        src.dev_nca_name,   -- B5 ("Added 6.0 Combo")
        src.dev_nca_address,   -- B5 ("Added 6.0 Combo")
        src.dev_nca_eudamed_num,   -- B5 ("Added 6.0 Combo")
        src.dev_nca_ref_num,   -- B5 ("Added 6.0 Combo")
        src.dev_report_type,   -- B5 ("Added 6.0 Combo")
        src.dev_subm_required_flag,   -- B5 ("Added 6.0 Combo")
        src.last_modified_date,
        src.rowid                           as source_rowid
    from
        halodb.vw_gom_e2br3_c src;

