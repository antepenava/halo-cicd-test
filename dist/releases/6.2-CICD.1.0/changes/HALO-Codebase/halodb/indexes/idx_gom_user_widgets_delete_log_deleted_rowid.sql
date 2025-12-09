-- liquibase formatted sql
-- changeset HALODB:1764329145488 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_user_widgets_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_user_widgets_delete_log_deleted_rowid.sql:null:8c87607d02e554263dbdb1f0ec240b02f4d610ca:create

create index halodb.idx_gom_user_widgets_delete_log_deleted_rowid on
    halodb.gom_user_widgets_delete_log (
        deleted_rowid
    );

