-- liquibase formatted sql
-- changeset HALODB:1764329207418 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_class_mdr_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_class_mdr_delete_log_entity_id.sql:null:4fc332e97dd05bfd6000feee05053a40fbdfb929:create

create index halodb.idx_mir_device_class_mdr_delete_log_entity_id on
    halodb.mir_device_class_mdr_delete_log (
        entity_id
    );

