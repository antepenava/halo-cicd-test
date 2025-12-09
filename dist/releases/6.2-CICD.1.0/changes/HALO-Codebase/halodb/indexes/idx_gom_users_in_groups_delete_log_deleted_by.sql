-- liquibase formatted sql
-- changeset HALODB:1764329146750 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_users_in_groups_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_users_in_groups_delete_log_deleted_by.sql:null:31b11bd82cd434c8bdee8fa854eea633edaa103a:create

create index halodb.idx_gom_users_in_groups_delete_log_deleted_by on
    halodb.gom_users_in_groups_delete_log (
        deleted_by
    );

