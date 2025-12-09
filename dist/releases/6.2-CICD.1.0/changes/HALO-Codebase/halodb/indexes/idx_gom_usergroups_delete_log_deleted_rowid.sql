-- liquibase formatted sql
-- changeset HALODB:1764329145934 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_usergroups_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_usergroups_delete_log_deleted_rowid.sql:null:3bad2ee179a0b814c81c769468d1ffd77e406867:create

create index halodb.idx_gom_usergroups_delete_log_deleted_rowid on
    halodb.gom_usergroups_delete_log (
        deleted_rowid
    );

