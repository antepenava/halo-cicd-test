-- liquibase formatted sql
-- changeset HALODB:1764329145436 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_user_widgets_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_user_widgets_delete_log_deleted_by.sql:null:43451bfc7d118720a708d27b48998a9304108070:create

create index halodb.idx_gom_user_widgets_delete_log_deleted_by on
    halodb.gom_user_widgets_delete_log (
        deleted_by
    );

