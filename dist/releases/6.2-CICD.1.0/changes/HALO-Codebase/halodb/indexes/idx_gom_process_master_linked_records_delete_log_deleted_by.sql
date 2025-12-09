-- liquibase formatted sql
-- changeset HALODB:1764329136699 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_linked_records_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_linked_records_delete_log_deleted_by.sql:null:0111742e10d9ad311a491694c6dd7ee57b582dac:create

create index halodb.idx_gom_process_master_linked_records_delete_log_deleted_by on
    halodb.gom_process_master_linked_records_delete_log (
        deleted_by
    );

