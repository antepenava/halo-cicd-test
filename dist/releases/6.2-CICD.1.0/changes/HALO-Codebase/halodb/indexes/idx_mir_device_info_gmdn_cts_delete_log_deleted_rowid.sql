-- liquibase formatted sql
-- changeset HALODB:1764329208648 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_gmdn_cts_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_gmdn_cts_delete_log_deleted_rowid.sql:null:0767b7293f504423966dc67b038b1c7f69313524:create

create index halodb.idx_mir_device_info_gmdn_cts_delete_log_deleted_rowid on
    halodb.mir_device_info_gmdn_cts_delete_log (
        deleted_rowid
    );

