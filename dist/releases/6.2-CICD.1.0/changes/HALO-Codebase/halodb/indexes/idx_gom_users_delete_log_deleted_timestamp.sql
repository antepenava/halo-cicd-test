-- liquibase formatted sql
-- changeset HALODB:1764329146480 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_users_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_users_delete_log_deleted_timestamp.sql:null:d6b5e108eb62b45f47df9d068b846bc9e78d0f39:create

create index halodb.idx_gom_users_delete_log_deleted_timestamp on
    halodb.gom_users_delete_log (
        deleted_timestamp
    );

