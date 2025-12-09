-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329956459 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_adr_comm_import_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_adr_comm_import_log.sql:null:ebdbc223a302d2b76b6a10ce8dee030338e9f225:create

create or replace force editionable view interface_datamart.vw_gom_adr_comm_import_log (
    batch_id,
    master_id,
    revision,
    adr_number,
    adr_version,
    doc_json,
    error_message,
    import_date,
    import_status,
    version_json,
    source_rowid
) as
    select
        src.batch_id,
        src.master_id,
        src.revision,
        src.adr_number,
        src.adr_version,
        src.doc_json,
        src.error_message,
        src.import_date,
        src.import_status,
        src.version_json,
        src.rowid as source_rowid
    from
        halodb.vw_gom_adr_comm_import_log src;

