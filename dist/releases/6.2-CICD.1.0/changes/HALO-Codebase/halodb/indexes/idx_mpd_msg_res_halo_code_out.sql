-- liquibase formatted sql
-- changeset HALODB:1764329230184 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_msg_res_halo_code_out.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_msg_res_halo_code_out.sql:null:855c6c3c7cd016a471e49599770f78f9d732cef3:create

create index halodb.idx_mpd_msg_res_halo_code_out on
    halodb.mpd_message_result (
        halo_code_out
    );

