-- liquibase formatted sql
-- changeset HALODB:1764329133155 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_notifications_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_notifications_delete_log_deleted_by.sql:null:6281219355d1982423ec2de5aba6e4846296bfd2:create

create index halodb.idx_gom_notifications_delete_log_deleted_by on
    halodb.gom_notifications_delete_log (
        deleted_by
    );

