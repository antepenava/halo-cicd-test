-- liquibase formatted sql
-- changeset HALODB:1764329206839 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_class_ivdr_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_class_ivdr_delete_log_deleted_by.sql:null:993c93a5ba239b434f4ca4df85fc8798b85ddfe7:create

create index halodb.idx_mir_device_class_ivdr_delete_log_deleted_by on
    halodb.mir_device_class_ivdr_delete_log (
        deleted_by
    );

