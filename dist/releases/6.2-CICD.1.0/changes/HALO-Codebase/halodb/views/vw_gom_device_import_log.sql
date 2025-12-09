-- liquibase formatted sql
-- changeset HALODB:1764329891905 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_device_import_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_device_import_log.sql:null:4fabe8acbd71102b4f33cb5944c79ab2c8b9383a:create

create or replace force editionable view halodb.vw_gom_device_import_log (
    gom_device_import_log_id,
    batch_id,
    inc_number,
    version,
    master_id,
    revision,
    import_status,
    error_message,
    version_json,
    doc_json,
    import_date,
    entity_id
) as
    select
        src.gom_device_import_log_id,
        src.batch_id,
        src.inc_number,
        src.version,
        src.master_id,
        src.revision,
        src.import_status,
        src.error_message,
        src.version_json,
        src.doc_json,
        src.import_date,
        src.entity_id
    from
        halodb.gom_device_import_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

