-- liquibase formatted sql
-- changeset HALODB:1764329146342 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_users_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_users_delete_log_deleted_by.sql:null:8b12530bca4275753711ac55435b19658459a572:create

create index halodb.idx_gom_users_delete_log_deleted_by on
    halodb.gom_users_delete_log (
        deleted_by
    );

