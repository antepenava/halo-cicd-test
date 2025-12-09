-- liquibase formatted sql
-- changeset HALODB:1764329146409 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_users_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_users_delete_log_deleted_rowid.sql:null:52c4b7d412c78bfcba41f9f859d1c433da90f090:create

create index halodb.idx_gom_users_delete_log_deleted_rowid on
    halodb.gom_users_delete_log (
        deleted_rowid
    );

