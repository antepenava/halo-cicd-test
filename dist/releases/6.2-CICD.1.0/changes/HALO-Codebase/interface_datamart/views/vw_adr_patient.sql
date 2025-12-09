-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329951815 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_patient.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_patient.sql:null:a0d8f49d5637066128ee2fa7aae638b452288979:create

create or replace force editionable view interface_datamart.vw_adr_patient (
    adr_patient_id,
    master_id,
    revision,
    seq_num,
    d_1,
    d_1_local,
    d_1_1_1,
    d_1_1_2,
    d_1_1_3,
    d_1_1_4,
    d_2_1,
    d_2_2a,
    d_2_2b,
    d_2_2b_decode,
    d_2_2_1a,
    d_2_2_1b,
    d_2_2_1b_decode,
    d_2_3,
    d_2_3_decode,
    d_3,
    d_4,
    d_5,
    d_5_decode,
    d_6,
    d_7_2,
    d_7_2_local,
    d_7_3,
    d_7_3_local,
    d_7_3_decode,
    d_9_1,
    d_9_3,
    d_9_3_decode,
    d_10_1,
    d_10_1_local,
    d_10_2_1,
    d_10_2_2a,
    d_10_2_2b,
    d_10_2_2b_decode,
    d_10_3,
    d_10_4,
    d_10_5,
    d_10_6,
    d_10_6_decode,
    d_10_7_2,
    d_10_7_2_local,
    resultstestsprocedures,
    patient_company_code,
    patient_given_name,
    patientethnicity,
    parentagegroup,
    parentagegroup_decode,
    d_cn_1,
    d_cn_3,
    d_cn_5,
    d_cn_6,
    d_cn_2,
    parent_socialsec_number,
    patient_socialsec_number,
    patient_id,
    randomization_number,
    corona_confirmed_flag,
    imdrf_missing_code_health_effect,
    incision_site,
    num_patients_involved,
    parent_race,
    patient_medical_institution_local,
    patient_pregnancy_description_local,
    patient_race,
    preg_due_date,
    preg_num_of_fetus,
    preg_prospective,
    is_pregnant,
    is_pregnant_id,
    neonate_del_date,
    study_patient_num,
    last_modified_date,
    source_rowid
) as
    select
        src.id           as adr_patient_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.d_1,
        src.d_1_local,   -- B1
        src.d_1_1_1,
        src.d_1_1_2,
        src.d_1_1_3,
        src.d_1_1_4,
        src.d_2_1,
        src.d_2_2a,
        src.d_2_2b,
        (
            select
                lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 508
                and lk.lv_charval1 = src.d_2_2b
        )                as d_2_2b_decode,
        src.d_2_2_1a,
        src.d_2_2_1b,
        nvl((
            select
                lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 509
                and lk.lv_charval1 = src.d_2_2_1b
        ), src.d_2_2_1b) as d_2_2_1b_decode,
        src.d_2_3,
        (
            select
                lv_charval1
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 510
                and lk.lv_numval1 = src.d_2_3
        )                as d_2_3_decode,
        src.d_3,
        src.d_4,
        src.d_5,
        (
            select
                lv_charval1
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 511
                and to_char(lk.lv_numval1) = src.d_5
        )                as d_5_decode,
        src.d_6,
        src.d_7_2,
        src.d_7_2_local,   -- B1
        src.d_7_3,
        (
            select
                lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 502
                and lk.lv_charval1 = lower(src.d_7_3)
        )                as d_7_3_decode,
        src.d_7_3_local,   -- B1
        src.d_9_1,
        src.d_9_3,
        (
            select
                lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 502
                and lk.lv_charval1 = lower(src.d_9_3)
        )                as d_9_3_decode,
        src.d_10_1,
        src.d_10_1_local,
        src.d_10_2_1,
        src.d_10_2_2a,
        src.d_10_2_2b,
        (
            select
                lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 508
                and lk.lv_charval1 = src.d_10_2_2b
        )                as d_10_2_2b_decode,
        src.d_10_3,
        src.d_10_4,
        src.d_10_5,
        src.d_10_6,
        (
            select
                lv_charval1
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 511
                and to_char(lk.lv_numval1) = src.d_10_6
        )                as d_10_6_decode,
        src.d_10_7_2,
        src.d_10_7_2_local,   -- B5
        src.resultstestsprocedures,
        src.patient_company_code,
        src.patient_given_name,
        src.patientethnicity,
        src.parentagegroup,
        (
            select
                lv_charval1
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 510
                and lk.lv_numval1 = src.parentagegroup
        )                as parentagegroup_decode,
        src.d_cn_1,
        src.d_cn_3,
        src.d_cn_5,
        src.d_cn_6,
        src.d_cn_2,
        src.parent_socialsec_number,
        src.patient_socialsec_number,
        src.patient_id,
        src.randomization_number,
        src.corona_confirmed_flag,   -- B1
        src.imdrf_missing_code_health_effect,   -- B1
        src.incision_site,   -- B1
        src.num_patients_involved,   -- B1
        src.parent_race,   -- B1
        src.patient_medical_institution_local,   -- B1
        src.patient_pregnancy_description_local,   -- B1
        src.patient_race,   -- B1
        src.preg_due_date,   -- B1
        src.preg_num_of_fetus,   -- B1
        src.preg_prospective,   -- B1
        src.is_pregnant,   -- B1
        src.is_pregnant_id,   -- B2
        src.neonate_del_date,   -- B5
        src.study_patient_num,   -- B1
        src.last_modified_date,
        src.rowid        as source_rowid
    from
        halodb.vw_gom_e2br3_d src;

