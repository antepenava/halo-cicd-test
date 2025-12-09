-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329957179 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_audit_chars.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_audit_chars.sql:null:ac7ef6f29b3af665a9e394d4468c78336d144775:create

create or replace force editionable view interface_datamart.vw_gom_audit_chars (
    gom_audit_chars_id,
    process_record_id,
    field_label,
    field_value,
    update_user,
    record_version,
    update_time,
    audit_value_old,
    source_rowid
) as
    select
        src.gom_audit_chars_id,
        src.process_record_id,
        src.field_label,
        src.field_value,
        src.update_user,
        src.record_version,
        src.update_time,
        src.audit_value_old,
        src.rowid as source_rowid
    from
        halodb.vw_gom_audit_chars src;

