-- liquibase formatted sql
-- changeset HALODB:1764329230376 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_msg_res_result_text.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_msg_res_result_text.sql:null:3c5b7376b591015593a4286aec8727587ceb792a:create

create index halodb.idx_mpd_msg_res_result_text on
    halodb.mpd_message_result (
        result_text
    );

