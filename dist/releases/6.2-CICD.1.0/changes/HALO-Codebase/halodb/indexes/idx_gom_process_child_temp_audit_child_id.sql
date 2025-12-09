-- liquibase formatted sql
-- changeset HALODB:1764329135932 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_child_temp_audit_child_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_child_temp_audit_child_id.sql:null:28f453efaf88856c3998f98ecb4de87d5194318f:create

create index halodb.idx_gom_process_child_temp_audit_child_id on
    halodb.gom_process_child_temp_audit (
        child_id
    );

