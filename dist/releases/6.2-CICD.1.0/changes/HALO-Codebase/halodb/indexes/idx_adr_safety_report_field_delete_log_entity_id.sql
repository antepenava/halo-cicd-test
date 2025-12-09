-- liquibase formatted sql
-- changeset HALODB:1764329102354 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_field_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_field_delete_log_entity_id.sql:null:e098eb1ef9b6d203392f013e7ab4a4c77a1a43fa:create

create index halodb.idx_adr_safety_report_field_delete_log_entity_id on
    halodb.adr_safety_report_field_delete_log (
        entity_id
    );

