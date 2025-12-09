-- liquibase formatted sql
-- changeset HALODB:1764329884822 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_adr_safety_report_rfi_field.sql
-- sqlcl_snapshot src/database/halodb/views/vw_adr_safety_report_rfi_field.sql:null:a3120b58748c8193cdebc78b341ea62d05e12bba:create

create or replace force editionable view halodb.vw_adr_safety_report_rfi_field (
    adr_safety_report_rfi_field_id,
    adr_safety_report_rfi_id,
    field_name,
    field_value,
    last_modified_date
) as
    select
        src.adr_safety_report_rfi_field_id,
        src.adr_safety_report_rfi_id,
        src.field_name,
        src.field_value,
        src.last_modified_date
    from
        halodb.adr_safety_report_rfi_field src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

