-- liquibase formatted sql
-- changeset HALODB:1764329145550 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_user_widgets_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_user_widgets_delete_log_deleted_timestamp.sql:null:a3206e18bb769ec428084a01706e057c63a98a17:create

create index halodb.idx_gom_user_widgets_delete_log_deleted_timestamp on
    halodb.gom_user_widgets_delete_log (
        deleted_timestamp
    );

