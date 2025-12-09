-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329985639 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_patient_info.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_patient_info.sql:null:3499dd917be8466e605de0457b38dab108d46e83:create

create or replace force editionable view interface_datamart.vw_mir_patient_info (
    mir_patient_info_id,
    master_id,
    revision,
    imdrf_missing_code_health_effect,
    age_years,
    age_months,
    age_days,
    gender,
    mass_kg,
    patient_prior_medication_narrative,
    created_date,
    implant_leftright,
    muscle_placement,
    incision_site,
    breast_capsulectomy_flag,
    breast_capsulectomy_flag_decode,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_patient_info_id,
        src.master_id,
        src.revision,
        src.imdrf_missing_code_health_effect,
        src.age_years,
        src.age_months,
        src.age_days,
        src.gender,
        src.mass_kg,
        src.patient_prior_medication_narrative,
        src.created_date,
        src.implant_leftright,
        src.muscle_placement,
        src.incision_site,
        src.breast_capsulectomy_flag,
        lk_bcf.yesnodontknow_type_name as breast_capsulectomy_flag_decode,
        src.last_modified_date,
        src.rowid                      as source_rowid
    from
        halodb.vw_mir_patient_info          src
        left join halodb.vw_lk_mir_yesnodontknow_type lk_bcf on src.breast_capsulectomy_flag = lk_bcf.yesnodontknow_type_id;

