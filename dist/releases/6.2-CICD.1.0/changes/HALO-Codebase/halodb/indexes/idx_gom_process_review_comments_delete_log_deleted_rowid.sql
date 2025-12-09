-- liquibase formatted sql
-- changeset HALODB:1764329138681 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_review_comments_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_review_comments_delete_log_deleted_rowid.sql:null:9c812c6386d38e302bd65b4d4f8f43a037a686e9:create

create index halodb.idx_gom_process_review_comments_delete_log_deleted_rowid on
    halodb.gom_process_review_comments_delete_log (
        deleted_rowid
    );

