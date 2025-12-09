-- liquibase formatted sql
-- changeset HALODB:1764329114696 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_device_comm_import_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_device_comm_import_log_entity_id.sql:null:5ad1b562354b7aa7a2067633c449f9b518ecea0a:create

create index halodb.idx_gom_device_comm_import_log_entity_id on
    halodb.gom_device_comm_import_log (
        entity_id
    );

