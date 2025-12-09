-- liquibase formatted sql
-- changeset HALODB:1764329142283 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_schedule_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_schedule_delete_log_deleted_timestamp.sql:null:0c35f10e2c77999bcee7f58e507caa4fd1ad785f:create

create index halodb.idx_gom_schedule_delete_log_deleted_timestamp on
    halodb.gom_schedule_delete_log (
        deleted_timestamp
    );

