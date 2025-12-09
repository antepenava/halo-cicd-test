-- liquibase formatted sql
-- changeset HALODB:1764329133283 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_notifications_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_notifications_delete_log_deleted_timestamp.sql:null:4bb248ac5b0725291be30eca5df858f6aee6c8f4:create

create index halodb.idx_gom_notifications_delete_log_deleted_timestamp on
    halodb.gom_notifications_delete_log (
        deleted_timestamp
    );

