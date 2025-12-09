-- liquibase formatted sql
-- changeset HALODB:1764329230495 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_msg_res_sender_local_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_msg_res_sender_local_code.sql:null:ba1aa70bcc3d9cd859260a5711378202d01939c6:create

create index halodb.idx_mpd_msg_res_sender_local_code on
    halodb.mpd_message_result (
        sender_local_code
    );

