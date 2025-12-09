-- liquibase formatted sql
-- changeset HALODB:1764329220869 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_message_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_message_delete_log_session_id.sql:null:d25da1b313ffb2cd4c6de6b14124144a9047060f:create

create index halodb.idx_mpd_message_delete_log_session_id on
    halodb.mpd_message_delete_log (
        session_id
    );

