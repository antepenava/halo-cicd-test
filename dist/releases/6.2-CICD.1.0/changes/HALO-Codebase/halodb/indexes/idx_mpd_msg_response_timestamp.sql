-- liquibase formatted sql
-- changeset HALODB:1764329230555 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_msg_response_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_msg_response_timestamp.sql:null:3231b9d5b15764bd41b076eba7faae57208ec072:create

create index halodb.idx_mpd_msg_response_timestamp on
    halodb.mpd_message (
        response_timestamp
    );

