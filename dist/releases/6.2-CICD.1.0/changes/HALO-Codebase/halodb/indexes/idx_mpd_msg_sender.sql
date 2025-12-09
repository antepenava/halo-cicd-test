-- liquibase formatted sql
-- changeset HALODB:1764329230670 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_msg_sender.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_msg_sender.sql:null:4c612af74f27eebfd2c268d111260970e1766d31:create

create index halodb.idx_mpd_msg_sender on
    halodb.mpd_message (
        sender
    );

