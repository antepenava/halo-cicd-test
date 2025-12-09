-- liquibase formatted sql
-- changeset HALODB:1764329219577 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_devid_mpd_device_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_devid_mpd_device_fk.sql:null:0f7395bc7bd4c1c67fb8ada785391a463940aa00:create

create index halodb.idx_mpd_device_devid_mpd_device_fk on
    halodb.mpd_device_devid (
        mpd_device_id
    );

