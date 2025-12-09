-- liquibase formatted sql
-- changeset HALODB:1764329138914 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_review_comments_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_review_comments_delete_log_session_id.sql:null:d2cc8f7597990bdffb0c8bbb888880c6f9d30759:create

create index halodb.idx_gom_process_review_comments_delete_log_session_id on
    halodb.gom_process_review_comments_delete_log (
        session_id
    );

