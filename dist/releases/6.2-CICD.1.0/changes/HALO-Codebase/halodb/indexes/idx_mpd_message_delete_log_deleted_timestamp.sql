-- liquibase formatted sql
-- changeset HALODB:1764329220720 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_message_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_message_delete_log_deleted_timestamp.sql:null:abfd0e71b8e3ca4c50fa2649a31076ac39179752:create

create index halodb.idx_mpd_message_delete_log_deleted_timestamp on
    halodb.mpd_message_delete_log (
        deleted_timestamp
    );

