-- liquibase formatted sql
-- changeset HALODB:1764329108753 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_attachment_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_attachment_delete_log_deleted_timestamp.sql:null:6e7632f1560ceb7ed138534fb54a2bc2916f3374:create

create index halodb.idx_gom_attachment_delete_log_deleted_timestamp on
    halodb.gom_attachment_delete_log (
        deleted_timestamp
    );

