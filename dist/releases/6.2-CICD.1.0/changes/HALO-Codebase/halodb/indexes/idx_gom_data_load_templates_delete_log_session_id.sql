-- liquibase formatted sql
-- changeset HALODB:1764329112706 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_data_load_templates_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_data_load_templates_delete_log_session_id.sql:null:7c47b18f1fa33b3a8abb10fa7e9fe624412f822b:create

create index halodb.idx_gom_data_load_templates_delete_log_session_id on
    halodb.gom_data_load_templates_delete_log (
        session_id
    );

