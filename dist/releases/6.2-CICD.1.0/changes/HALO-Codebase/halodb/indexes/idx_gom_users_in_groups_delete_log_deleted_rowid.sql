-- liquibase formatted sql
-- changeset HALODB:1764329146816 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_users_in_groups_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_users_in_groups_delete_log_deleted_rowid.sql:null:9829621fae519b01512da6d5cfa1dbffae406c43:create

create index halodb.idx_gom_users_in_groups_delete_log_deleted_rowid on
    halodb.gom_users_in_groups_delete_log (
        deleted_rowid
    );

