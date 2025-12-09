-- liquibase formatted sql
-- changeset HALODB:1764329136421 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_delete_log_deleted_timestamp.sql:null:23136a4aa4b660937b5fc35965be3028e3a2a751:create

create index halodb.idx_gom_process_master_delete_log_deleted_timestamp on
    halodb.gom_process_master_delete_log (
        deleted_timestamp
    );

