-- liquibase formatted sql
-- changeset HALODB:1764329206902 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_class_ivdr_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_class_ivdr_delete_log_deleted_rowid.sql:null:4a251b85c0aee977e17577f31e5e08221f892a85:create

create index halodb.idx_mir_device_class_ivdr_delete_log_deleted_rowid on
    halodb.mir_device_class_ivdr_delete_log (
        deleted_rowid
    );

