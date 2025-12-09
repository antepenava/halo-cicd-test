-- liquibase formatted sql
-- changeset HALODB:1764329230433 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_msg_res_result_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_msg_res_result_timestamp.sql:null:34f5c595490b7b1d1104059a10ea4b2437edc086:create

create index halodb.idx_mpd_msg_res_result_timestamp on
    halodb.mpd_message_result (
        result_timestamp
    );

