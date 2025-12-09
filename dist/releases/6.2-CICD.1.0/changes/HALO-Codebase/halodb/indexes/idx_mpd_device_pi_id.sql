-- liquibase formatted sql
-- changeset HALODB:1764329220088 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_pi_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_pi_id.sql:null:2ac06901c4eed7cc26f795533940a29752ec031c:create

create index halodb.idx_mpd_device_pi_id on
    halodb.mpd_device (
        mpd_pi_id
    );

