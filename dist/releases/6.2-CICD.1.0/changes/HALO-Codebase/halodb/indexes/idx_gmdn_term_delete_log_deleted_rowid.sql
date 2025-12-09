-- liquibase formatted sql
-- changeset HALODB:1764329106216 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_term_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_term_delete_log_deleted_rowid.sql:null:69b3b69f0ddd9817ad4b517bfb24d1a47538a4e7:create

create index halodb.idx_gmdn_term_delete_log_deleted_rowid on
    halodb.gmdn_term_delete_log (
        deleted_rowid
    );

