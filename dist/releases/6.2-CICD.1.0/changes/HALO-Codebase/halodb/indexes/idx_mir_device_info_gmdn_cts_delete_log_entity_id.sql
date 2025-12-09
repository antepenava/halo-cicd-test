-- liquibase formatted sql
-- changeset HALODB:1764329208784 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_gmdn_cts_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_gmdn_cts_delete_log_entity_id.sql:null:b8704b1e922d83f795cc6e0615959777af4e2571:create

create index halodb.idx_mir_device_info_gmdn_cts_delete_log_entity_id on
    halodb.mir_device_info_gmdn_cts_delete_log (
        entity_id
    );

