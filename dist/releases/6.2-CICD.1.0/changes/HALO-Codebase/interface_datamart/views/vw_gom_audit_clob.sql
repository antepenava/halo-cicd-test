-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329957255 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_audit_clob.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_audit_clob.sql:null:d6172419d2921d3c4104344169c6474da2956751:create

create or replace force editionable view interface_datamart.vw_gom_audit_clob (
    gom_audit_clob_id,
    process_record_id,
    field_label,
    field_value,
    update_user,
    record_version,
    update_time,
    source_rowid
) as
    select
        src.gom_audit_clob_id,
        src.process_record_id,
        src.field_label,
        src.field_value,
        src.update_user,
        src.record_version,
        src.update_time,
        src.rowid as source_rowid
    from
        halodb.vw_gom_audit_clob src;

