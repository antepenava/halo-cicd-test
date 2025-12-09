-- liquibase formatted sql
-- changeset HALODB:1764329136536 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_delete_log_session_id.sql:null:532147ab37c812153c02d5b432c7a99c4d3c6a3b:create

create index halodb.idx_gom_process_master_delete_log_session_id on
    halodb.gom_process_master_delete_log (
        session_id
    );

