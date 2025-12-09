-- liquibase formatted sql
-- changeset HALODB:1764329230138 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_msg_res_halo_code_in.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_msg_res_halo_code_in.sql:null:7fbfd84ef53611e95f334c096aab59081c5cc9d9:create

create index halodb.idx_mpd_msg_res_halo_code_in on
    halodb.mpd_message_result (
        halo_code_in
    );

