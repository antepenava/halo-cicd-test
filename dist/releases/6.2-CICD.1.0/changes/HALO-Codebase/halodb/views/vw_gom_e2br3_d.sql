-- liquibase formatted sql
-- changeset HALODB:1764329894113 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_d.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_d.sql:null:07c583fd0b4e84b8ad3ed69a682bc75934f3238c:create

create or replace force editionable view halodb.vw_gom_e2br3_d (
    id,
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
    d_2_2_1a,
    d_2_2_1b,
    d_2_3,
    d_3,
    d_4,
    d_5,
    d_5_other,
    d_5_other_local,
    d_6,
    d_7_2,
    d_7_2_local,
    d_7_3,
    d_7_3_local,
    d_9_1,
    d_9_3,
    d_10_1,
    d_10_1_local,
    d_10_2_1,
    d_10_2_2a,
    d_10_2_2b,
    d_10_3,
    d_10_4,
    d_10_5,
    d_10_6,
    d_10_7_2,
    d_10_7_2_local,
    resultstestsprocedures,
    patient_company_code,
    patient_given_name,
    patientethnicity,
    parentagegroup,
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
    dev_number_of_patients,
    last_modified_date,
    entity_id
) as
    select
        src.id,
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
        src.d_2_2_1a,
        src.d_2_2_1b,
        src.d_2_3,
        src.d_3,
        src.d_4,
        src.d_5,
        src.d_5_other,
        src.d_5_other_local,
        src.d_6,
        src.d_7_2,
        src.d_7_2_local,   -- B1
        src.d_7_3,
        src.d_7_3_local,   -- B1
        src.d_9_1,
        src.d_9_3,
        src.d_10_1,
        src.d_10_1_local,
        src.d_10_2_1,
        src.d_10_2_2a,
        src.d_10_2_2b,
        src.d_10_3,
        src.d_10_4,
        src.d_10_5,
        src.d_10_6,
        src.d_10_7_2,
        src.d_10_7_2_local,   -- B5
        src.resultstestsprocedures,
        src.patient_company_code,
        src.patient_given_name,
        src.patientethnicity,
        src.parentagegroup,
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
        src.dev_number_of_patients,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_d src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

