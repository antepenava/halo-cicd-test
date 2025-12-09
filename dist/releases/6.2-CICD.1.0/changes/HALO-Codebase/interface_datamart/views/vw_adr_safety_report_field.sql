-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329953960 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_safety_report_field.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_safety_report_field.sql:null:ee8fef395a766e064d41692262eeb7c3a34cd90c:create

create or replace force editionable view interface_datamart.vw_adr_safety_report_field (
    adr_safety_report_field_id,
    adr_safety_report_id,
    master_id,
    revision,
    field_name,
    field_value,
    last_modified_date,
    source_rowid
) as
    select
        src.adr_safety_report_field_id,
        src.adr_safety_report_id,
        src.master_id,
        src.revision,
        src.field_name,
        src.field_value,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_adr_safety_report_field src;

