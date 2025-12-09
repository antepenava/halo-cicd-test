-- liquibase formatted sql
-- changeset HALODB:1764329139047 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_review_comments_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_review_comments_last_modified_date.sql:null:fd7a0e804bd7d87d1d1bb97ee11208e4bd77db93:create

create index halodb.idx_gom_process_review_comments_last_modified_date on
    halodb.gom_process_review_comments (
        last_modified_date
    );

