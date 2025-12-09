-- liquibase formatted sql
-- changeset HALODB:1764329927987 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_device_class_mdr.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_device_class_mdr.sql:null:a974e29c3c184d996113ffe92d4d6b98a87e2b8a:create

create or replace force editionable view halodb.vw_mir_device_class_mdr (
    mir_device_class_mdr_id,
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
    master_id,
    revision,
    created_date,
    last_modified_date
) as
    select
        src.mir_device_class_mdr_id,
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
        src.master_id,
        src.revision,
        src.created_date,
        src.last_modified_date
    from
        halodb.mir_device_class_mdr src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

