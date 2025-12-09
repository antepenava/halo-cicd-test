-- liquibase formatted sql
-- changeset HALODB:1764329238984 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_pi_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_pi_id.sql:null:cb8368787da002c748e8c984b176b6bde32e9386:create

create index halodb.idx_mpd_sp_pi_id on
    halodb.mpd_sp (
        mpd_pi_id
    );

