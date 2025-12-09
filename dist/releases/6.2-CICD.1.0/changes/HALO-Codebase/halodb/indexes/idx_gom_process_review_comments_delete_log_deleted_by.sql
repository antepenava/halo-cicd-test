-- liquibase formatted sql
-- changeset HALODB:1764329138617 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_review_comments_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_review_comments_delete_log_deleted_by.sql:null:1487dcf7622d8248580f9484b9c3d526c02dfee3:create

create index halodb.idx_gom_process_review_comments_delete_log_deleted_by on
    halodb.gom_process_review_comments_delete_log (
        deleted_by
    );

