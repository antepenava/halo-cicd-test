-- liquibase formatted sql
-- changeset HALODB:1764329208431 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_entity_id.sql:null:45b960ed904547f58d69e8e59171bf38ccab9959:create

create index halodb.idx_mir_device_info_entity_id on
    halodb.mir_device_info (
        entity_id
    );

