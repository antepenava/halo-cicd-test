-- liquibase formatted sql
-- changeset HALODB:1764329221119 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_message_result_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_message_result_delete_log_deleted_by.sql:null:711c4c3b2a7aed7d8d9b3d8ec4ac3f18c79d3527:create

create index halodb.idx_mpd_message_result_delete_log_deleted_by on
    halodb.mpd_message_result_delete_log (
        deleted_by
    );

