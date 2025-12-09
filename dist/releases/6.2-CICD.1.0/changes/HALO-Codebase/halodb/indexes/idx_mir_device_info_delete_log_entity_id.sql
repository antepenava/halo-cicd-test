-- liquibase formatted sql
-- changeset HALODB:1764329207816 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_delete_log_entity_id.sql:null:57d8ced5f86e27958eea13ab7e4aa0d66ab7b9ac:create

create index halodb.idx_mir_device_info_delete_log_entity_id on
    halodb.mir_device_info_delete_log (
        entity_id
    );

