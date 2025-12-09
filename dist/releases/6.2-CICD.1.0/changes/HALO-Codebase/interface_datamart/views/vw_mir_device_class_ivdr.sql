-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329983653 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_device_class_ivdr.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_device_class_ivdr.sql:null:097f9999fff958c42a2c8b3d377a58408a6b47f3:create

create or replace force editionable view interface_datamart.vw_mir_device_class_ivdr (
    mir_device_class_ivdr_id,
    master_id,
    revision,
    self_testing_flag,
    near_patient_testing_flag,
    professional_testing_flag,
    companion_diagnostics_flag,
    reagent_flag,
    software_flag,
    instrument_flag,
    sterile_conditions_flag,
    created_date,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_device_class_ivdr_id,
        src.master_id,
        src.revision,
        src.self_testing_flag,
        src.near_patient_testing_flag,
        src.professional_testing_flag,
        src.companion_diagnostics_flag,
        src.reagent_flag,
        src.software_flag,
        src.instrument_flag,
        src.sterile_conditions_flag,
        src.created_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_device_class_ivdr src;

