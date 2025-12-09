-- liquibase formatted sql
-- changeset HALODB:1764329136753 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_linked_records_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_linked_records_delete_log_deleted_rowid.sql:null:643362b65ce7ab2d0fea24cb91b5d498ccbf409a:create

create index halodb.idx_gom_process_master_linked_records_delete_log_deleted_rowid on
    halodb.gom_process_master_linked_records_delete_log (
        deleted_rowid
    );

