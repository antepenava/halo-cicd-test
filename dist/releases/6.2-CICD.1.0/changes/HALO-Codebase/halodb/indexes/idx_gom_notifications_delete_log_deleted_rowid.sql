-- liquibase formatted sql
-- changeset HALODB:1764329133217 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_notifications_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_notifications_delete_log_deleted_rowid.sql:null:a417caa19dc323f4771dd79133fa99117d9ade14:create

create index halodb.idx_gom_notifications_delete_log_deleted_rowid on
    halodb.gom_notifications_delete_log (
        deleted_rowid
    );

