-- liquibase formatted sql
-- changeset HALODB:1764329105728 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_x_term_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_x_term_delete_log_deleted_rowid.sql:null:9b70bc51ac8f833f5582aab34bf0dba2e789dce4:create

create index halodb.idx_gmdn_ct_x_term_delete_log_deleted_rowid on
    halodb.gmdn_ct_x_term_delete_log (
        deleted_rowid
    );

