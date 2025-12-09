-- liquibase formatted sql
-- changeset HALODB:1764329135606 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_child_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_child_delete_log_entity_id.sql:null:0028bbb821c815260cc9b06434b6c12f51bf81db:create

create index halodb.idx_gom_process_child_delete_log_entity_id on
    halodb.gom_process_child_delete_log (
        entity_id
    );

