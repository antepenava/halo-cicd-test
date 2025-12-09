-- liquibase formatted sql
-- changeset HALODB:1764329203011 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_admin_info_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_admin_info_delete_log_deleted_timestamp.sql:null:7801bc83c80c4498b0f0a351f321dacdec3f21b6:create

create index halodb.idx_mir_admin_info_delete_log_deleted_timestamp on
    halodb.mir_admin_info_delete_log (
        deleted_timestamp
    );

