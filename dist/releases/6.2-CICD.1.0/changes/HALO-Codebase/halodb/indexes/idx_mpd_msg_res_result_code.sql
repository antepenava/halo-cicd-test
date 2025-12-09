-- liquibase formatted sql
-- changeset HALODB:1764329230271 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_msg_res_result_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_msg_res_result_code.sql:null:5eccb179dfac500e3022cccc81bfad2c91e78aef:create

create index halodb.idx_mpd_msg_res_result_code on
    halodb.mpd_message_result (
        result_code
    );

