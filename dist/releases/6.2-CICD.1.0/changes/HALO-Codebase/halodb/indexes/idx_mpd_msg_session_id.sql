-- liquibase formatted sql
-- changeset HALODB:1764329230728 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_msg_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_msg_session_id.sql:null:29d14d840ed631a43fcbb79613ecbbabf60502c3:create

create index halodb.idx_mpd_msg_session_id on
    halodb.mpd_message (
        session_id
    );

