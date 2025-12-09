-- liquibase formatted sql
-- changeset HALODB:1764329218651 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_batch_mpd_device_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_batch_mpd_device_fk.sql:null:39a76c32ca4adb10b269ce4b791b8bdfec9e9396:create

create index halodb.idx_mpd_device_batch_mpd_device_fk on
    halodb.mpd_device_batch (
        mpd_device_id
    );

