-- liquibase formatted sql
-- changeset HALODB:1764329230027 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_msg_request_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_msg_request_timestamp.sql:null:fca7ae0e303c63bf4364a7f7b6e50cae721d7b56:create

create index halodb.idx_mpd_msg_request_timestamp on
    halodb.mpd_message (
        request_timestamp
    );

