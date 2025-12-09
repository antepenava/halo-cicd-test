-- liquibase formatted sql
-- changeset HALODB:1764329133670 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentities_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentities_delete_log_deleted_rowid.sql:null:b017b406b16cd5d4efa47ff3d2f8f0c5d818a76e:create

create index halodb.idx_gom_orgentities_delete_log_deleted_rowid on
    halodb.gom_orgentities_delete_log (
        deleted_rowid
    );

