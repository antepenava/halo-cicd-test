-- liquibase formatted sql
-- changeset HALODB:1764329207220 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_class_mdr_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_class_mdr_delete_log_deleted_by.sql:null:a60042708ae11a63c0e4b4a2fc17d076748e2f78:create

create index halodb.idx_mir_device_class_mdr_delete_log_deleted_by on
    halodb.mir_device_class_mdr_delete_log (
        deleted_by
    );

