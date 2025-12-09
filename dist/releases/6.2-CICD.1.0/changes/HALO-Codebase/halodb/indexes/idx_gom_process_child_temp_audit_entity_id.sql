-- liquibase formatted sql
-- changeset HALODB:1764329135984 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_child_temp_audit_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_child_temp_audit_entity_id.sql:null:2bb66b5819f359b785f03e6246ec307c249d4408:create

create index halodb.idx_gom_process_child_temp_audit_entity_id on
    halodb.gom_process_child_temp_audit (
        entity_id
    );

