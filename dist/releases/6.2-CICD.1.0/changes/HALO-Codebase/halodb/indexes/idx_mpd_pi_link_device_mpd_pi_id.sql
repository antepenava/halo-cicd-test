-- liquibase formatted sql
-- changeset HALODB:1764329232266 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_link_device_mpd_pi_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_link_device_mpd_pi_id.sql:null:e0fffe0ba63fc7a1fff35083d1db0b03ced20907:create

create index halodb.idx_mpd_pi_link_device_mpd_pi_id on
    halodb.mpd_pi_link_device (
        mpd_pi_id
    );

