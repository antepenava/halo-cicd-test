-- liquibase formatted sql
-- changeset HALODB:1764329114753 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_device_import_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_device_import_log_entity_id.sql:null:f0aca4d9b9009760c9da543f86b3f4ccf9f1799a:create

create index halodb.idx_gom_device_import_log_entity_id on
    halodb.gom_device_import_log (
        entity_id
    );

