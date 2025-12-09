-- liquibase formatted sql
-- changeset HALODB:1764329207028 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_class_ivdr_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_class_ivdr_delete_log_entity_id.sql:null:70067677c0842e3dcfcd781d82cfb954fdd3be5f:create

create index halodb.idx_mir_device_class_ivdr_delete_log_entity_id on
    halodb.mir_device_class_ivdr_delete_log (
        entity_id
    );

