-- liquibase formatted sql
-- changeset HALODB:1764329221486 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_message_result_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_message_result_delete_log_session_id.sql:null:a39e23adf0ed5b0fb0ba0eac6deb94ca862e80da:create

create index halodb.idx_mpd_message_result_delete_log_session_id on
    halodb.mpd_message_result_delete_log (
        session_id
    );

