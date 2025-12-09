-- liquibase formatted sql
-- changeset HALODB:1764329142222 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_schedule_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_schedule_delete_log_deleted_rowid.sql:null:142f8f3a3db7c3ca95245ff3dac89a2cda0d1416:create

create index halodb.idx_gom_schedule_delete_log_deleted_rowid on
    halodb.gom_schedule_delete_log (
        deleted_rowid
    );

