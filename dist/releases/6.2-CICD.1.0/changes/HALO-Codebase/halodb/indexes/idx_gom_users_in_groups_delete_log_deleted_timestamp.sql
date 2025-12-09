-- liquibase formatted sql
-- changeset HALODB:1764329146881 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_users_in_groups_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_users_in_groups_delete_log_deleted_timestamp.sql:null:a2e348dd3ced6e8cece66ffd3ef2f48d55d1ac06:create

create index halodb.idx_gom_users_in_groups_delete_log_deleted_timestamp on
    halodb.gom_users_in_groups_delete_log (
        deleted_timestamp
    );

