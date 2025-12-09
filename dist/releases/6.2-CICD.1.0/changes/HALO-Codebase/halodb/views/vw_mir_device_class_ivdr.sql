-- liquibase formatted sql
-- changeset HALODB:1764329927830 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_device_class_ivdr.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_device_class_ivdr.sql:null:9ef760b7b5eb496079568e60b667837e5e911328:create

create or replace force editionable view halodb.vw_mir_device_class_ivdr (
    mir_device_class_ivdr_id,
    self_testing_flag,
    near_patient_testing_flag,
    professional_testing_flag,
    companion_diagnostics_flag,
    reagent_flag,
    software_flag,
    instrument_flag,
    sterile_conditions_flag,
    master_id,
    revision,
    created_date,
    last_modified_date
) as
    select
        mir_device_class_ivdr_id,
        self_testing_flag,
        near_patient_testing_flag,
        professional_testing_flag,
        companion_diagnostics_flag,
        reagent_flag,
        software_flag,
        instrument_flag,
        sterile_conditions_flag,
        master_id,
        revision,
        created_date,
        last_modified_date
    from
        halodb.mir_device_class_ivdr
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

