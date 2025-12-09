-- liquibase formatted sql
-- changeset HALODB:1764329138744 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_review_comments_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_review_comments_delete_log_deleted_timestamp.sql:null:f3ce7e5ffa9ca6be54e880632dbd2f090fa58062:create

create index halodb.idx_gom_process_review_comments_delete_log_deleted_timestamp on
    halodb.gom_process_review_comments_delete_log (
        deleted_timestamp
    );

