-- liquibase formatted sql
-- changeset HALODB:1764329103945 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_device_case_cleanup_list_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_device_case_cleanup_list_entity_id.sql:null:67e697f3af71c2962e981e4c2dca908cf46c6d4a:create

create index halodb.idx_device_case_cleanup_list_entity_id on
    halodb.device_case_cleanup_list (
        entity_id
    );

