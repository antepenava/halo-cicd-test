-- liquibase formatted sql
-- changeset HALODB:1764329203080 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_admin_info_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_admin_info_delete_log_entity_id.sql:null:8a9e1b6a5fc2e393bde8ed45fee75a9cc11b8e1c:create

create index halodb.idx_mir_admin_info_delete_log_entity_id on
    halodb.mir_admin_info_delete_log (
        entity_id
    );

