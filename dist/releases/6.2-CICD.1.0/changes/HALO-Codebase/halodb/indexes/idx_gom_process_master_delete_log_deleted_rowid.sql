-- liquibase formatted sql
-- changeset HALODB:1764329136362 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_delete_log_deleted_rowid.sql:null:e5ee0014f1e2a57f2e04a2e9c386920893b623d8:create

create index halodb.idx_gom_process_master_delete_log_deleted_rowid on
    halodb.gom_process_master_delete_log (
        deleted_rowid
    );

