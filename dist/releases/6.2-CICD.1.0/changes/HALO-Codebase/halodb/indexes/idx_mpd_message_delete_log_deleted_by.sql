-- liquibase formatted sql
-- changeset HALODB:1764329220559 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_message_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_message_delete_log_deleted_by.sql:null:dddc2348ff24a093aae56b8b9ffaa6f2d5733ea0:create

create index halodb.idx_mpd_message_delete_log_deleted_by on
    halodb.mpd_message_delete_log (
        deleted_by
    );

