-- liquibase formatted sql
-- changeset HALODB:1764329230319 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_msg_res_result_status.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_msg_res_result_status.sql:null:28adfd2e144203db5eaa2d197946615132f85388:create

create index halodb.idx_mpd_msg_res_result_status on
    halodb.mpd_message_result (
        result_status
    );

