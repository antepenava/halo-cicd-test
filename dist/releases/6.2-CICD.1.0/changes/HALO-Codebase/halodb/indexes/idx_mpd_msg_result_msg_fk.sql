-- liquibase formatted sql
-- changeset HALODB:1764329230613 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_msg_result_msg_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_msg_result_msg_fk.sql:null:5feb16fb0ae15165cb21f041935e4b364a9b89a3:create

create index halodb.idx_mpd_msg_result_msg_fk on
    halodb.mpd_message_result (
        mpd_message_id
    );

