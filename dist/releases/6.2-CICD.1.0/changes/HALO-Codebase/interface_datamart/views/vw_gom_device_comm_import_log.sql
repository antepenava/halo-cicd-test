-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329960208 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_device_comm_import_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_device_comm_import_log.sql:null:e5a3883d558ef1b3cbb0d7ede4beba8f3e21ae5c:create

create or replace force editionable view interface_datamart.vw_gom_device_comm_import_log (
    batch_id,
    master_id,
    revision,
    comm_version,
    doc_json,
    error_message,
    import_date,
    import_status,
    inc_number,
    version_json,
    source_rowid
) as
    select
        src.batch_id,
        src.master_id,
        src.revision,
        src.comm_version,
        src.doc_json,
        src.error_message,
        src.import_date,
        src.import_status,
        src.inc_number,
        src.version_json,
        src.rowid as source_rowid
    from
        halodb.vw_gom_device_comm_import_log src;

