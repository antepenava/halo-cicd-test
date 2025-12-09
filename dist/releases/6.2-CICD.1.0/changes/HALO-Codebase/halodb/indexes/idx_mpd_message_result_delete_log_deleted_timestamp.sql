-- liquibase formatted sql
-- changeset HALODB:1764329221312 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_message_result_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_message_result_delete_log_deleted_timestamp.sql:null:f5eb4e81c9d922e9a0e07f96e116a10bcd23ca06:create

create index halodb.idx_mpd_message_result_delete_log_deleted_timestamp on
    halodb.mpd_message_result_delete_log (
        deleted_timestamp
    );

