-- liquibase formatted sql
-- changeset HALODB:1764329114625 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_device_case_cleanup_list_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_device_case_cleanup_list_entity_id.sql:null:463f027f85073c3ee4ef1b808b4d3cd7a95390d2:create

create index halodb.idx_gom_device_case_cleanup_list_entity_id on
    halodb.gom_device_case_cleanup_list (
        entity_id
    );

