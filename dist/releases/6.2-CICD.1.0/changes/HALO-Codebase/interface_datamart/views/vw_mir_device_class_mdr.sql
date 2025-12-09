-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329983781 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_device_class_mdr.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_device_class_mdr.sql:null:f41de2396fca2fc585a18ccaf4a29d860067578f:create

create or replace force editionable view interface_datamart.vw_mir_device_class_mdr (
    mir_device_class_mdr_id,
    master_id,
    revision,
    implantable_flag,
    active_device_flag,
    intended_to_admin_flag,
    sterile_conditions_flag,
    measuring_function_flag,
    reusable_flag,
    software_flag,
    systems_flag,
    procedure_packs_flag,
    custom_made_flag,
    non_medical_flag,
    created_date,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_device_class_mdr_id,
        src.master_id,
        src.revision,
        src.implantable_flag,
        src.active_device_flag,
        src.intended_to_admin_flag,
        src.sterile_conditions_flag,
        src.measuring_function_flag,
        src.reusable_flag,
        src.software_flag,
        src.systems_flag,
        src.procedure_packs_flag,
        src.custom_made_flag,
        src.non_medical_flag,
        src.created_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_device_class_mdr src;

