-- liquibase formatted sql
-- changeset HALODB:1764329892961 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_c.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_c.sql:null:db108b69df3d65bfa15546d0c8131aa3cc267683:create

create or replace force editionable view halodb.vw_gom_e2br3_c (
    id,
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
    c_1_4,
    c_1_5,
    c_1_6_1,
    c_1_6_1_r_1,
    c_1_6_1_r_2,
    c_1_7,
    fda_c_1_7_1,
    c_1_8_1,
    c_1_8_2,
    c_1_9_1,
    c_1_11_1,
    c_1_11_2,
    c_1_11_2_local,
    fda_c_1_12,
    c_3_1,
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
    c_5_4_kr_1,
    fda_c_5_5a,
    fda_c_5_5b,
    fda_c_5_6_r,
    unblinded_case,
    unblinded_data,
    icsr_unblinded_by_user,
    unblinding_date,
    unblinding_reason,
    unblinding_comment,
    unblinding_comment_local,
    invalid_case,
    category,
    batch_number,
    batch_date,
    sender_identifier,
    receiver_identifier,
    message_number,
    fupermissionreporter,
    fupermissiongp,
    reportedtohcp,
    hcpreported,
    ackpermissionhcp,
    otherdrugs,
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
    entity_id
) as
    select
        src.id,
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
        src.c_1_4,
        src.c_1_5,
        src.c_1_6_1,
        src.c_1_6_1_r_1,
        src.c_1_6_1_r_2,
        src.c_1_7,
        src.fda_c_1_7_1,
        src.c_1_8_1,
        src.c_1_8_2,
        src.c_1_9_1,
        src.c_1_11_1,
        src.c_1_11_2,
        src.c_1_11_2_local,   -- B5
        src.fda_c_1_12,
        src.c_3_1,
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
        src.c_5_4_kr_1,
        src.fda_c_5_5a,
        src.fda_c_5_5b,
        src.fda_c_5_6_r,
        src.unblinded_case,
        src.unblinded_data,
        src.icsr_unblinded_by_user,
        src.unblinding_date,
        src.unblinding_reason,
        src.unblinding_comment,
        src.unblinding_comment_local,
        src.invalid_case,
        src.category,
        src.batch_number,
        src.batch_date,
        src.sender_identifier,
        src.receiver_identifier,
        src.message_number,
        src.fupermissionreporter,
        src.fupermissiongp,
        src.reportedtohcp,
        src.hcpreported,
        src.ackpermissionhcp,
        src.otherdrugs,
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
        src.entity_id
    from
        halodb.gom_e2br3_c src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

