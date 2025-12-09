-- liquibase formatted sql
-- changeset HALODB:1764329135662 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_child_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_child_delete_log_session_id.sql:null:10af1fe3270aad2f2f39cce5175010845e08761f:create

create index halodb.idx_gom_process_child_delete_log_session_id on
    halodb.gom_process_child_delete_log (
        session_id
    );

