-- liquibase formatted sql
-- changeset HALODB:1764329899436 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_incident_import_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_incident_import_log.sql:null:db171efca4acb259697742ab09d160c56b088b60:create

create or replace force editionable view halodb.vw_gom_incident_import_log (
    incident_number,
    is_migrated,
    master_id,
    master_type,
    import_status,
    error_message,
    import_date,
    revision,
    doc_json,
    incident_json
) as
    select
        src.incident_number,
        src.is_migrated,
        src.master_id,
        src.master_type,
        src.import_status,
        src.error_message,
        src.import_date,
        src.revision,
        src.doc_json,
        src.incident_json
    from
        halodb.gom_incident_import_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

