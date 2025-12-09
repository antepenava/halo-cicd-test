-- liquibase formatted sql
-- changeset HALODB:1764329208097 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_distrib_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_distrib_delete_log_deleted_rowid.sql:null:45c484b2980ace4e494600a70350beade69281dd:create

create index halodb.idx_mir_device_info_distrib_delete_log_deleted_rowid on
    halodb.mir_device_info_distrib_delete_log (
        deleted_rowid
    );

