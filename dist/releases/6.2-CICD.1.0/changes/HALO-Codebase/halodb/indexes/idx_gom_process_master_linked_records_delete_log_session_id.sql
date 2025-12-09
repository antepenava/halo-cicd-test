-- liquibase formatted sql
-- changeset HALODB:1764329136921 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_linked_records_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_linked_records_delete_log_session_id.sql:null:8092e866f00e2ac45ed07fa8daf764ba2f8f5ac6:create

create index halodb.idx_gom_process_master_linked_records_delete_log_session_id on
    halodb.gom_process_master_linked_records_delete_log (
        session_id
    );

