-- liquibase formatted sql
-- changeset HALODB:1764329132130 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_master_metadata_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_master_metadata_delete_log_deleted_rowid.sql:null:b94d052dce9f7a5a158d87af14bcecbb7443983b:create

create index halodb.idx_gom_master_metadata_delete_log_deleted_rowid on
    halodb.gom_master_metadata_delete_log (
        deleted_rowid
    );

