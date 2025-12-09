-- liquibase formatted sql
-- changeset HALODB:1764329930227 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_patient_info.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_patient_info.sql:null:05b6e0492b8d4bb67e8e9b013417491daf120429:create

create or replace force editionable view halodb.vw_mir_patient_info (
    mir_patient_info_id,
    imdrf_missing_code_health_effect,
    age_years,
    age_months,
    age_days,
    gender,
    mass_kg,
    patient_prior_medication_narrative,
    master_id,
    revision,
    created_date,
    implant_leftright,
    muscle_placement,
    incision_site,
    last_modified_date,
    breast_capsulectomy_flag
) as
    select
        src.mir_patient_info_id,
        src.imdrf_missing_code_health_effect,
        src.age_years,
        src.age_months,
        src.age_days,
        src.gender,
        src.mass_kg,
        src.patient_prior_medication_narrative,
        src.master_id,
        src.revision,
        src.created_date,
        src.implant_leftright,
        src.muscle_placement,
        src.incision_site,
        src.last_modified_date,
        src.breast_capsulectomy_flag
    from
        halodb.mir_patient_info src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

