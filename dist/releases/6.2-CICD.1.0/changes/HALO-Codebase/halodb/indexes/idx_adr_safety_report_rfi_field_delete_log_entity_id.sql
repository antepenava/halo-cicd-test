-- liquibase formatted sql
-- changeset HALODB:1764329103054 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_safety_report_rfi_field_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_safety_report_rfi_field_delete_log_entity_id.sql:null:bb08d66727e16c12513176b910a897968afc351e:create

create index halodb.idx_adr_safety_report_rfi_field_delete_log_entity_id on
    halodb.adr_safety_report_rfi_field_delete_log (
        entity_id
    );

