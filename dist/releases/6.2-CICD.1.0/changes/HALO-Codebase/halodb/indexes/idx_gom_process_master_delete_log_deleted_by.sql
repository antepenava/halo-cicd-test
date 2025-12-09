-- liquibase formatted sql
-- changeset HALODB:1764329136308 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_delete_log_deleted_by.sql:null:bada3d1e51e9d8c352ddccd402175919e74fc0b9:create

create index halodb.idx_gom_process_master_delete_log_deleted_by on
    halodb.gom_process_master_delete_log (
        deleted_by
    );

