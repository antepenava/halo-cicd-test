-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329954189 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_safety_report_rfi_field_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_safety_report_rfi_field_delete_log.sql:null:474a59d193f2d9b52325b81665ab9b22263ff6c8:create

create or replace force editionable view interface_datamart.vw_adr_safety_report_rfi_field_delete_log (
    pk,
    adr_safety_report_rfi_field_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.adr_safety_report_rfi_field_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_adr_safety_report_rfi_field_delete_log src;

